function onCreate()
	for i = 1, 2 do
		makeLuaText('lyr'..i, '', 0, 300, 600); addLuaText('lyr'..i); setProperty('lyr'..i..'.antialiasing', true)
		setTextSize('lyr'..i, 24); setTextFont('lyr'..i, 'audex.ttf')
		setProperty('lyr'..i..'.visible', false)

		makeLuaText('lyrAnim'..i, '', 0, 300, 600); addLuaText('lyrAnim'..i); setProperty('lyrAnim'..i..'.antialiasing', true)
		setTextSize('lyrAnim'..i, 24); setTextFont('lyrAnim'..i, 'audex.ttf')
		setProperty('lyrAnim'..i..'.visible', false)

		makeLuaText('lyrLight'..i, '', 0, 300, 600); addLuaText('lyrLight'..i); setProperty('lyrLight'..i..'.antialiasing', true)
		setTextSize('lyrLight'..i, 24); setTextFont('lyrLight'..i, 'audex.ttf')
		callMethod('lyrLight'..i..'.setColorTransform', {1, 1, 1, 1, 255, 255, 255, 0})
		setProperty('lyrLight'..i..'.visible', false)


	end

	setProperty('lyr2.y', 630); setProperty('lyrAnim2.y', 630); setProperty('lyrLight2.y', 630)

	text = ''
end


function onBeatHit()
	if curBeat == 70 then
		triggerEvent('fight') -- E
	elseif curBeat == 104 then
		triggerEvent('fight') -- D
	elseif curBeat == 179 then
		triggerEvent('fight') -- E
	elseif curBeat == 266 then
		triggerEvent('fight') -- D
	elseif curBeat == 279 then
		triggerEvent('fight') -- E
	elseif curBeat == 283 then
		triggerEvent('fight') -- D
	elseif curBeat == 300 then
		triggerEvent('fight') -- E
	elseif curBeat == 308 then
		triggerEvent('fight') -- D
	elseif curBeat == 335 then
		triggerEvent('fight') -- E
	elseif curBeat == 409 then
		triggerEvent('fight') -- D
	elseif curBeat == 423 then
		triggerEvent('fight') -- E
	elseif curBeat == 432 then
		triggerEvent('fight') -- D
	elseif curBeat == 461 then
		triggerEvent('fight') -- E
	elseif curBeat == 533 then
		triggerEvent('fight') -- D
	elseif curBeat == 569 then
		triggerEvent('fight') -- E
	elseif curBeat == 578 then
		triggerEvent('fight') -- D
	elseif curBeat == 605 then
		triggerEvent('fight') -- E
	elseif curBeat == 614 then
		triggerEvent('fight') -- D
	elseif curBeat == 648 then
		triggerEvent('fight') -- E
	elseif curBeat == 658 then
		triggerEvent('fight') -- D
	end
end

function subText(tag, word, reset)
	if reset == true then
		setTextString('lyr'..tag, '')
		setTextString('lyrAnim'..tag, ''); setTextString('lyrLight'..tag, '')
		return
	end

	local text = getTextString('lyr'..tag)..getTextString('lyrAnim'..tag)

	setTextString('lyr'..tag, text)
	setTextString('lyrAnim'..tag, word); setTextString('lyrLight'..tag, word)

	-- anim

	setProperty('lyrAnim'..tag..'.scale.y', 1.75)
	doTweenY('s_lyrAnim'..tag, 'lyrAnim'..tag..'.scale', 1, .5, 'expoOut')

	setProperty('lyrLight'..tag..'.scale.y', 1.75)
	doTweenY('s_lyrLight'..tag, 'lyrLight'..tag..'.scale', 1, .5, 'expoOut')

	setProperty('lyrLight'..tag..'.alpha', 1)
	doTweenAlpha('a_lyrLight'..tag, 'lyrLight'..tag, 0, .5, 'expoOut')


	-- center

	screenCenter('lyr'..tag, 'x')

	setProperty('lyr'..tag..'.x', getProperty('lyr'..tag..'.x') - (getProperty('lyrAnim'..tag..'.width')/2))
	setProperty('lyrAnim'..tag..'.x', getProperty('lyr'..tag..'.x') + getProperty('lyr'..tag..'.width') -5)
	setProperty('lyrLight'..tag..'.x', getProperty('lyr'..tag..'.x') + getProperty('lyr'..tag..'.width') -5)
end



function onStepHit()
	-- teto
	if curStep == 44 then
		subText(1, 'A')
	elseif curStep == 48 then
		subText(1, 'cross')
	elseif curStep == 56 then
		subText(1, ' the')
	elseif curStep == 60 then
		subText(1, ' lone')
	elseif curStep == 68 then
		subText(1, 'ly')
	elseif curStep == 72 then
		subText(1, ' street')
	elseif curStep == 80 then
		subText(1, " you'll")
	elseif curStep == 84 then
		subText(1, ' find')

	-- miku

	elseif curStep == 92 then
		subText(2, 'The')
	elseif curStep == 96 then
		subText(2, ' one')
	elseif curStep == 104 then
		subText(2, ' who')
	elseif curStep == 108 then
		subText(1, '', true)
		subText(2, ' bares')
	elseif curStep == 116 then
		subText(2, ' their')
	elseif curStep == 120 then
		subText(2, ' ghas')
	elseif curStep == 128 then
		subText(2, 'tly')
	elseif curStep == 132 then
		subText(2, ' fangs')

	-- teto

	elseif curStep == 140 then
		subText(1, 'Be')
	elseif curStep == 144 then
		subText(1, 'ware')
	elseif curStep == 152 then
		subText(1, " don't")
	elseif curStep == 156 then
		subText(2, '', true)
		subText(1, ' set')
	elseif curStep == 164 then
		subText(1, ' your')
	elseif curStep == 168 then
		subText(1, ' eyes')
	elseif curStep == 176 then
		subText(1, ' on')
	elseif curStep == 180 then
		subText(1, ' her')
	
	-- miku + both

	elseif curStep == 188 then
		subText(2, 'Be')
	elseif curStep == 192 then
		subText(2, 'cause')
	elseif curStep == 200 then
		subText(2, " you'll")
	elseif curStep == 204 then
		subText(1, '', true)
		subText(2, ' un')
	elseif curStep == 212 then
		subText(1, 'unleash')
		subText(2, 'leash')
	elseif curStep == 216 then
		subText(1, ' your')
		subText(2, ' your')
	elseif curStep == 220 then
		subText(1, ' in')
		subText(2, ' in')
	elseif curStep == 224 then
		subText(1, 'mi')
		subText(2, 'mi')
	elseif curStep == 228 then
		subText(1, 'nent')
		subText(2, 'nent')
	elseif curStep == 240 then
		subText(1, ' death')
		subText(2, ' death')
	elseif curStep == 284 then
		subText(1, '', true)
		subText(2, '', true)

    -- teto
    elseif curStep == 420 then
		subText(1, 'Shi')
	elseif curStep == 421 then
		subText(1, 'mme')	
	elseif curStep == 422 then
		subText(1, 'ring')	
    elseif curStep == 424 then
		subText(1, ' eyes,')	
	elseif curStep == 427 then
		subText(1, ' glow')	
	elseif curStep == 428 then
		subText(1, 'ing')	
	elseif curStep == 430 then
		subText(1, ' as')	
    elseif curStep == 431 then
		subText(1, 'tray,')	
	elseif curStep == 435 then
		subText(1, ' lu')		
	elseif curStep == 436 then
		subText(1, 'ring')
	elseif curStep == 438 then
		subText(1, ' in')
	elseif curStep == 440 then
		subText(1, 'to')
	elseif curStep == 444 then
		subText(1, ' your')
    elseif curStep == 448 then
		subText(1, ' death')

	-- Miku
    elseif curStep == 456 then
		subText(2, 'You')
	elseif curStep == 461 then
		subText(1, '', true)
		subText(2, " can't")
    elseif curStep == 468 then
		subText(2, ' run')
	elseif curStep == 473 then
		subText(2, ' a')
	elseif curStep == 479 then
		subText(2, 'way')

	-- Teto
	elseif curStep == 484 then
		subText(1, 'Once')
	elseif curStep == 485 then
		subText(1, ' you')
	elseif curStep == 486 then
		subText(1, ' have')
	elseif curStep == 488 then
		subText(1, ' looked,')
	elseif curStep == 492 then
		subText(1, " Don't")
	elseif curStep == 493 then
		subText(1, " fight")
	elseif curStep == 494 then
		subText(1, " it")
	elseif curStep == 496 then
		subText(1, " back,")
	elseif curStep == 500 then
		subText(1, " it")
	elseif curStep == 501 then
		subText(1, " will")
		subText(2, "", true)
	elseif curStep == 503 then
		subText(1, " be")
	elseif curStep == 504 then
		subText(1, " worse,")
	elseif curStep == 508 then
		subText(1, " cuz")
		subText(2, "cuz")
	elseif curStep == 511 then
		subText(1, "", true)
		subText(2, "", true)
	elseif curStep == 512 then
		subText(1, "You've")
		subText(2, " You've")
	elseif curStep == 520 then
		subText(1, " sealed")
		subText(2, " sealed")
	elseif curStep == 528 then
		subText(1, " your")
		subText(2, " your")
	elseif curStep == 536 then
		subText(1, " end")
		subText(2, " end")
	elseif curStep == 542 then
		subText(1, "", true)
		subText(2, "", true)

	elseif curStep == 548 then
		subText(1, "Dense")
	elseif curStep == 552 then
		subText(1, " murk")
	elseif curStep == 556 then
		subText(1, " will")
	elseif curStep == 564 then
		subText(1, " spread")

	elseif curStep == 568 then
		subText(2, "As")
	elseif curStep == 572 then
		subText(2, " sha")
	elseif curStep == 575 then
		subText(2, "dows")
	elseif curStep == 579 then
		subText(2, " turn")
	elseif curStep == 584 then
	    subText(1, "", true)
		subText(2, " red")

	elseif curStep == 588 then
	    subText(1, "And")
	elseif curStep == 592 then
	    subText(1, " si")
	elseif curStep == 596 then
	    subText(1, "lence")
    elseif curStep == 600 then
	    subText(1, " lies")
	elseif curStep == 604 then
	    subText(1, " dead")

    elseif curStep == 607 then
	    subText(2, "", true)
	elseif curStep == 608 then
	    subText(2, "While")
	elseif curStep == 612 then
	    subText(2, " temp")
	elseif curStep == 615 then
	    subText(2, "ters")
	elseif curStep == 620 then
	    subText(2, " are")
	elseif curStep == 624 then
		subText(1, "", true)
	    subText(2, " fed")

    elseif curStep == 644 then
	    subText(1, "As")
	elseif curStep == 645 then
	    subText(1, " you")
	elseif curStep == 648 then
	    subText(1, " stay")
	    subText(2, " you")
    
	elseif curStep == 665 then
	    subText(1, "", true)
	    subText(2, "", true)
	elseif curStep == 666 then
	    subText(1, "Your")
	    subText(2, "Your")
	elseif curStep == 668 then
	    subText(1, " e")
	    subText(2, " e")
	elseif curStep == 672 then
	    subText(1, "ssence")
	    subText(2, "ssence")
	elseif curStep == 680 then
	    subText(1, " shall")
	    subText(2, " shall")
	elseif curStep == 682 then
	    subText(1, " be")
	    subText(2, " be")
	elseif curStep == 684 then
	    subText(1, " drained")
	    subText(2, " drained")
	elseif curStep == 695 then
	    subText(1, "", true)
	    subText(2, "", true)
	elseif curStep == 696 then
	    subText(1, "You'll")
	    subText(2, "You'll")
	elseif curStep == 702 then
	    subText(1, " des")
	    subText(2, " des")
	elseif curStep == 704 then
	    subText(1, "cend")
	    subText(2, "cend")
	elseif curStep == 706 then
	    subText(1, " to")
	    subText(2, " to")
	elseif curStep == 708 then
	    subText(1, " hell")
	    subText(2, " hell")
	elseif curStep == 728 then
	    subText(1, "", true)
	    subText(2, "", true)


	elseif curStep == 1076 then
	    subText(2, "Whis")
	elseif curStep == 1077 then
	    subText(2, "pers")
	elseif curStep == 1079 then
	    subText(2, " at")
	elseif curStep == 1080 then
	    subText(2, " night,")
	elseif curStep == 1084 then
	    subText(2, "Scrat")
	elseif curStep == 1085 then
	    subText(2, "ching")
	elseif curStep == 1087 then
	    subText(2, " the")
	elseif curStep == 1088 then
	    subText(2, " walls")
    elseif curStep == 1091 then
	    subText(2, "", true)
    elseif curStep == 1092 then
	    subText(2, "Claw")
    elseif curStep == 1093 then
	    subText(2, "ing")
    elseif curStep == 1093 then
	    subText(2, " un")
    elseif curStep == 1094 then
	    subText(2, "til")
    elseif curStep == 1100 then
	    subText(2, " you")
    elseif curStep == 1104 then
	    subText(2, " fade")





	end

	
end

