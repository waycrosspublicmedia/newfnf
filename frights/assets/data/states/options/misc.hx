function postCreate() {
    add(miscText = new FunkinText(322, 171, 0, 'Miscellaneous')).setFormat(Paths.font('newRoblox.ttf'), 35, FlxColor.BLACK);

    add(titleText = new FunkinText(342, 256, 0, 'Clear Save Data').setFormat(Paths.font('newRoblox.ttf'), 20, FlxColor.BLACK));
    add(descText = new FunkinText(135, 256, 999, 'Select this option to reset save data. This will remove all of your highscores.').setFormat(Paths.font('newRoblox.ttf'), 13, FlxColor.BLACK, 'right'));
}

var hovering:Bool = false;
function update() {
    if (FlxG.mouse.overlaps(titleText) != hovering) changeMouse((hovering = FlxG.mouse.overlaps(titleText)) ? click : cursor);
    if (FlxG.mouse.justPressed) if (FlxG.mouse.overlaps(titleText)) FlxG.save.erase();
}