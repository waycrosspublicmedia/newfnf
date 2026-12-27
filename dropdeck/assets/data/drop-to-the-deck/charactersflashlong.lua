--{{Created by Latter}}

--An incredible job did this capo :)

function onCreatePost()
------DAD
makeAnimatedLuaSprite('cooldad', getProperty('dad.imageFile'), getProperty('dad.x') - 400, getProperty('dad.y') + 300)
setProperty('cooldad.scale.x', getProperty('dad.scale.x') + 1)
setProperty('cooldad.scale.y', getProperty('dad.scale.y') + 1)
setObjectCamera('cooldad', 'other')
setProperty('cooldad.alpha', 0)
addLuaSprite('cooldad', true)

------BF
makeAnimatedLuaSprite('coolbf', getProperty('boyfriend.imageFile'), 1300,0)

setProperty('coolbf.scale.x', getProperty('boyfriend.scale.x') + 1)
setProperty('coolbf.scale.y', getProperty('boyfriend.scale.y') + 1)
setObjectCamera('coolbf', 'other')
setProperty('coolbf.alpha', 0)
addLuaSprite('coolbf', true)
end

function onUpdate()
setProperty('cooldad.offset.x', getProperty('dad.offset.x'))
setProperty('cooldad.offset.y', getProperty('dad.offset.y') - 250)
setProperty('cooldad.animation.frameName', getProperty('dad.animation.frameName'))
setProperty('coolbf.offset.x', getProperty('boyfriend.offset.x'))
setProperty('coolbf.offset.y', getProperty('boyfriend.offset.y'))
setProperty('coolbf.animation.frameName', getProperty('boyfriend.animation.frameName'))
end

function onStepHit()
if curStep == 586000 then
setProperty('cooldad.x', -300)
setProperty('cooldad.y', 0)
doTweenAlpha('qihd', 'cooldad', 15,0.15,'expoOut')
doTweenX('oah2b', 'cooldad', 700,2,'expoOut') ------------- SCROLL SHIT 
doTweenAlpha('oahiajf', 'cooldad', 0,4.7,'expoOut') ------------TIME SHIT FADE
end
if curStep == 2943 then
setProperty('coolbf.x', 1000)
setProperty('coolbf.y', 300)
doTweenAlpha('osjd', 'coolbf', 8,0.12,'expoOut')
doTweenX('kwhdyx', 'coolbf', 0,14,'expoOut')  ------------- SCROLL SHIT 
doTweenAlpha('hags', 'coolbf', 0,15,'expoOut')  ------------TIME SHIT FADE
end
if curStep == 2943 then
    setProperty('cooldad.x', -300)
    setProperty('cooldad.y', 0)
    doTweenAlpha('qihd', 'cooldad', 15,0.15,'expoOut')
    doTweenX('oah2b', 'cooldad', 700,14,'expoOut') ------------- SCROLL SHIT 
    doTweenAlpha('oahiajf', 'cooldad', 0,15,'expoOut') ------------TIME SHIT FADE
    end
end


function onTweenCompleted(t)
if t == 'hdDAD' then
doTweenAlpha('oahiajf', 'cooldad', 0,4.5,'expoOut')
end
if t == 'hdBF' then
doTweenAlpha('oahiajf', 'coolbf', 0,4.5,'expoOut')
end
end