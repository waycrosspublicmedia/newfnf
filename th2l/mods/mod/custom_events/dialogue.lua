function onCreate()
	dialogTable = getSortedCSV('dialogs/tutorial.csv', getDataFromSave('TH2L', 'language'))
	dialogFont = 'onest.ttf'

    if getDataFromSave('TH2L', 'language') == 'JP' then
        dialogFont = 'changa-jp.ttf'
    end

	makeLuaText('dialogue_texts', '...', 800, 0, 600)
	setTextSize('dialogue_texts', 25)
    setObjectCamera('dialogue_texts', 'other')
    addLuaText('dialogue_texts', true)
    setTextBorder('dialogue_texts', 3, '000000')
    setTextFont('dialogue_texts', dialogFont)
    
end

function onEvent(n, v1, v2)

	if v1 == '' then return end

	cancelTimer('dialogue_fade')
	cancelTween('dialogue_fade')
	setProperty('dialogue_texts.y', getProperty('dialogue_texts.y') - 10)
	doTweenY('dialogue_textsY', 'dialogue_texts', getProperty('dialogue_texts.y') + 10, 1, 'circOut')

	setTextString('dialogue_texts', dialogTable[v1])

	if v1 == 'tutorial-4' then setTextString('dialogue_texts', dialogTable[v1] ..' '..getDataFromSave('TH2L', 'switchKey')) end
	if v1 == 'tutorial-4' then setTextString('dialogue_texts', dialogTable[v1] ..' '..getDataFromSave('TH2L', 'switchKey')) end

	screenCenter('dialogue_texts', 'x')

	setProperty('dialogue_texts.alpha', 1)
	runTimer('dialogue_fade', 4)

	
end

function onTimerCompleted(tag)
	if tag == 'dialogue_fade' then
		doTweenAlpha('dialogue_fade', 'dialogue_texts', 0, 1)
	end
end


function getValues(array)
	local i = 0
	return function() i = i + 1; return array[i] end
end

function getSortedCSV(path, lang) 
    local rawTextFile = stringSplit(getTextFromFile(path), '\n')
    local t = {}

    local headers = ''
    local refs = ''
    local dialogText = ''

    headers = stringSplit(rawTextFile[1], ';')
    for i = 1, #headers do
        headers[i] = stringTrim(headers[i])
    end

    table.remove(rawTextFile, 1)

    for line in getValues(rawTextFile) do
        local curText = stringSplit(line, ";")
        
        refs = stringTrim(curText[1])

        for i = 1, #headers do
            if headers[i] == lang then
                dialogText = stringTrim(curText[i])
                t[refs] = dialogText
            end
        end
    end

    return t
end