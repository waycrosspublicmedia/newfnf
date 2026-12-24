import funkin.options.OptionsMenu;
var options:Array<FunkinText> = [];
var ref:FunkinSprite;
var optionGroup:FlxTypedGroup<FunkinText>;

function create() {
    CoolUtil.playMenuSong();
    FlxG.camera.bgColor = 0xFFE3E3E3;
    importScript('data/scripts/menuBar');
    openSubState(new ModSubState('options/controls'));
    
    add(optionBox = new FunkinSprite(322, 236).makeSolid(827, 372, FlxColor.WHITE));
    add(dropBar = new FunkinSprite(116, 161).makeSolid(190, 300, FlxColor.WHITE));
    add(scrollBar = new FunkinSprite(116, 161).makeSolid(6, 58, 0xFF0574BB));
    
    add(optionGroup = new FlxTypedGroup(5));
    for(a in 0...5) {
        options.push(new FunkinText(137, 171 + (a * 60), 0, ['Controls', 'Gameplay', 'Appearance', 'Miscellaneous', 'Engine Settings'][a], 21, false));
        options[a].setFormat(Paths.font('newRoblox.ttf'), 21, FlxColor.BLACK);
        options[a].ID = a;
        optionGroup.add(options[a]).antialiasing = Options.antialiasing;
    }

    add(settingsText = new FunkinText(117, 85, 0, 'Settings')).setFormat(Paths.font('newRoblox.ttf'), 35, FlxColor.BLACK);
}

var hovering:Bool = false;
function update() {
    if (FlxG.mouse.overlaps(optionGroup) != hovering) changeMouse((hovering = FlxG.mouse.overlaps(optionGroup)) ? click : cursor);

    if (FlxG.mouse.justPressed) for (o in options) if (FlxG.mouse.overlaps(o)) {
        if (o.ID == 4) { FlxG.switchState(new OptionsMenu()); return; }
        openSubState(new ModSubState('options/' + ['controls', 'gameplay', 'appearance', 'misc'][o.ID]));
        scrollBar.y = 161 + (231 - 58) * (o.ID / 3);
    }
}

function destroy() {
    changeMouse(cursor);
    FlxG.camera.bgColor = 0;
}
