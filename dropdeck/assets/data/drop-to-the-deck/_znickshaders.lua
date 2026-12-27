--Script By Nickpoke00, Santex And Xonel
local useOnGame = true
local useOnHUD = true

local color = 'red'

local effect = 0
local strength = 1
local contrast = 1
local brightness = 0

local scale = 0

local barrel = 0
local zoom = 1
local angle = 0
local x = 0
local y = 0

local barrelhud = 0
local zoomhud = 1
local anglehud = 0
local xhud = 0
local yhud = 0

local fuerza = 0

local grande = 0

local chrom = 0

local zoomcolorola = 1
local red = 1
local green = 1
local blue = 1

local scanstrentgh = 0
local pixelline = 0

local vstrength = 0
local vsize = 0
local vred = 0
local vgreen = 0
local vblue = 0

local amt = 0
local speed = 0

local sobstren = 0
local int = 1

local smokestren = 2

local ror = 1
local ver = 1
local asus = 1

function onCreatePost()
    setProperty(".x", 1)

    makeLuaSprite("nada")
    makeLuaSprite("nada1")
    makeLuaSprite("nada2")

    makeLuaSprite("nadahud")
    makeLuaSprite("nada1hud")
    makeLuaSprite("nada2hud")
    makeLuaSprite("hudh")

    setProperty("hudh.x", 1)

    makeLuaSprite('bloomEffect', '', effect,0)
    makeLuaSprite('bloomStrength', '', strength,0)
    makeLuaSprite('bloomContrast', '', contrast,0)
    makeLuaSprite('bloomBrightness', '', brightness,0)

    makeLuaSprite('greyScale', '', scale,0)
    
    makeLuaSprite('barrel', '', barrel,0)
    makeLuaSprite('zoom', '', zoom,0)
    makeLuaSprite('angle', '', angle,0)
    makeLuaSprite('x', '', x,0)
    makeLuaSprite('y', '', y,0)

    makeLuaSprite('barrelhud', '', barrelhud,0)
    makeLuaSprite('zoomhud', '', zoomhud,0)
    makeLuaSprite('anglehud', '', anglehud,0)
    makeLuaSprite('xhud', '', xhud,0)
    makeLuaSprite('yhud', '', yhud,0)

    makeLuaSprite('strength', '', fuerza,0)

    makeLuaSprite('grande', '', grande,0)

    makeLuaSprite('chrom', '', chrom,0)

    makeLuaSprite('zoomcolorola', '', zoomcolorola,0)
    makeLuaSprite('red', '', red,0)
    makeLuaSprite('green', '', blue,0)
    makeLuaSprite('blue', '', blue,0)

    makeLuaSprite('scanstrentgh', '', scanstrentgh,0)
    makeLuaSprite('pixelline', '', pixelline,0)

    makeLuaSprite('vstrength', '', vstrength,0)
    makeLuaSprite('vsize', '', vsize,0)
    makeLuaSprite('vred', '', vred,0)
    makeLuaSprite('vgreen', '', vgreen,0)
    makeLuaSprite('vblue', '', vblue,0)

    makeLuaSprite('gtime', '', os.clock(),0)
    makeLuaSprite('gamt', '', amt,0)
    makeLuaSprite('gspeed', '', speed,0)

    makeLuaSprite('ChromSampleCount', '', Count,0)
    makeLuaSprite('ChromBlur', '', blur,0)
    makeLuaSprite('ChromFalloff', '', falloff,0)

    makeLuaSprite('crossh', '', os.clock(),0)

    makeLuaSprite('old tvh', '', os.clock(),0)

    makeLuaSprite('lightsrgbh', '', os.clock(),0)

    makeLuaSprite('effect weirdh', '', os.clock(),0)

    makeLuaSprite('statich', '', os.clock(),0)

    makeLuaSprite('crt distorsionnewh', '', os.clock(),0)

    makeLuaSprite('starfieldh', '', os.clock(),0)

    makeLuaSprite('tvh', '', os.clock(),0)

    makeLuaSprite('raytracingcubeh', '', os.clock(),0)

    makeLuaSprite('colorswitchingh', '', os.clock(),0)

    makeLuaSprite('sobstrength', '', sobstren,0)
    makeLuaSprite('sobintensity', '', int,0)

    makeLuaSprite('smoketim', '', os.clock(),0)
    makeLuaSprite('smokestren', '', smokestren,0)

    makeLuaSprite('blazeh', '', os.clock(),0)

    makeLuaSprite('gameboyh', '', os.clock(),0)

    makeLuaSprite('inverth', '', os.clock(),0)
    
    makeLuaSprite('pch', '', os.clock(),0)

    makeLuaSprite('rojo', '', ror,0)
    makeLuaSprite('verde', '', ver,0)
    makeLuaSprite('azul', '', asus,0)

    --makeLuaSprite('tag of the thing ig', '', whastevr,0)--

    runHaxeCode('game.variables["mirrorRepeat"] = game.createRuntimeShader("mirrorRepeat");')
    runHaxeCode('game.variables["mirrorRepeathud"] = game.createRuntimeShader("mirrorRepeat");')
    runHaxeCode('game.variables["cross"] = game.createRuntimeShader("cross_hatch");')
    runHaxeCode('game.variables["old tv"] = game.createRuntimeShader("old tv");') --the "cross" thing is the tag you want and "cross_hatch" thing is the name of shader--
    runHaxeCode('game.variables["lightsrgb"] = game.createRuntimeShader("lightsrgb");')
    runHaxeCode('game.variables["static"] = game.createRuntimeShader("static");')
    runHaxeCode('game.variables["effect weird"] = game.createRuntimeShader("effect weird");')
    runHaxeCode('game.variables["crt distorsionnew"] = game.createRuntimeShader("crt distorsionnew");')
    runHaxeCode('game.variables["starfield"] = game.createRuntimeShader("starfield");')
    runHaxeCode('game.variables["colorswitching"] = game.createRuntimeShader("colorswitching");')
    runHaxeCode('game.variables["tv"] = game.createRuntimeShader("tv");')
    runHaxeCode('game.variables["raytracingcube"] = game.createRuntimeShader("raytracingcube");')
    runHaxeCode('game.variables["bloomEffect"] = game.createRuntimeShader("bloom");')
    runHaxeCode('game.variables["greyScale"] = game.createRuntimeShader("greyScale");')
    runHaxeCode('game.variables["barrel"] = game.createRuntimeShader("barrelblur");')
    runHaxeCode('game.variables["barrelhud"] = game.createRuntimeShader("barrelblur");')
    runHaxeCode('game.variables["blur"] = game.createRuntimeShader("Gaussian Blur");')
    runHaxeCode('game.variables["mosaic"] = game.createRuntimeShader("mosaic");')
    runHaxeCode('game.variables["chrom"] = game.createRuntimeShader("ChromAbEffect");')
    runHaxeCode('game.variables["colorola"] = game.createRuntimeShader("ColorShader");')
    runHaxeCode('game.variables["scan"] = game.createRuntimeShader("scanline");')
    runHaxeCode('game.variables["vig"] = game.createRuntimeShader("vignette");')
    runHaxeCode('game.variables["glitchy"] = game.createRuntimeShader("Glitchy");')
    runHaxeCode('game.variables["chromaticRadialBlur"] = game.createRuntimeShader("chromaticRadialBlur");')
    runHaxeCode('game.variables["vcrshader"] = game.createRuntimeShader("vcrshader");')
    runHaxeCode('game.variables["vcr with no glitch"] = game.createRuntimeShader("vcr with no glitch");')
    runHaxeCode('game.variables["rgbeffect3"] = game.createRuntimeShader("rgbeffect3");')
    runHaxeCode('game.variables["sob"] = game.createRuntimeShader("SobelEffect");')
    runHaxeCode('game.variables["smok"] = game.createRuntimeShader("PerlinSmokeEffect");')
    runHaxeCode('game.variables["blaze"] = game.createRuntimeShader("blaze");')
    runHaxeCode('game.variables["gameboy"] = game.createRuntimeShader("gameboy");')
    runHaxeCode('game.variables["invert"] = game.createRuntimeShader("invert");')
    runHaxeCode('game.variables["pc"] = game.createRuntimeShader("pc");')
    runHaxeCode('game.variables["color"] = game.createRuntimeShader("ColorOverrideEffect");')
    if useOnGame then
        --there you need to follow the ", new ShaderFilter(game.variables["shadertag"])" pattern--
        runHaxeCode('game.camGame.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrel"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["vig"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeat"]), new ShaderFilter(game.variables["color"])]);')
    end
    if useOnHUD then
        runHaxeCode('game.camHUD.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrelhud"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["curve"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["scan"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeathud"])]);')
    end
    updateShader()
end

function updateShader()
    --the "cross" is still the tag of the shader the "iTime" is the uniform float variable from the .frag file the "crossh.x" is the makeLuaSprite tag
    runHaxeCode('game.variables["vcrshader"].setFloat("iTime", '..(getProperty('crossh.x'))..');')
    runHaxeCode('game.variables["vcr with no glitch"].setFloat("iTime", '..os.clock()..');')
    runHaxeCode('game.variables["rgbeffect3"].setFloat("iTime", '..os.clock()..');')

    runHaxeCode('game.variables["cross"].setFloat("iTime", '..(getProperty('crossh.x'))..');')

    runHaxeCode('game.variables["old tv"].setFloat("iTime", '..(getProperty('old tvh.x'))..');')

    runHaxeCode('game.variables["lightsrgb"].setFloat("iTime", '..(getProperty('lightsrgbh.x'))..');')

    runHaxeCode('game.variables["static"].setFloat("iTime", '..(getProperty('statich.x'))..');')

    runHaxeCode('game.variables["effect weird"].setFloat("iTime", '..(getProperty('effect weirdh.x'))..');')

    runHaxeCode('game.variables["crt distorsionnew"].setFloat("iTime", '..(getProperty('crt distorsionnewh.x'))..');')

    runHaxeCode('game.variables["starfield"].setFloat("iTime", '..(getProperty('starfieldh.x'))..');')

    runHaxeCode('game.variables["colorswitching"].setFloat("iTime", '..(getProperty('colorswitchingh.x'))..');')

    runHaxeCode('game.variables["raytracingcube"].setFloat("iTime", '..(getProperty('raytracingcubeh.x'))..');')

    runHaxeCode('game.variables["tv"].setFloat("iTime", '..(getProperty('tvh.x'))..');')

    runHaxeCode('game.variables["mirrorRepeat"].setFloat("x", '..(getProperty('nada1.x'))..');')
    runHaxeCode('game.variables["mirrorRepeat"].setFloat("y", '..(getProperty('nada2.x'))..');')
    runHaxeCode('game.variables["mirrorRepeat"].setFloat("angle", '..(getProperty('nada.x'))..');')
    runHaxeCode('game.variables["mirrorRepeat"].setFloat("zoom", '..(getProperty('.x'))..');')

    runHaxeCode('game.variables["mirrorRepeathud"].setFloat("x", '..(getProperty('nada1hud.x'))..');')
    runHaxeCode('game.variables["mirrorRepeathud"].setFloat("y", '..(getProperty('nada2hud.x'))..');')
    runHaxeCode('game.variables["mirrorRepeathud"].setFloat("angle", '..(getProperty('nadahud.x'))..');')
    runHaxeCode('game.variables["mirrorRepeathud"].setFloat("zoom", '..(getProperty('hudh.x'))..');')

    runHaxeCode('game.variables["bloomEffect"].setFloat("effect", '..(getProperty('bloomEffect.x'))..');')
    runHaxeCode('game.variables["bloomEffect"].setFloat("strength", '..(getProperty('bloomStrength.x'))..');')
    runHaxeCode('game.variables["bloomEffect"].setFloat("contrast", '..(getProperty('bloomContrast.x'))..');')
    runHaxeCode('game.variables["bloomEffect"].setFloat("brightness", '..(getProperty('bloomBrightness.x'))..');')

    runHaxeCode('game.variables["greyScale"].setFloat("strength", '..(getProperty('greyScale.x'))..');')

    runHaxeCode('game.variables["barrel"].setFloat("barrel", '..(getProperty('barrel.x'))..');')
    runHaxeCode('game.variables["barrel"].setFloat("zoom", '..(getProperty('zoom.x'))..');')
    runHaxeCode('game.variables["barrel"].setFloat("angle", '..(getProperty('angle.x'))..');')
    runHaxeCode('game.variables["barrel"].setFloat("x", '..(getProperty('x.x'))..');')
    runHaxeCode('game.variables["barrel"].setFloat("y", '..(getProperty('y.x'))..');')

    runHaxeCode('game.variables["barrelhud"].setFloat("barrel", '..(getProperty('barrelhud.x'))..');')
    runHaxeCode('game.variables["barrelhud"].setFloat("zoom", '..(getProperty('zoomhud.x'))..');')
    runHaxeCode('game.variables["barrelhud"].setFloat("angle", '..(getProperty('anglehud.x'))..');')
    runHaxeCode('game.variables["barrelhud"].setFloat("x", '..(getProperty('xhud.x'))..');')
    runHaxeCode('game.variables["barrelhud"].setFloat("y", '..(getProperty('yhud.x'))..');')

    runHaxeCode('game.variables["blur"].setFloat("strength", '..(getProperty('strength.x'))..');')
    
    runHaxeCode('game.variables["mosaic"].setFloat("strength", '..(getProperty('grande.x'))..');')

    runHaxeCode('game.variables["chrom"].setFloat("strength", '..(getProperty('chrom.x'))..');')

    runHaxeCode('game.variables["colorola"].setFloat("zoom", '..(getProperty('zoomcolorola.x'))..');')
    runHaxeCode('game.variables["colorola"].setFloat("red", '..(getProperty('red.x'))..');')
    runHaxeCode('game.variables["colorola"].setFloat("green", '..(getProperty('green.x'))..');')
    runHaxeCode('game.variables["colorola"].setFloat("blue", '..(getProperty('blue.x'))..');')

    runHaxeCode('game.variables["scan"].setFloat("strength", '..(getProperty('scanstrentgh.x'))..');')
    runHaxeCode('game.variables["scan"].setFloat("pixelsBetweenEachLine", '..(getProperty('pixelline.x'))..');')

    runHaxeCode('game.variables["vig"].setFloat("strength", '..(getProperty('vstrength.x'))..');')
    runHaxeCode('game.variables["vig"].setFloat("size", '..(getProperty('vsize.x'))..');')
    runHaxeCode('game.variables["vig"].setFloat("red", '..(getProperty('vred.x'))..');')
    runHaxeCode('game.variables["vig"].setFloat("green", '..(getProperty('vgreen.x'))..');')
    runHaxeCode('game.variables["vig"].setFloat("blue", '..(getProperty('vblue.x'))..');')

    runHaxeCode('game.variables["glitchy"].setFloat("iTime", '..(getProperty('gtime.x'))..');')
    runHaxeCode('game.variables["glitchy"].setFloat("AMT", '..(getProperty('gamt.x'))..');')
    runHaxeCode('game.variables["glitchy"].setFloat("SPEED", '..(getProperty('gspeed.x'))..');')

    runHaxeCode('game.variables["chromaticRadialBlur"].setFloat("Count", '..(getProperty('ChromSampleCount.x'))..');')
    runHaxeCode('game.variables["chromaticRadialBlur"].setFloat("blur", '..(getProperty('ChromBlur.x'))..');')
    runHaxeCode('game.variables["chromaticRadialBlur"].setFloat("falloff", '..(getProperty('ChromFalloff.x'))..');')

    runHaxeCode('game.variables["sob"].setFloat("strength", '..(getProperty('sobstrength.x'))..');')
    runHaxeCode('game.variables["sob"].setFloat("intensity", '..(getProperty('sobintensity.x'))..');')

    runHaxeCode('game.variables["smok"].setFloat("smokeStrength", '..(getProperty('smokestren.x'))..');')
    runHaxeCode('game.variables["smok"].setFloat("iTime", '..(getProperty('smoketim.x'))..');')

    runHaxeCode('game.variables["blaze"].setFloat("iTime", '..(getProperty('blazeh.x'))..');')

    runHaxeCode('game.variables["gameboy"].setFloat("iTime", '..(getProperty('gameboyh.x'))..');')

    runHaxeCode('game.variables["invert"].setFloat("iTime", '..(getProperty('inverth.x'))..');')

    runHaxeCode('game.variables["pc"].setFloat("iTime", '..(getProperty('pch.x'))..');')

    runHaxeCode('game.variables["color"].setFloat("red", '..(getProperty('rojo.x'))..');')
    runHaxeCode('game.variables["color"].setFloat("green", '..(getProperty('verde.x'))..');')
    runHaxeCode('game.variables["color"].setFloat("blue", '..(getProperty('azul.x'))..');')
end

function onUpdate(elapsed)
    setProperty("smoketim.x", os.clock())
    setProperty("gtime.x", os.clock())
    setProperty("crossh.x", os.clock())
    setProperty("old tvh.x", os.clock())
    setProperty("lightsrgbh.x", os.clock())
    setProperty("effect weirdh.x", os.clock())
    setProperty("statich.x", os.clock())
    setProperty("crt distorsionnewh.x", os.clock())
    setProperty("starfieldh.x", os.clock())
    setProperty("tvh.x", os.clock())
    setProperty("raytracingcubeh.x", os.clock())
    setProperty("colorswitchingh.x", os.clock())
    setProperty("blazeh.x", os.clock())
    setProperty("gameboyh.x", os.clock())
    setProperty("inverth.x", os.clock())
    setProperty("pch.x", os.clock())
    updateShader()
    if getProperty("hudh.x") == 0 then
        setProperty("hudh.x", 1)
    end
    if getProperty(".x") == 0 then
        setProperty(".x", 1)
    end
end

function onEvent(eventName, value1, value2)
    if eventName == 'rainbow' and string.lower(value1) == 'on' then
        ses = stepCrochet*0.001*value2
        doTweenX("change", "rojo", 1, ses, "linear")
        doTweenX("change0.2", "verde", 0.5, ses, "linear")
        doTweenX("change0.4", "azul", 0.5, ses, "linear")
        cancelTween("change155")
        cancelTween("change255")
        cancelTween("change355")
        cancelTween("change455")
        cancelTween("change555")
        cancelTween("change655")
    end
    if eventName == 'rainbow' and string.lower(value1) == 'on2' then
        ses = stepCrochet*0.001*value2
        cancelTween("change1")
        cancelTween("change2")
        cancelTween("change3")
        cancelTween("change4")
        cancelTween("change5")
        cancelTween("change6")
        doTweenX("change55", "rojo", 1, ses, "linear")
        doTweenX("change0.255", "verde", 0, ses, "linear")
        doTweenX("change0.455", "azul", 0, ses, "linear")
    end
    if eventName == 'rainbow' and string.lower(value1) == 'off' then
        ses = stepCrochet*0.001*value2
        cancelTween("change1")
        cancelTween("change2")
        cancelTween("change3")
        cancelTween("change4")
        cancelTween("change5")
        cancelTween("change6")

        doTweenX("change7", "rojo", 1, ses, "linear")
        doTweenX("change8", "verde", 1, ses, "linear")
        doTweenX("change9", "azul", 1, ses, "linear")
    end
    function onTweenCompleted(tag)
        if tag == 'change' then
            doTweenX("change1", "verde", 1, ses, "linear")
        end
        if tag == 'change1' then
            doTweenX("change2", "rojo", 0.5, ses, "linear")
        end
        if tag == 'change2' then
            doTweenX("change3", "azul", 1, ses, "linear")
        end
        if tag == 'change3' then
            doTweenX("change4", "verde", 0.5, ses, "linear")
        end
        if tag == 'change4' then
            doTweenX("change5", "rojo", 1, ses, "linear")
        end
        if tag == 'change5' then
            doTweenX("change6", "azul", 0.5, ses, "linear")
        end
        if tag == 'change6' then
            doTweenX("change1", "verde", 1, ses, "linear")
        end

        if tag == 'change55' then
            doTweenX("change155", "verde", 1, ses, "linear")
        end
        if tag == 'change155' then
            doTweenX("change255", "rojo", 0, ses, "linear")
        end
        if tag == 'change255' then
            doTweenX("change355", "azul", 1, ses, "linear")
        end
        if tag == 'change355' then
            doTweenX("change455", "verde", 0, ses, "linear")
        end
        if tag == 'change455' then
            doTweenX("change555", "rojo", 1, ses, "linear")
        end
        if tag == 'change555' then
            doTweenX("change655", "azul", 0, ses, "linear")
        end
        if tag == 'change655' then
            doTweenX("change155", "verde", 1, ses, "linear")
        end
    end
    if eventName == 'cross' and string.lower(value1) == 'on' then
        if useOnGame then
            runHaxeCode('game.camGame.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrel"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["vig"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeat"]), new ShaderFilter(game.variables["cross"])]);')
        end
        if useOnHUD then
            runHaxeCode('game.camHUD.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrelhud"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["curve"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["scan"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeathud"]), new ShaderFilter(game.variables["cross"])]);')
        end
    end
    if eventName == 'cross' and string.lower(value1) == 'off' then
        if useOnGame then
            runHaxeCode('game.camGame.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrel"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["vig"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeat"])]);')
        end
        if useOnHUD then
            runHaxeCode('game.camHUD.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrelhud"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["curve"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["scan"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeathud"])]);')
        end
    end
    if eventName == 'smoke' and string.lower(value1) == 'on' then
        if useOnGame then
            runHaxeCode('game.camGame.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrel"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["vig"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["smok"]), new ShaderFilter(game.variables["mirrorRepeat"])]);')
        end
        if useOnHUD then
            runHaxeCode('game.camHUD.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrelhud"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["curve"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["scan"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeathud"])]);')
        end
    end
    if eventName == 'smoke' and string.lower(value1) == 'off' then
        if useOnGame then
            runHaxeCode('game.camGame.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrel"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["vig"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeat"])]);')
        end
        if useOnHUD then
            runHaxeCode('game.camHUD.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrelhud"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["curve"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["scan"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeathud"])]);')
        end
    end
    if eventName == 'old tv' and string.lower(value1) == 'on' then
        if useOnGame then
            runHaxeCode('game.camGame.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrel"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["vig"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeat"]), new ShaderFilter(game.variables["old tv"])]);')
        end
        if useOnHUD then
            runHaxeCode('game.camHUD.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrelhud"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["curve"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["scan"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeathud"]), new ShaderFilter(game.variables["old tv"])]);')
        end
    end
    if eventName == 'old tv' and string.lower(value1) == 'off' then
        if useOnGame then
            runHaxeCode('game.camGame.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrel"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["vig"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeat"])]);')
        end
        if useOnHUD then
            runHaxeCode('game.camHUD.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrelhud"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["curve"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["scan"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeathud"])]);')
        end
    end
    if eventName == 'lightsrgb' and string.lower(value1) == 'on' then
        if useOnGame then
            runHaxeCode('game.camGame.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrel"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["vig"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeat"]), new ShaderFilter(game.variables["lightsrgb"])]);')
        end
        if useOnHUD then
            runHaxeCode('game.camHUD.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrelhud"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["curve"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["scan"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeathud"])]);')
        end
    end
    if eventName == 'lightsrgb' and string.lower(value1) == 'off' then
        if useOnGame then
            runHaxeCode('game.camGame.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrel"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["vig"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeat"])]);')
        end
        if useOnHUD then
            runHaxeCode('game.camHUD.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrelhud"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["curve"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["scan"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeathud"])]);')
        end
    end
    if eventName == 'effect weird' and string.lower(value1) == 'on' then
        if useOnGame then
            runHaxeCode('game.camGame.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrel"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["vig"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeat"]), new ShaderFilter(game.variables["effect weird"])]);')
        end
        if useOnHUD then
            runHaxeCode('game.camHUD.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrelhud"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["curve"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["scan"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeathud"]), new ShaderFilter(game.variables["effect weird"])]);')
        end
    end
    if eventName == 'effect weird' and string.lower(value1) == 'off' then
        if useOnGame then
            runHaxeCode('game.camGame.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrel"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["vig"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeat"])]);')
        end
        if useOnHUD then
            runHaxeCode('game.camHUD.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrelhud"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["curve"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["scan"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeathud"])]);')
        end
    end
    if eventName == 'static' and string.lower(value1) == 'on' then
        if useOnGame then
            runHaxeCode('game.camGame.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrel"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["vig"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeat"]), new ShaderFilter(game.variables["static"])]);')
        end
        if useOnHUD then
            runHaxeCode('game.camHUD.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrelhud"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["curve"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["scan"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeathud"]), new ShaderFilter(game.variables["static"])]);')
        end
    end
    if eventName == 'static' and string.lower(value1) == 'off' then
        if useOnGame then
            runHaxeCode('game.camGame.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrel"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["vig"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeat"])]);')
        end
        if useOnHUD then
            runHaxeCode('game.camHUD.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrelhud"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["curve"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["scan"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeathud"])]);')
        end
    end
    if eventName == 'crt distorsionnew' and string.lower(value1) == 'on' then
        if useOnGame then
            runHaxeCode('game.camGame.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrel"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["vig"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeat"]), new ShaderFilter(game.variables["crt distorsionnew"])]);')
        end
        if useOnHUD then
            runHaxeCode('game.camHUD.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrelhud"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["curve"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["scan"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeathud"]), new ShaderFilter(game.variables["crt distorsionnew"])]);')
        end
    end
    if eventName == 'crt distorsionnew' and string.lower(value1) == 'off' then
        if useOnGame then
            runHaxeCode('game.camGame.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrel"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["vig"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeat"])]);')
        end
        if useOnHUD then
            runHaxeCode('game.camHUD.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrelhud"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["curve"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["scan"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeathud"])]);')
        end
    end
    if eventName == 'starfield' and string.lower(value1) == 'on' then
        if useOnGame then
            runHaxeCode('game.camGame.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrel"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["vig"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeat"]), new ShaderFilter(game.variables["starfield"])]);')
        end
        if useOnHUD then
            runHaxeCode('game.camHUD.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrelhud"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["curve"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["scan"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeathud"])]);')
        end
    end
    if eventName == 'starfield' and string.lower(value1) == 'off' then
        if useOnGame then
            runHaxeCode('game.camGame.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrel"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["vig"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeat"])]);')
        end
        if useOnHUD then
            runHaxeCode('game.camHUD.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrelhud"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["curve"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["scan"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeathud"])]);')
        end
    end
    if eventName == 'tv' and string.lower(value1) == 'on' then
        if useOnGame then
            runHaxeCode('game.camGame.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrel"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["vig"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeat"]), new ShaderFilter(game.variables["tv"])]);')
        end
        if useOnHUD then
            runHaxeCode('game.camHUD.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrelhud"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["curve"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["scan"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeathud"])]);')
        end
    end
    if eventName == 'tv' and string.lower(value1) == 'off' then
        if useOnGame then
            runHaxeCode('game.camGame.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrel"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["vig"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeat"])]);')
        end
        if useOnHUD then
            runHaxeCode('game.camHUD.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrelhud"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["curve"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["scan"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeathud"])]);')
        end
    end
    if eventName == 'raytracingcube' and string.lower(value1) == 'on' then
        if useOnGame then
            runHaxeCode('game.camGame.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrel"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["vig"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeat"]), new ShaderFilter(game.variables["raytracingcube"])]);')
        end
        if useOnHUD then
            runHaxeCode('game.camHUD.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrelhud"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["curve"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["scan"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeathud"])]);')
        end
    end
    if eventName == 'raytracingcube' and string.lower(value1) == 'off' then
        if useOnGame then
            runHaxeCode('game.camGame.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrel"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["vig"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeat"])]);')
        end
        if useOnHUD then
            runHaxeCode('game.camHUD.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrelhud"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["curve"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["scan"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeathud"])]);')
        end
    end
    if eventName == 'colorswitching' and string.lower(value1) == 'on' then
        if useOnGame then
            runHaxeCode('game.camGame.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrel"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["vig"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeat"]), new ShaderFilter(game.variables["colorswitching"])]);')
        end
        if useOnHUD then
            runHaxeCode('game.camHUD.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrelhud"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["curve"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["scan"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeathud"]), new ShaderFilter(game.variables["colorswitching"])]);')
        end
    end
    if eventName == 'colorswitching' and string.lower(value1) == 'off' then
        if useOnGame then
            runHaxeCode('game.camGame.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrel"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["vig"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeat"])]);')
        end
        if useOnHUD then
            runHaxeCode('game.camHUD.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrelhud"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["curve"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["scan"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeathud"])]);')
        end
    end
    if eventName == 'blaze' and string.lower(value1) == 'on' then
        if useOnGame then
            runHaxeCode('game.camGame.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrel"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["vig"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["blaze"]), new ShaderFilter(game.variables["mirrorRepeat"])])')
        end
        if useOnHUD then
            runHaxeCode('game.camHUD.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrelhud"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["curve"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["scan"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeathud"])]);')
        end
    end
    if eventName == 'blaze' and string.lower(value1) == 'off' then
        if useOnGame then
            runHaxeCode('game.camGame.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrel"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["vig"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeat"])]);')
        end
        if useOnHUD then
            runHaxeCode('game.camHUD.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrelhud"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["curve"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["scan"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeathud"])]);')
        end
    end
    if eventName == 'gameboy' and string.lower(value1) == 'on' then
        if useOnGame then
            runHaxeCode('game.camGame.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrel"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["vig"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["gameboy"]), new ShaderFilter(game.variables["mirrorRepeat"])])')
        end
        if useOnHUD then
            runHaxeCode('game.camHUD.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrelhud"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["curve"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["scan"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["gameboy"]), new ShaderFilter(game.variables["mirrorRepeathud"])]);')
        end
    end
    if eventName == 'gameboy' and string.lower(value1) == 'off' then
        if useOnGame then
            runHaxeCode('game.camGame.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrel"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["vig"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeat"])]);')
        end
        if useOnHUD then
            runHaxeCode('game.camHUD.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrelhud"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["curve"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["scan"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeathud"])]);')
        end
    end
    if eventName == 'invert' and string.lower(value1) == 'on' then
        if useOnGame then
            runHaxeCode('game.camGame.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrel"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["vig"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["invert"]), new ShaderFilter(game.variables["mirrorRepeat"])])')
        end
        if useOnHUD then
            runHaxeCode('game.camHUD.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrelhud"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["curve"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["scan"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeathud"])]);')
        end
    end
    if eventName == 'invert' and string.lower(value1) == 'off' then
        if useOnGame then
            runHaxeCode('game.camGame.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrel"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["vig"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeat"])]);')
        end
        if useOnHUD then
            runHaxeCode('game.camHUD.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrelhud"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["curve"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["scan"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeathud"])]);')
        end
    end
    if eventName == 'pc' and string.lower(value1) == 'on' then
        if useOnGame then
            runHaxeCode('game.camGame.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrel"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["vig"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["pc"]), new ShaderFilter(game.variables["mirrorRepeat"])])')
        end
        if useOnHUD then
            runHaxeCode('game.camHUD.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrelhud"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["curve"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["scan"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["pc"]), new ShaderFilter(game.variables["mirrorRepeathud"])]);')
        end
    end
    if eventName == 'pc' and string.lower(value1) == 'off' then
        if useOnGame then
            runHaxeCode('game.camGame.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrel"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["vig"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeat"])]);')
        end
        if useOnHUD then
            runHaxeCode('game.camHUD.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"]), new ShaderFilter(game.variables["barrelhud"]), new ShaderFilter(game.variables["blur"]), new ShaderFilter(game.variables["mosaic"]), new ShaderFilter(game.variables["chrom"]), new ShaderFilter(game.variables["curve"]), new ShaderFilter(game.variables["colorola"]), new ShaderFilter(game.variables["scan"]), new ShaderFilter(game.variables["glitchy"]), new ShaderFilter(game.variables["sob"]), new ShaderFilter(game.variables["mirrorRepeathud"])]);')
        end
    end
    --if eventName == 'hi' then
    --doTweenX('pene', 'pene1', value1, value2, 'linear')
    --end
    --in the "pene" you put anything (it doesnt matter lol) in the "pene1" you put makeLuaSprite tag value1 is the thing and value2 is the time
    if eventName == 'mirrorBeat' then
        thingi = tonumber(split(value1,',')[1])
        mirrorhud = tonumber(split(value1,',')[2])
        setProperty('.x', getProperty(".x") + thingi - 1)
        setProperty('hudh.x', getProperty("hudh.x") + mirrorhud - 1)
        doTweenX('mirrorZoom', '', 1, 0.4, 'cubeOut')
        doTweenX('mirrorZoom1', 'hudh', 1, 0.4, 'cubeOut')
    end

    if eventName == 'mirrorBeatShake' then
        thingi = tonumber(split(value1,',')[1])
        mirrorhud = tonumber(split(value1,',')[2])
        setProperty('.x', getProperty(".x") + thingi - 1)
        setProperty('hudh.x', getProperty("hudh.x") + mirrorhud - 1)
        doTweenX('mirrorZoom', '', 1, 0.4, 'cubeOut')
        doTweenX('mirrorZoom1', 'hudh', 1, 0.4, 'cubeOut')
    end

    if eventName == 'greyScale' then
        doTweenX('greyScale', 'greyScale', value1, value2, 'linear')
    end

    if eventName == 'SobelIntensity' then
        doTweenX('sI', 'sobintensity', value1, value2, 'linear')
    end
    if eventName == 'SobelEffect' then
        doTweenX('sS', 'sobstrength', value1, value2, 'linear')
    end
    if eventName == 'SobelFlash' then
        setProperty("sobstrength.x", value1)
        doTweenX('sfla', 'sobstrength', 0, value2, 'linear')
    end
    
    if eventName == 'bloomHigh' then
        setProperty('bloomEffect.x', 0.8)
        setProperty('bloomStrength.x', 1.6)

        doTweenX("bloomEffect", "bloomEffect", 0, value1, "linear")
        doTweenX("bloomStrength", "bloomStrength", 0, value1, "linear")
    end

    if eventName == 'bloomMed' then
        setProperty('bloomEffect.x', 0.5)
        setProperty('bloomStrength.x', 1.3)

        doTweenX("bloomEffect", "bloomEffect", 0, value1, "linear")
        doTweenX("bloomStrength", "bloomStrength", 0, value1, "linear")
    end

    if eventName == 'bloomLow' then
        setProperty('bloomEffect.x', 0.2)
        setProperty('bloomStrength.x', 1)

        doTweenX("bloomEffect", "bloomEffect", 0, value1, "linear")
        doTweenX("bloomStrength", "bloomStrength", 0, value1, "linear")
    end

    if eventName == 'bloom' then
        doTweenX("bloomEffect", "bloomEffect", value1, value2, "linear")
        doTweenX("bloomStrength", "bloomStrength", value1 * 2, value2, "linear")
    end

    if eventName == 'barrel' then
        thingib = tonumber(split(value1,',')[1])
        barrelhud = tonumber(split(value1,',')[2])
        doTweenX("blarrel", "barrel", thingib, value2, "linear")
        doTweenX("blarrelh", "barrelhud", barrelhud, value2, "linear")
        if eventName == 'barrel' and string.lower(value1) == '0,0' then
        doTweenX("blarrel", "barrel", thingib, value2, "cubeIn")
        doTweenX("blarrelh", "barrelhud", barrelhud, value2, "cubeIn")
    end
end

    if eventName == 'barrelbeat' then
        thingib = tonumber(split(value1,',')[1])
        barrelhud = tonumber(split(value1,',')[2])
        setProperty('barrel.x', thingib)
        setProperty('barrelhud.x', barrelhud)
        doTweenX('blarrelb', 'barrel', 0, 0.4, 'cubeOut')
        doTweenX('blarrelbh', 'barrelhud', 0, 0.4, 'cubeOut')
    end

    if eventName == 'barrelangle' then
        thingib = tonumber(split(value1,',')[1])
        barrelhud = tonumber(split(value1,',')[2])
        doTweenX("blarrela", "angle", thingib, value2, "cubeIn")
        doTweenX("blarrelahud", "anglehud", barrelhud, value2, "cubeIn")
    end

    if eventName == 'barrelx' then
        thingib = tonumber(split(value1,',')[1])
        barrelhud = tonumber(split(value1,',')[2])
        doTweenX("blarrelx", "x", thingib, value2, "cubeInOut")
        doTweenX("blarrelxhud", "xhud", barrelhud, value2, "cubeInOut")
    end

    if eventName == 'barrely' then
        thingib = tonumber(split(value1,',')[1])
        barrelhud = tonumber(split(value1,',')[2])
        doTweenX("blarrely", "y", thingi, value2, "cubeInOut")
        doTweenX("blarrelyhud", "yhud", barrelhud, value2, "cubeInOut")
    end

    if eventName == 'barrelzoom' then
        thingib = tonumber(split(value1,',')[1])
        barrelhud = tonumber(split(value1,',')[2])
        doTweenX("blarrelz", "zoom", thingib, value2, "cubeOut")
        doTweenX("blarrelzhud", "zoomhud", barrelhud, value2, "cubeOut")
        if eventName == 'barrelzoom' and string.lower(value1) == '1' then
        doTweenX("blarrelz", "zoom", thingib, value2, "cubeIn")
        doTweenX("blarrelzhud", "zoomhud", barrelhud, value2, "cubeIn")
    end
end

    if eventName == 'blur' then
        doTweenX("blurp", "strength", value1, value2, "linear")
    end

    if eventName == 'blurbeat' then
        setProperty('strength.x', value1)
        doTweenX('blurpe', 'strength', 0, 0.4, 'cubeOut')
    end

    if eventName == 'blurbeat2' then
        thingi = tonumber(split(value1,',')[1])
        mirrorhud = tonumber(split(value1,',')[2])
        setProperty('.x', getProperty(".x") + thingi - 1)
        setProperty('hudh.x', getProperty("hudh.x") + mirrorhud - 1)
        doTweenX('mirrorZoom', '', 1, 0.4, 'cubeOut')
        doTweenX('mirrorZoom1', 'hudh', 1, 0.4, 'cubeOut')
        setProperty('strength.x', 1)
        doTweenX('blurpe', 'strength', 0, 0.4, 'cubeOut')
    end

    if eventName == 'pixel' then
        doTweenX("mosaicx", "grande", value1, value2, "linear")
    end

    if eventName == 'chromaticabberthing' then
        doTweenX("chrommove", "chrom", value1, value2, "linear")
        function onTweenCompleted(tag)
            if tag == 'chrommove' then
            doTweenX("chrommove1", "chrom", 0, 0.1, "linear")
        end
    end
end
if eventName == 'chromaticabber' then
    doTweenX("chrommove", "chrom", value1, value2, "linear")
end
if eventName == 'colorfill' and string.lower(value1) == 'red' then
    doTweenX("colorred", "red", 1, value2, "linear")
    doTweenX("colorblue", "blue", 0, value2, "linear")
    doTweenX("colorgreen", "green", 0, value2, "linear")
end
if eventName == 'colorfill' and string.lower(value1) == 'blue' then
    doTweenX("colorred", "red", 0, value2, "linear")
    doTweenX("colorblue", "blue", 1, value2, "linear")
    doTweenX("colorgreen", "green", 0, value2, "linear")
end
if eventName == 'colorfill' and string.lower(value1) == 'green' then
    doTweenX("colorred", "red", 0, value2, "linear")
    doTweenX("colorblue", "blue", 0, value2, "linear")
    doTweenX("colorgreen", "green", 1, value2, "linear")
end
if eventName == 'colorfill' and string.lower(value1) == 'off' then
    doTweenX("colorred", "red", 1, value2, "linear")
    doTweenX("colorblue", "blue", 1, value2, "linear")
    doTweenX("colorgreen", "green", 1, value2, "linear")
end
if eventName == 'scanline' then
    doTweenX("scanthingpix", "pixelline", value1, value2, "linear")
    doTweenX("scanthing", "scanstrentgh", value1, value2, "linear")
end
if eventName == 'glitch' then
    setProperty("gamt.x", value1)
    setProperty("gspeed.x", value2)
end
if eventName == 'vignette' then
    vf = tonumber(split(value1,',')[1])
    vs = tonumber(split(value1,',')[2])
    vr = tonumber(split(value1,',')[3])
    vg = tonumber(split(value1,',')[4])
    vb = tonumber(split(value1,',')[5])
    doTweenX("fuerzavig", "vstrength", vf, value2, "linear")
    doTweenX("sizevig", "vsize", vs, value2, "linear")
    doTweenX("redvig", "vred", vr, value2, "linear")
    doTweenX("greenvig", "vgreen", vg, value2, "linear")
    doTweenX("bluevig", "vblue", vb, value2, "linear")
end
if eventName == 'chromaticRadialBlur' then
    if value1 == 'on' then
        setProperty('ChromSampleCount.x', 70)
        setProperty('ChromBlur.x', 1)
        setProperty('ChromFalloff.x', 3.95)

        runHaxeCode('game.camGame.setFilters([new ShaderFilter(game.variables["mirrorRepeat"]), new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["chromaticRadialBlur"]), new ShaderFilter(game.variables["greyScale"])]);')
        runHaxeCode('game.camHUD.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["chromaticRadialBlur"]), new ShaderFilter(game.variables["greyScale"])]);')
    end

    if value1 == 'off' then
        setProperty('ChromSampleCount.x', 0)
        setProperty('ChromBlur.x', 0)
        setProperty('ChromFalloff.x', 0)

        runHaxeCode('game.camGame.setFilters([new ShaderFilter(game.variables["mirrorRepeat"]), new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"])]);')
        runHaxeCode('game.camHUD.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"])]);')
    end
end
if eventName == 'crazyshader' then
    if value1 == 'on' then
        runHaxeCode('game.camGame.setFilters([new ShaderFilter(game.variables["mirrorRepeat"]), new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["vcrshader"]), new ShaderFilter(game.variables["greyScale"])]);')
        runHaxeCode('game.camHUD.setFilters([ new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["vcrshader"]), new ShaderFilter(game.variables["greyScale"])]);')
    end

    if value1 == 'off' then
        runHaxeCode('game.camGame.setFilters([new ShaderFilter(game.variables["mirrorRepeat"]), new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"])]);')
        runHaxeCode('game.camHUD.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"])]);')
    end
end
if eventName == 'VcrWithGlitch' then
    if value1 == 'on' then
        runHaxeCode('game.camGame.setFilters([new ShaderFilter(game.variables["mirrorRepeat"]), new ShaderFilter(game.variables["bloomEffect"]),  new ShaderFilter(game.variables["vcr with no glitch"]), new ShaderFilter(game.variables["vcrshader"]), new ShaderFilter(game.variables["greyScale"])]);')
        runHaxeCode('game.camHUD.setFilters([ new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["vcr with no glitch"]), new ShaderFilter(game.variables["greyScale"])]);')
    end

    if value1 == 'off' then
        runHaxeCode('game.camGame.setFilters([new ShaderFilter(game.variables["mirrorRepeat"]), new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"])]);')
        runHaxeCode('game.camHUD.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"])]);')
    end
end
if eventName == 'rgbeffect' then
    if value1 == 'on' then
        runHaxeCode('game.camGame.setFilters([new ShaderFilter(game.variables["mirrorRepeat"]), new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["rgbeffect3"]),  new ShaderFilter(game.variables["chromaticRadialBlur"]), new ShaderFilter(game.variables["greyScale"])]);')
        runHaxeCode('game.camHUD.setFilters([ new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["rgbeffect3"]),  new ShaderFilter(game.variables["chromaticRadialBlur"]), new ShaderFilter(game.variables["greyScale"])]);')
    end

    if value1 == 'off' then
        runHaxeCode('game.camGame.setFilters([new ShaderFilter(game.variables["mirrorRepeat"]), new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"])]);')
        runHaxeCode('game.camHUD.setFilters([new ShaderFilter(game.variables["bloomEffect"]), new ShaderFilter(game.variables["greyScale"])]);')
    end
end
if eventName == 'ChromBeat' then
    setProperty('chrom.x', 0.009)
    doTweenX('chrom', 'chrom', 0, 1, 'cubeOut')
end
end
function split (inputstr, sep)
    if sep == nil then
            sep = "%s"
    end
    local t={}
    for str in string.gmatch(inputstr, "([^"..sep.."]+)") do
            table.insert(t, str)
    end
    return t
end