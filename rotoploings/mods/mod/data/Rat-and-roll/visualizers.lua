-- | Music visualizer v1.2 | by LuaXdea |
-- | Creador original: https://x.com/Zozzz357638?s=09 |

-- Me he robado este script!

local hudW,hudH = 1280,720
local scaleSpeed = 8
local sourcePriority = {1,0.3,0.3}

-- No tocar
local waveCurScale,waveTargetScale = {},{}
local barBottomY,tags = {},{}
local barHeightBase = 5
local barGap = math.abs(math.floor(1))
local songStarted = false
local visualizers = {}

function createVisualizer(id, config)
    local vis = {
        id = id,
        tags = {},
        waveCurScale = {},
        waveTargetScale = {},
        barCenterY = {},

        numBars = config.numBars or 110,
        barWidth = config.barWidth or 15,
        offsetX = config.offsetX or 0,
        offsetY = config.offsetY or 0,
        colors = config.colors or {"ffffff"},
        camera = config.camera or "game",
        scrollX = config.scrollX or 1,
        scrollY = config.scrollY or 1,
        blend = config.blend or "normal",
        angle = config.angle or 0,
        reactIntensity = config.reactIntensity or 4,

        source = config.source or "opponent"
    }

    visualizers[id] = vis

    local totalWidth =
        (vis.numBars * vis.barWidth) +
        ((vis.numBars - 1) * barGap)

    local startX =
        hudW / 2 - totalWidth / 2 + vis.offsetX

    local baseY =
        hudH + vis.offsetY

    for i=1,vis.numBars do
        local r,g,b = getColorFromTable(i, vis.numBars, vis.colors)
        local hex = string.format("%02x%02x%02x", r,g,b)

        local tag = id .. "_bar" .. i

        vis.tags[i] = tag

        local spacing = vis.barWidth + barGap

        local x = startX + (i-1) * spacing
        local y = baseY - barHeightBase
        local a = math.rad(vis.angle or 0)

        x = startX + math.cos(a) * ((i-1) * spacing)
        y = baseY - barHeightBase + math.sin(a) * ((i-1) * spacing)

        makeLuaSprite(tag,nil,x,y)

        makeGraphic(tag, vis.barWidth, barHeightBase, hex)
        setObjectCamera(tag, vis.camera)
        setScrollFactor(tag, vis.scrollX, vis.scrollY)
        addLuaSprite(tag)

        setProperty(tag..".angle", vis.angle)

        vis.waveCurScale[i] = 1
        vis.waveTargetScale[i] = 1
        vis.barCenterY = vis.barCenterY or {}
        vis.barCenterY[i] = y + barHeightBase / 2
    end
end

function onCreate()
    createVisualizer("cedric",{
        offsetX = -540,
        offsetY = -380,
        scrollX = 0.4,
        scrollY = 0.5,
        colors = {"2a33ff"},
        angle = -25,
        reactIntensity = 4
    })

    createVisualizer("roto",{
        offsetX = 840,
        offsetY = -970,
        scrollX = 0.4,
        scrollY = 0.5;
        colors = {"eba3ff"},
        source = "player",
        angle = 25,
        reactIntensity = 7
    })
end
function onSongStart()
    songStarted = true
    for i = 1,numBars do
        doTweenAlpha('barAlpha'..i,tags[i],1,2,'smootherStepOut')
    end
end
function onUpdate(elapsed)
    if not songStarted then return end
    visualizerMode,sourcePriority = normalizeConfig(visualizerMode,sourcePriority)
    for _,vis in pairs(visualizers) do
        local success,samples = pcall(function()
            return runHaxeCode([[
                var bytes = [];
                var buffer = null;

                switch("]]..vis.source..[[") {
                    case "player":
                        buffer = game.vocals._sound.__buffer;
                    case "opponent":
                        buffer = game.opponentVocals._sound.__buffer;
                    case "music":
                        buffer = FlxG.sound.music._sound.__buffer;
                }

                if (buffer == null) return null;

                var sr = buffer.sampleRate;
                var time = FlxG.sound.music.time / 1000;
                var pos = Math.floor(time * sr);

                for (i in 0...]]..vis.numBars..[[) {
                    var index = (pos + i * 64) * buffer.channels * 2;

                    if (index + 1 < buffer.data.length) {
                        var byte = buffer.data.buffer.getUInt16(index);
                        var val = (byte > 32767 ? byte - 65536 : byte);
                        bytes.push(Math.floor(val));
                    } else {
                        bytes.push(0);
                    }
                }

                return bytes;
            ]])
        end)

        if not (success and samples) then return end

        for i=1,vis.numBars do
            local sample = samples[i] or 0

            local height =
                5 + math.abs(sample/32768)*(300*vis.reactIntensity)

            vis.waveTargetScale[i] =
                height/barHeightBase

            vis.waveCurScale[i] =
                smoothStep(
                    vis.waveCurScale[i],
                    vis.waveTargetScale[i],
                    elapsed*scaleSpeed)

            local tag = vis.tags[i]

            local currentHeight = barHeightBase * vis.waveCurScale[i]

            local scale = vis.waveCurScale[i]
            local currentHeight = barHeightBase * scale

            scaleObject(tag, 1, scale)

            setProperty(tag..".y",
                (vis.barCenterY[i] - barHeightBase/2) -
                ((currentHeight - barHeightBase) / 2))
            setProperty(tag..".y", vis.barCenterY[i] - (currentHeight / 2))

            setBlendMode(tag, vis.blend)
        end
    end
end

function smoothStep(a,b,t)
    if t > 1 then t = 1 end
    local f = t * t * (3 - 2 * t)
    return a + (b - a) * f
end
function hexToRgb(hex)
    hex = hex:gsub('#','')
    return tonumber('0x'..hex:sub(1,2)),
           tonumber('0x'..hex:sub(3,4)),
           tonumber('0x'..hex:sub(5,6))
end
function hsvToRgb(h,s,v)
    local c,x,m = v * s,v * s * (1 - math.abs((h / 60) % 2 - 1)),v - v * s
    local r,g,b
    if h < 60 then r,g,b = c,x,0
    elseif h < 120 then r,g,b = x,c,0
    elseif h < 180 then r,g,b = 0,c,x
    elseif h < 240 then r,g,b = 0,x,c
    elseif h < 300 then r,g,b = x,0,c
    else r,g,b = c,0,x end
    return (r + m) * 255,(g + m) * 255,(b + m) * 255
end
function getColorFromTable(i,max,colors)
    if #colors == 1 then return hexToRgb(colors[1]) end
    local pos = (i - 1) / (max - 1)
    local seg = pos * (#colors - 1)
    local idx = math.floor(seg) + 1
    local t   = seg - math.floor(seg)
    local r1,g1,b1 = hexToRgb(colors[idx])
    local r2,g2,b2 = hexToRgb(colors[math.min(idx + 1,#colors)])
    return r1 + (r2 - r1) * t,
           g1 + (g2 - g1) * t,
           b1 + (b2 - b1) * t
end
function normalizeConfig(mode,pri)
    local m = tonumber(mode) or 1
    m = math.floor(m + 0.5)
    if m < 0 then m = -m end
    if m == 0 then m = 1 end
    if m > 3 then m = 3 end
    local p = pri or {1,1,1}
    for i = 1,3 do
        local v = tonumber(p[i]) or 1
        if v < 0 then v = 0 elseif v > 1 then v = 1 end
        p[i] = v
    end
    return m,p
end