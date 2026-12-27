local f = 1
local Poyo = math.random(4, 7)
local scale = 0.78

function onStepHit()
    Particle()
end
  
function Particle()
    songPos = getSongPosition()
    currentBeat = (songPos/1)
      f = f + 1
      sus = math.random(2, 2000)
      sus2 = math.random(2, 2000)
      sus3 = math.random(2, 2000)
      sus4 = math.random(1000, 2500)
      sus6 = math.random(0, 4000)
      sus7 = math.random(0, 4000)
      makeLuaSprite('partdad' .. f, 'particles', math.random(0, 2500), 1600)
      makeLuaSprite('partbf' .. f, 'particles', math.random(1000, 3000), 1600)
      doTweenY(sus, 'partdad' .. f, -900, Poyo)
      doTweenX(sus2, 'partdad' .. f, -900, Poyo)
      doTweenY(sus3, 'partbf' .. f, -900, Poyo)
      doTweenX(sus4, 'partbf' .. f, 2500, Poyo)
      scaleObject('partdad' .. f, scale, scale);
      scaleObject('partbf' .. f, scale, scale);
      setScrollFactor('partdad',0.12,0.12)
      setScrollFactor('partbf',0.12,0.12)
      addLuaSprite('partdad' .. f, true)
      addLuaSprite('partbf' .. f, true)
      
      setBlendMode('partdad','ADD')
      setBlendMode('partbf','ADD')
      
      if f >= 50 then
      f = 1
      end
end
    
function onUpdate()
        doTweenAlpha(sus7, 'partdad' .. f, math.random(0, 1), 0.3)
        doTweenAlpha(sus6, 'partbf' .. f, math.random(0, 1), 0.3)
end