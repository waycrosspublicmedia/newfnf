function onCreate()
makeLuaSprite('sky','danville/sky');screenCenter('sky')
setScrollFactor('sky',0,0.1)
addLuaSprite('sky')

makeLuaSprite('clouds','danville/clouds',-846,-484)
setScrollFactor('clouds',0.1,0.3)
addLuaSprite('clouds')

makeLuaSprite('buildings','danville/background_buildings',387.5,32)
scaleObject('buildings',2,2,false)
setScrollFactor('buildings',0.25,0.9)
addLuaSprite('buildings')

makeAnimatedLuaSprite('glitchLoop','danville/glitchLoop',420,148.5)
addAnimationByPrefix('glitchLoop','idle','glitchLoop instance 1')
setScrollFactor('glitchLoop',0,0)
scaleObject('glitchLoop',5.5,5,false)
addLuaSprite('glitchLoop')
setProperty('glitchLoop.alpha',0.001)

makeAnimatedLuaSprite('buildings2','danville/fg_buildings',-1500,-280)
addAnimationByPrefix('buildings2','idle','fg_buildings instance 1')
setScrollFactor('buildings2',0.5,0.95)
addLuaSprite('buildings2')

makeAnimatedLuaSprite('ground','danville/by_ground',-290,-640)
addAnimationByPrefix('ground','idle','by_ground instance 1')
scaleObject('ground',2,2,false)
addLuaSprite('ground')

if songName:lower() == 'mid-summer' then
setProperty('glitchLoop.colorTransform.color',-1)
end    
end

function opponentNoteHit(id,type,data,hold)
if getProperty('guitarHeroSustains') and hold then return; end
setHealth(getHealth()*0.99)
end