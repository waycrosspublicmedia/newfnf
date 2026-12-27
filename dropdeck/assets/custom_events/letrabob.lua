--made by ItsAizakku

function onCreatePost()
    makeLuaText('Alternate', '', screenWidth, 0, 200);
    setTextSize('Alternate', 250);
    setObjectCamera('Alternate', 'camGame');
    setTextAlignment('Alternate', 'center');
    addLuaText('Alternate');
	setTextBorder('Alternate', 25, '000000');
	setTextColor('Alternate', 'ffff00');
end

function onEvent(name, value1, value2)
    if name == 'letrabob' then
        setTextString('Alternate', value1);

        if value2 ~= '' then
           setTextFont('Alternate', 'Spongeboy Me Bob.ttf');
        else
            setTextFont('Alternate', value2);
        end
    end
end
