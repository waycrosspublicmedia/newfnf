function onCreate()
    setPropertyFromClass('backend.ClientPrefs','data.middleScroll', true)
end


function onCreatePost()
    makeLuaSprite("background", "stages/snow/back",  -160, 100)
    setScrollFactor("background", 1, 1)
    scaleObject('background', 1.15, 1.15);
    addLuaSprite("background", false)

    makeLuaSprite("person1", "chai",  -960, 900)
    setScrollFactor("person1", 1, 1)
    scaleObject('person1', 2, 2);
    addLuaSprite("person1", true)

    makeAnimatedLuaSprite('boom', 'boom', -50, 600)
    setScrollFactor('boom', 1.1, 1.1);
    addLuaSprite('boom', true);
    scaleObject('boom', 3, 3);
    setProperty("boom.alpha", 0)

    makeLuaSprite("person2", "brewy",  -960, 900)
    setScrollFactor("person2", 1, 1)
    scaleObject('person2', 2, 2);
    addLuaSprite("person2", true)

    makeLuaSprite("person3", "cam",  -960, 900)
    setScrollFactor("person3", 1, 1)
    scaleObject('person3', 2, 2);
    addLuaSprite("person3", true)

    makeLuaSprite("person4", "ilya",  -960, 900)
    setScrollFactor("person4", 1, 1)
    scaleObject('person4', 2, 2);
    addLuaSprite("person4", true)

    makeLuaSprite("person5", "halul",  -960, 900)
    setScrollFactor("person5", 1, 1)
    scaleObject('person5', 2, 2);
    addLuaSprite("person5", true)

    makeLuaSprite("person6", "mazi",  -960, 900)
    setScrollFactor("person6", 1, 1)
    scaleObject('person6', 2, 2);
    addLuaSprite("person6", true)

    makeLuaSprite("person7", "mello",  -960, 900)
    setScrollFactor("person7", 1, 1)
    scaleObject('person7', 2, 2);
    addLuaSprite("person7", true)

    makeLuaSprite("person8", "miku",  -960, 900)
    setScrollFactor("person8", 1, 1)
    scaleObject('person8', 2, 2);
    addLuaSprite("person8", true)

    makeLuaSprite("person9", "moshi",  -960, 900)
    setScrollFactor("person9", 1, 1)
    scaleObject('person9', 2, 2);
    addLuaSprite("person9", true)

    makeLuaSprite("person10", "peu",  -960, 900)
    setScrollFactor("person10", 1, 1)
    scaleObject('person10', 2, 2);
    addLuaSprite("person10", true)

    makeLuaSprite("person11", "ptr",  -960, 900)
    setScrollFactor("person11", 1, 1)
    scaleObject('person11', 2, 2);
    addLuaSprite("person11", true)

    makeLuaSprite("person12", "rox",  -960, 900)
    setScrollFactor("person12", 1, 1)
    scaleObject('person12', 2, 2);
    addLuaSprite("person12", true)
    
    makeLuaSprite("person13", "sam",  -960, 900)
    setScrollFactor("person13", 1, 1)
    scaleObject('person13', 2, 2);
    addLuaSprite("person13", true)

    makeLuaSprite("person14", "skarlet",  -960, 900)
    setScrollFactor("person14", 1, 1)
    scaleObject('person14', 2, 2);
    addLuaSprite("person14", true)
    
    makeLuaSprite("person15", "slender",  -960, 900)
    setScrollFactor("person15", 1, 1)
    scaleObject('person15', 2, 2);
    addLuaSprite("person15", true)

    makeAnimatedLuaSprite('snow', 'stages/snow/sno', -220, 300)addAnimationByPrefix('snow','sno idle','sno idle',6,true)
	setScrollFactor('snow', 1.1, 1.1);
	scaleObject('snow', 5, 5);
    addLuaSprite('snow', true);

    triggerEvent("Camera Follow Pos", 600, 900)

    setProperty("scoreTxt.alpha", 0)
    setProperty("iconP1.alpha", 0)
    setProperty("iconP2.alpha", 0)

    scaleObject("healthBar", 1, 1.5)
    setProperty("healthBar.x", 30)
    
    makeLuaSprite('flash', '', 0, 0);
    makeGraphic('flash',1280,720,'000000')
    setLuaSpriteScrollFactor('flash',0,0)
    addLuaSprite('flash', true);
    setProperty('flash.scale.y',2)
    setProperty('flash.scale.x',2)


    makeLuaSprite('leftbar', '', -900, 0);
	makeGraphic('leftbar',1280,720,'000000')
	setScrollFactor('leftbar',0,0)
	addLuaSprite('leftbar', true);
    scaleObject("leftbar", 1, 1)
    setProperty('leftbar.camera', instanceArg('camHUD'), false, true)
    setObjectOrder("leftbar", 0)

	makeLuaSprite('rightbar', '', 900, 0);
	makeGraphic('rightbar',1280,720,'000000')
	setScrollFactor('rightbar',0,0)
	addLuaSprite('rightbar', true);
    scaleObject("rightbar", 1, 1)
    setProperty('rightbar.camera', instanceArg('camHUD'), false, true)
    setObjectOrder("rightbar", 0)

    makeLuaSprite('downbar', '', -0, 600);
	makeGraphic('downbar',1280,720,'000000')
    setProperty('downbar.camera', instanceArg('camHUD'), false, true)
	setScrollFactor('downbar',0,0)
	addLuaSprite('downbar', true);
    scaleObject("downbar", 1.2, 1.2)
    setObjectOrder("downbar", 0)
    
    makeLuaSprite('upbar', '', -0, -700);
	makeGraphic('upbar',1280,720,'000000')
    setProperty('upbar.camera', instanceArg('camHUD'), false, true)
	setScrollFactor('upbar',0,0)
	addLuaSprite('upbar', true);
    scaleObject("upbar", 1.2, 1.2)
    setObjectOrder("upbar", 0)

    if downscroll then
        
        makeLuaText('piss', '', 100, 620, 50);
     
        makeLuaText('scored', '', 100, 320, 50);

    else

        makeLuaText('piss', '', 100, 620, 600);
    
        makeLuaText('scored', '', 100, 320, 600);
    end

        
    setTextAlignment('piss', 'center');
    addLuaText('piss');
    setTextSize('piss', 10);
    setTextColor("piss", "FFFFFF")
    setTextFont('piss', 'comic.ttf')
    scaleObject("piss", 3, 3)
    setProperty('piss.camera', instanceArg('camHUD'), false, true)
    setObjectOrder("piss", 2)

    setTextAlignment('scored', 'center');
    addLuaText('scored');
    setTextSize('scored', 10);
    setTextColor("scored", "FFFFFF")
    setTextFont('scored', 'comic.ttf')
    scaleObject("scored", 3, 3)
    setProperty('scored.camera', instanceArg('camHUD'), false, true)
    setObjectOrder("scored", 2)



end

function onSongStart()
    doTweenZoom('camz','camGame',0.4,7,'cubeInOut')
    doTweenAlpha('flash','flash',0,9,'linear')
end

function onUpdate(elapsed)

    setProperty("timeBarBG.alpha", 0)
    setProperty("timeTxt.alpha", 0)
    setProperty("timeBar.alpha", 0)
    setProperty('showRating', false);
    setProperty('showComboNum', false); 
	setProperty('camZoomingMult', 0)
    setTextString('piss', 'misses. '.. misses);
    setTextString('scored', 'score. '.. score);

    setPropertyFromGroup('opponentStrums', 0, 'x', -500)
    setPropertyFromGroup('opponentStrums', 1, 'x', -500)
    setPropertyFromGroup('opponentStrums', 2, 'x', -500)
    setPropertyFromGroup('opponentStrums', 3, 'x', -500)

    if downscroll then
        
    setPropertyFromGroup('playerStrums', 0, 'y', 610)
    setPropertyFromGroup('playerStrums', 1, 'y', 610)
    setPropertyFromGroup('playerStrums', 2, 'y', 610)
    setPropertyFromGroup('playerStrums', 3, 'y', 610)

    else
               
    setPropertyFromGroup('playerStrums', 0, 'y', 10)
    setPropertyFromGroup('playerStrums', 1, 'y', 10)
    setPropertyFromGroup('playerStrums', 2, 'y', 10)
    setPropertyFromGroup('playerStrums', 3, 'y', 10)

    end



    if getPropertyFromClass('flixel.FlxG', 'keys.justPressed.SPACE') then
        characterPlayAnim('boyfriend', 'hey', true)
    end

    if shutthefuckup == true then
        setPropertyFromClass('flixel.FlxG', 'sound.music.volume',0)
		setProperty('opponentVocals.volume',0)
        setProperty('playerVocals.volume',0)
    end
 
end

function onTweenCompleted(name)
    if name == 'camz' then
        setProperty("defaultCamZoom",getProperty('camGame.zoom'))  
    end

    if name == 'wee' then
        waitforending = false
        personnext = personnext + 1
    end
end

waitforending = false

personnext = 1

function onBeatHit()
    for i = 1,15 do 
        setProperty('person'.. i ..'.y', 950)
        doTweenY("backboing".. i, "person".. i, 900, 0.2, "cubeOut")
    end

    if curBeat == 156 then
     doTweenAlpha("flashjoke", "flash", 1, 2.0, "linear")
    end

    appearchance = getRandomInt(0, 5)


    if appearchance == 0 and waitforending == false then

        douwantflip = getRandomInt(0,1)

        waitforending = true

        if douwantflip == 1 then
            setProperty("person".. personnext .. ".flipX", true)
            setProperty("person".. personnext .. ".x", 1300)
            doTweenX("wee", "person".. personnext, -960, 4, "linear")
        else
            setProperty("person".. personnext .. ".flipX", false)
            setProperty("person".. personnext .. ".x", -960)
            doTweenX("wee", "person".. personnext, 1300, 4, "linear")
        end
    end

    if curBeat == 20 then 
        cancelTween("flash")
        setProperty("flash.alpha", 1)
        makeLuaText('intro1', '', 100, 500, 350);
        setTextAlignment('intro1', 'center');
        addLuaText('intro1');
        setTextSize('intro1', 10);
        setTextColor("intro1", "FFFFFF")
        setTextFont('intro1', 'comic.ttf')
        scaleObject("intro1", 3, 3)
        setProperty('intro1.camera', instanceArg('camOther'), false, true)
        setObjectOrder("intro1", 1)
        setTextString('intro1', 'a gazus holiday mod');
    end

    if curBeat == 21 then 
        setTextString('intro1', 'music by brewy');
    end

    if curBeat == 22 then
        setTextString('intro1', 'code by chai');
    end

    if curBeat == 23 then
        setTextString('intro1', ':-)');
    end

    if curBeat == 24 then
        setTextString('intro1', '')
    end

    if curBeat == 35 then
        secretchance = getRandomInt(1,1000)

        if secretchance == 1 then
        setProperty("boom.alpha", 1)
        addAnimationByPrefix('boom','boom idle','boom idle',24,true)
        runTimer("fuck", 0.2)
        playSound("die")
        end
  

    end

end

shutthefuckup = false

function onTimerCompleted(tag, loops, loopsLeft)
    if tag == 'fuck' then
        shutthefuckup = true
        
        makeLuaSprite('flash', '', 0, 0);
        makeGraphic('flash',1280,720,'000000')
        setLuaSpriteScrollFactor('flash',0,0)
        addLuaSprite('flash', true);
        setProperty('flash.scale.y',2)
        setProperty('flash.scale.x',2)
        setProperty('flash.camera', instanceArg('camOther'), false, true)

        stopSound("die")

        makeLuaSprite("dead", "ahhshit",  200, 200)
        setProperty('dead.camera', instanceArg('camOther'), false, true)
        setScrollFactor("dead", 1, 1)
        scaleObject('dead', 0.6, 0.6);
        addLuaSprite("dead", true)
        setProperty("dead.alpha", 0)
        doTweenAlpha("deads", "dead", 0.8, 1, "linear")

        runTimer("okbye", 2)
  

    end

    if tag == 'okbye' then
        restartSong(true)
    end

    
end