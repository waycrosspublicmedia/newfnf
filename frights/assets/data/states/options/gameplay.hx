var categories:Array<Dynamic> = [
    {name: "Downscroll", shyt: "downscroll", desc: "If checked, notes will go from up to down instead of down to up, as if they're falling.", type: "check"},
    {name: "Ghost Tapping", shyt: "ghostTapping", desc: "If unchecked, trying to hit any strum that have no note that can be hit will cause a miss.", type: "check"},
    {name: "Song Offset", shyt: "songOffset", desc: "Changes the offset that songs should start with.", type: "num", min: -999, max: 999},
    {name: "Naughtyness", shyt: "naughtyness", desc: "If checked, raunchy content (such as swearing, etc.) will be displayed.", type: "check"},
    {name: "Camera Zoom on Beat", shyt: "camZoomOnBeat", desc: "If unchecked, will stop the camera from zooming in every 4 beats", type: "check"}
];

var checkboxes:Array<{sprite:FunkinSprite, cat:Dynamic}> = [];
var numbers:Array<{text:FunkinText, cat:Dynamic}> = [];

function postCreate() {
    add(gameText = new FunkinText(322, 171, 0, 'Gameplay')).setFormat(Paths.font('newRoblox.ttf'), 35, FlxColor.BLACK);

    add(checkGroup = new FlxTypedGroup());
    for (i in 0...categories.length) {
        if (categories[i].type == 'check') {
            checkGroup.add(check = new FunkinSprite(342, 256 + (i * 50))).loadGraphic(Paths.image('menus/options/button' + (Reflect.field(Options, categories[i].shyt) ? 'yes' : 'no')));
            checkboxes.push({sprite: check, cat: categories[i]});
        }
        else if (categories[i].type == 'num') {
            add(num = new FunkinText(349, 256 + (i * 50), 0, Std.string(Reflect.field(Options, categories[i].shyt)))).setFormat(Paths.font('newRoblox.ttf'), 20, FlxColor.BLACK);
            numbers.push({text: num, cat: categories[i]});
        }

        add(new FunkinText(400, 256 + (i * 50), 0, categories[i].name).setFormat(Paths.font('newRoblox.ttf'), 20, FlxColor.BLACK));
        add(new FunkinText(135, 256 + (i * 50), 999, categories[i].desc).setFormat(Paths.font('newRoblox.ttf'), 13, FlxColor.BLACK, 'right'));
    }
}

var hovering:Bool = false;
function update() { 
    if (FlxG.mouse.overlaps(checkGroup) != hovering) changeMouse((hovering = FlxG.mouse.overlaps(checkGroup)) ? click : cursor);

    if (FlxG.mouse.justPressed) for (check in checkboxes) if (FlxG.mouse.overlaps(check?.sprite)) {
        Reflect.setField(Options, check.cat.shyt, !Reflect.field(Options, check.cat.shyt));
        check.sprite.loadGraphic(Paths.image('menus/options/button' + (Reflect.field(Options, check.cat.shyt) ? 'yes' : 'no')));
    }
    
    if (FlxG.mouse.wheel != 0) for (n in numbers) if (FlxG.mouse.overlaps(n.text)) {
        var mousTuah:Float = FlxMath.bound(Reflect.field(Options, n.cat.shyt) + FlxG.mouse.wheel * (FlxG.keys.pressed.SHIFT ? 10 : 1), n.cat.min, n.cat.max);

        Reflect.setField(Options, n.cat.shyt, mousTuah);
        n.text.text = Std.string(mousTuah);
    }
}