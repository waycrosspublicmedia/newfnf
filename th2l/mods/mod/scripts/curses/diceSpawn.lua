function onCreate()
    setProperty('ultraDiceR3.visible', true)
    setProperty('ultraDiceR2.visible', true)
    setProperty('ultraDiceR1.visible', true)

    setProperty('ultraDice.visible', true)
    setProperty('ultraDice_m.visible', true)

    makeLuaSprite('ultraDicePos', nil, 100, 300)
    doTweenX('ultraDicePosX1', 'ultraDicePos', 0, 0.1, 'sineInOut')
    doTweenX('ultraDicePosY1', 'ultraDicePos', 0, 0.1, 'sineInOut')

    runTimer('ultraDicePos', .1)
    callOnLuas('tween', {'a', 'ultraDiceR1', 0, .1})
    callOnLuas('tween', {'a', 'ultraDiceR2', 0, .2})
    callOnLuas('tween', {'a', 'ultraDiceR3', 0, .3})


    callOnLuas('rec', {'ultraRed', -50, -50, 1400, 900}); setProperty('ultraRed.color', 0x00FFDD)
    setScrollFactor('ultraRed', 0, 0); setProperty('ultraRed.alpha', .2); setBlendMode('ultraRed', 'subtract')

    callOnLuas('rec', {'ultraBeam', 900-7, -200, 414, 1400}); setProperty('ultraBeam.color', 0xFF0000)
    callOnLuas('rec', {'ultraBlack', 900, -200, 400, 1400}); setProperty('ultraBlack.color', 0x000000)
    scaleObject('ultraBeam', 0, 1, false); scaleObject('ultraBlack', 0, 1, false)



    makeLuaText('ultraTimer', '05', 1280, 0, -80); addLuaText('ultraTimer'); setTextBorder('ultraTimer', 0)
    setObjectCamera('ultraTimer', 'game'); setScrollFactor('ultraTimer', 0, 0); setTextFont('ultraTimer', 'built.otf')
    setTextSize('ultraTimer', 420); scaleObject('ultraTimer', 1, 1.8)
    setProperty('ultraTimer.alpha', 0); setBlendMode('ultraTimer', 'add')


    runTimer('dicePrepare', getRandomInt(7,15))
end


function onTweenCompleted(t)
    if t == 'ultraDicePosX1' then
        doTweenX('ultraDicePosX', 'ultraDicePos', 1000, 5, 'sineInOut')
    elseif t == 'ultraDicePosX' then
        doTweenX('ultraDicePosX1', 'ultraDicePos', 200, 5, 'sineInOut')
    end

    if t == 'ultraDicePosY1' then
        doTweenY('ultraDicePosY', 'ultraDicePos', 200, 5.55, 'sineInOut')
    elseif t == 'ultraDicePosY' then
        doTweenY('ultraDicePosY1', 'ultraDicePos', 400, 5.55, 'sineInOut')
    end


    -------


    if t == 'aultraDiceR1' then
        setProperty('ultraDiceR3.x', getProperty('ultraDiceR2.x'))
        setProperty('ultraDiceR3.y', getProperty('ultraDiceR2.y'))
        setProperty('ultraDiceR3.alpha', .2)
        callOnLuas('tween', {'a', 'ultraDiceR3', 0, .3})

        setProperty('ultraDiceR2.x', getProperty('ultraDiceR1.x'))
        setProperty('ultraDiceR2.y', getProperty('ultraDiceR1.y'))
        setProperty('ultraDiceR2.alpha', .6)
        callOnLuas('tween', {'a', 'ultraDiceR2', 0, .3})


        setProperty('ultraDiceR1.x', getProperty('ultraDicePos.x'))
        setProperty('ultraDiceR1.y', getProperty('ultraDicePos.y'))
        setProperty('ultraDiceR1.alpha', 1)
        callOnLuas('tween', {'a', 'ultraDiceR1', 0, .3})
    end


end

function onUpdate(e)
    setProperty('ultraDice.x', getProperty('ultraDicePos.x') + (e*getRandomInt(-50,50)))
    setProperty('ultraDice.y', getProperty('ultraDicePos.y') + (e*getRandomInt(-50,50)))
    setProperty('ultraDice.angle', e*getRandomInt(-30,30))

    setProperty('ultraDice_m.x', getProperty('ultraDice.x'))
    setProperty('ultraDice_m.y', getProperty('ultraDice.y'))
    setProperty('ultraDice_m.angle', getProperty('ultraDice.angle'))

    setProperty('ultraDice_s.x', getProperty('ultraDice.x'))
    setProperty('ultraDice_s.y', getProperty('ultraDice.y'))
    setProperty('ultraDice_s.angle', getProperty('ultraDice.angle'))
end






function onTimerCompleted(t)
    if t == 'dicePrepare' then
        setProperty('ultraDice_m.visible', false)
        setProperty('ultraDice_s.visible', true)
        timer = getRandomInt(4,8)+1
    end
end

function onBeatHit()
    if not getProperty('ultraDice_s.visible') then return end
    if getVar('stopGame') then
        timer = 8
        return
    end

    if curBeat % 2 == 0 then
        if timer > 0 then
            timer = timer - 1

            setTextString('ultraTimer', '0'..timer)
            setProperty('ultraTimer.alpha', 1)
            doTweenAlpha('ultraTimerA', 'ultraTimer', .2, 1, 'expoOut')

            playSound('ultraBell', getDataFromSave('TH2L', 'sound'), 'ultraBell')
            setSoundPitch('ultraBell', .8 + ((8-timer)*.06))

            scaleObject('ultraDice', 1.1, 1.1, false)
            callOnLuas('tween', {'s', 'ultraDice', 1, 1, 'expoOut'})
        else

            setProperty('ultraDice_m.visible', true)
            setProperty('ultraDice_s.visible', false)


            if getVar('switchBlocking') then
                callOnLuas('switchBlock')
                setVar('shards', getVar('shards')+2)
            else
                local a = getVar('characterActive')
                setVar(a..'HP', getVar(a..'HP')-(getVar(a..'MaxHP')/2))
                playAnim(a, 'hurt', true)
            end

            callOnLuas('camShake', {170})
            setProperty('ultraRed.alpha', .5)
            doTweenAlpha('ultraRed', 'ultraRed', .2, .5, 'bounceIn')

            playSound('beam-old', getDataFromSave('TH2L', 'sound'), 'ultraBeam')

            setProperty('ultraBeam.angle', getRandomInt(-10,10))
            setProperty('ultraBlack.angle', getProperty('ultraBeam.angle'))

            scaleObject('ultraBeam', 1, 1, false); scaleObject('ultraBlack', 1, 1, false)
            doTweenX('ultraBeam', 'ultraBeam.scale', 0, .5, 'bounceIn')
            doTweenX('ultraBlack', 'ultraBlack.scale', 0, .5, 'bounceIn')

            runTimer('dicePrepare', getRandomInt(5,15))

            setProperty('camGame.zoom', 1.4)
            callOnLuas('thZoom', {1.1, 2, 'expoOut'})


            setProperty('ultraDice.colorTransform.redOffset', 255)
            startTween('ultraDice_red', 'ultraDice.colorTransform', {redOffset = 0}, 2, {ease = 'expoOut'})

            doTweenAlpha('ultraTimerA', 'ultraTimer', 0, 1, 'expoOut')
        end
    end
end

