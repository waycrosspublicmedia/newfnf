list = {
	'atrox-glacial',
	'blaze-atrox',
	'glacial-haematic',
	'haematic-blaze',
	'haematic-atrox',
	'blaze-glacial',
}

function onCreate()
	makeAnimatedLuaSprite('elemental_critic', 'game_interface/critic'); addLuaSprite('elemental_critic')
	setObjectCamera('elemental_critic', 'hud'); screenCenter('elemental_critic'); setProperty('elemental_critic.visible', false)
	setProperty('elemental_critic.antialiasing', false)

	addAnimationByPrefix('elemental_critic', 'i', 'idle', 12, false)
	addAnimationByPrefix('elemental_critic', 'a', 'anim', 17, false); playAnim('elemental_critic', 'a')
end

function onCriticProb(tag)
	gtag = tag

	if not elementaryCheck( getVar(tag..'Type') .. '-' .. getVar('enemyType') ) then return end

	if not getRandomBool(getVar('criticProb')) then return end

	setProperty('particlesE.color', 0xFF5555)
	callOnLuas('coloredVignetteFX', {0xFF0000, 0.4})
	playSound('critic'..getRandomInt(1,2), getDataFromSave('TH2L', 'sound'), 'critic')
	setSoundPitch('critic', getRandomFloat(0.9,1.1))

	setVar(tag..'Critic', getVar('criticVal')); runTimer('defaultCritic', .1)
end

function onTimerCompleted(tag)
	if tag == 'defaultCritic' then
		setVar('fighterCritic', 1); setVar('fighter2Critic', 1)
		setProperty('particlesE.color', 0xFFFFFF)
	end
end

function elementaryCheck(types)
	local check = false
	for i = 1, #list do
		if types == list[i] then
			check = true
		end
	end

	return check
end
