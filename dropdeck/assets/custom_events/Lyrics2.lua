function onCreate()
	makeLuaText('lyricsU', '', 500, 450, 550)
	setTextFont('lyricsU', 'PhantomMuff Full Letters 1.1.5.ttf')
	setTextSize('lyricsU', '50')
	setProperty('lyricsU.alpha', 0.35)
	setTextAlignment('lyricsU', 'left')
	addLuaText('lyricsU')

	makeLuaText('lyrics', '', 500, 450, 550)
	setTextFont('lyrics', 'PhantomMuff Full Letters 1.1.5.ttf')
	setTextSize('lyrics', '50')
	setTextAlignment('lyrics', 'left')
	addLuaText('lyrics')
end

function onEvent(name, value1, value2)
	if name == 'Lyrics2' then
		if value1 == "" and value2 == "" then
			doTweenAlpha('fadetween1', 'lyrics', 0, 0.5, 'quadOut')
			doTweenAlpha('fadetween2', 'lyricsU', 0, 0.5, 'quadOut')
		elseif value1 ~= "" and value2 ~= "" then
			setTextColor('lyrics', '45c3e8')
			setTextColor('lyricsU', 'FFFFFF')
			if curStep >= 575 and curStep <= 608 or curStep >= 959 and curStep <= 993 or curStep >= 1087 and curStep <= 1121 then
				setTextColor('lyrics', '45c3e8')
				setTextColor('lyricsU', 'FFFFFF')
			end
			setProperty('lyrics.alpha', 1)
			setProperty('lyricsU.alpha', 0.35)
			setTextString('lyrics', value1)
			setTextString('lyricsU', value2)
		end
	end
end