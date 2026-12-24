--CODIGO BY SEBAS_AGUA
function MHI(tag, ptha, x, y, Sx, Sy, o)
    makeLuaSprite(tag, ptha, x, y)
	setObjectCamera(tag, 'hud')
	scaleObject(tag, Sx, Sy)
	addLuaSprite(tag)
end

local cachedHudText = {}
function MHT(tag, text, w, x, y, alig, o)
    if not cachedHudText[tag] then
        makeLuaText(tag, text, w, x, y)
        setTextAlignment(tag, alig)
        setTextBorder(tag, 0, '000000')
        setTextFont(tag, 'FNFont.ttf')
        setProperty(tag .. '.antialiasing', false)
        setTextSize(tag, 75)
        setTextColor(tag, '000000')
        addLuaText(tag)
        setObjectOrder(tag, o)
        cachedHudText[tag] = true
    else
        setTextString(tag, text or '')
        setProperty(tag .. '.x', x)
        setProperty(tag .. '.y', y)
    end
end


 
function onCreatePost()

makeAnimatedLuaSprite('HudBf','Hud/HudBf',340,455);
addAnimationByPrefix('HudBf', 'Neutral', 'Neutral', 24, true);
setObjectCamera('HudBf', 'camHUD')
scaleObject('HudBf',0.83,0.83);
addLuaSprite('HudBf')

makeAnimatedLuaSprite('HudBf1','Hud/HudBf',320,385);
addAnimationByPrefix('HudBf1', 'Perdiendo', 'Perdiendo', 24, true);
setObjectCamera('HudBf1', 'camHUD')
setProperty('HudBf1.visible', false)
scaleObject('HudBf1',0.83,0.83);
addLuaSprite('HudBf1')
    makeLuaText('healthText', '' .. math.floor(getProperty("health") * 50), 300, screenWidth / 2 - 300 / 2, screenHeight / 2 - 300 / 1.5)
    addLuaText('healthText')
		setTextFont('healthText', 'gumball.ttf')
    setTextSize('healthText', 30);

		makeLuaText('BF', 'BF', 1280, -455, 557)
		setTextFont('BF', 'gumball.ttf')
		setTextSize('BF', 45)
    setTextSize('BF', 30);
		setObjectCamera('BF', 'hud')
		setProperty('BF.alpha',1)
		addLuaText('BF')

    setProperty('healthBar.visible', false)

    MHI('Opo-G', 'Hud/healtbart1', 50, downscroll and 450 or 450, 1, 1, 3)
    setProperty('Opo-G.color', getColorFromHex(rgbToHex(getProperty('boyfriend.healthColorArray'))))
	scaleObject('Opo-G',0.3,0.3);
    MHI('Opo-R', 'Hud/healtbart1', 50, downscroll and 450 or 450, 1, 1, 4)
    setProperty('Opo-R.color', getColorFromHex(rgbToHex(getProperty('dad.healthColorArray'))))
	scaleObject('Opo-R',0.3,0.3);
    MHI('Opo-line', 'Hud/healt', 50, downscroll and 450 or 450, 1, 1, 2)
	scaleObject('Opo-line',0.3,0.3);

end

function onUpdatePost(elapsed)

    setTextString('healthText', '' .. math.floor(getProperty("health") * 50))
    setProperty('healthBar.x', -24300)
    setProperty('healthText.y', 595)
    setProperty('healthText.x', 50)
    curHealth = (getProperty('health')/2)
	setProperty('Play-R._frame.frame.width', (math.lerp(100, 0, 1-curHealth)));
    setProperty('Opo-R._frame.frame.width', 15 + (math.lerp(2000, 0, curHealth)));

    h = round(getProperty('healthBar.percent'), 	0)

    MHT('Op-HPs', SubH(100-h), 500, getProperty('Opo-line.x')-100, getProperty('Opo-line.y')+12,'left', 9)


    setTextString('scoreTxt', 'Score: ' ..score.. ' | Misses: ' ..misses.. ' | Rating: ' ..ratingName.. ' (' ..round(rating,2)..'%) | Timer: ' ..fixTimer((songLength) - getSongPosition() + noteOffset))

		if getProperty('health') < 0.4 then
setProperty('HudBf.visible', false)
setProperty('HudBf1.visible', true)
		else
setProperty('HudBf.visible', true)
setProperty('HudBf1.visible', false)
			
	end
	
end


function fixTimer(millisecond)
    local seconds = math.floor(millisecond / 1000)
    return string.format('%01d:%02d', (seconds / 60) % 60, seconds % 60)  
end

function SubH(num)
end

function round(x, n)
    n = math.pow(10, n or 0)
    x = x * n
    if x >= 0 then x = math.floor(x + 0.5) else x = math.ceil(x - 0.5) end
    return x / n
end

function math.lerp(a, b, t)
	return a + t * (b - a);
end

function rgbToHex(array)
	return string.format('%.2x%.2x%.2x', array[1], array[2], array[3])
end
