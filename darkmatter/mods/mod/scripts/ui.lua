function onCreatePost()
setProperty('comboStacking',false)
for i,txt in pairs({'scoreTxt','timeTxt','botplayTxt'}) do
setTextFont(txt,'dplus.ttf')
end
setTextString('botplayTxt',getTextString('botplayTxt'):lower())
--setObjectCamera('comboGroup','game')
--callMethod('comboGroup.setPosition',{77,-216})
runHaxeCode([[for (i in [game.iconP1,game.iconP2,game.healthBar])  
game.uiGroup.remove(i);]])

makeAnimatedLuaSprite('hp','healthbar/hp_bar',960, getProperty('iconP1.y')+25)
setProperty('hp.animation.frameIndex',1)
setProperty('hp.flipX',true)
setObjectCamera('hp','hud')
scaleObject('hp',1.175,1.175,true)

makeAnimatedLuaSprite('hpBG','healthbar/hp_bar',960, getProperty('iconP1.y')+25)
setProperty('hpBG.animation.frameIndex',0)
setProperty('hpBG.flipX',true)
callMethod('uiGroup.insert',{0,instanceArg('hpBG')})
callMethod('uiGroup.insert',{1,instanceArg('hp')})

setObjectCamera('hpBG','hud')
scaleObject('hpBG',1.175,1.175,true)

makeAnimatedLuaSprite('oppo_hp','healthbar/hp_corrupt',200, getProperty('iconP1.y')+25)
addAnimationByPrefix('oppo_hp','idle','hp_glitch instance 1',24,true)
callMethod('uiGroup.insert',{3,instanceArg('oppo_hp')})
setObjectCamera('oppo_hp','hud')
scaleObject('oppo_hp',1.175,1.175,true)
setObjectOrder('uiGroup',555)

for i,hu in pairs({'oppo_hp','hp','hpBG'}) do
setProperty(hu..'.alpha',healthBarAlpha)
setProperty(hu..'.visible',not hideHud)
end

end

function menu()
loadSong('mainmenu')
end


function controlledNoteHit(i,g,v,s)
pos = downscroll and 530 or 60
if not s then
comb = tostring(getProperty('combo'))
lenn1 = math.max(string.len(comb),3)
lenn2 = getProperty('comboGroup.length')
numPos = screenWidth/2-43*lenn1/2
screenCenter('comboGroup.members['..(lenn2-lenn1-1)..']','x')
setProperty('comboGroup.members['..(lenn2-lenn1-1)..'].y',pos)
for i = 1,lenn1 do
setProperty('comboGroup.members['..(lenn2-i)..'].x',numPos+43*(lenn1-i))
setProperty('comboGroup.members['..(lenn2-i)..'].y',pos+95)
end
end
end

function onUpdateScore()
brazil = not string.find(getTextString('scoreTxt'),'Score')
txt = 'Score: '..getProperty('songScore')
if not getProperty('instakillOnMiss') then
txt = txt..' | '..'Misses: '..getProperty('songMisses')
end
txt = txt..' | '..'Accuracy: '
if getProperty('ratingName') == '?' then
txt = txt..'?'
else
txt = txt..math.floor(getProperty('ratingPercent')*10000)/100
txt = txt..' - '..getProperty('ratingFC'):lower()
end
if brazil then txt = translate(txt) end
setTextString('scoreTxt',txt)
end

function translate(str)
res = str:gsub('Score','Pontos')
res = res:gsub('Misses','Erros')
res = res:gsub('Accuracy','Precisão')
return res
end