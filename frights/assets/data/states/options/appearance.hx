var categories:Array<Dynamic> = [
    {name: "Framerate", shyt: "framerate", desc: "Pretty self explanatory, isn't it?", type: "num", min: 30, max: 240},
    {name: "Antialiasing", shyt: "antialiasing", desc: "If unchecked, will disable antialiasing on every sprite, boosting performance but appearing more pixelated.", type: "check"},
    {name: "Gameplay Shaders", shyt: "gameplayShaders", desc: "If unchecked, gameplay shaders wont be loaded; this may be helpful on weak devices.", type: "check"},
    {name: "Flashing Lights", shyt: "flashingMenu", desc: "If unchecked, disables flashing lights and reduces intensity of other visual effects.", type: "check"},
    {name: "Low Memory Mode", shyt: "lowMemoryMode", desc: "If checked, will disable certain background elements in stages to reduce memory usage.", type: "check"},
    {name: "VRAM-Only Sprites", shyt: "gpuOnlyBitmaps", desc: "If checked, will only store the bitmaps in the GPU, freeing a LOT of memory.", type: "check"},
    {name: "Auto Pause", shyt: "autoPause", desc: "If checked, switching windows will pause the game.", type: "check"}
];

var checkboxes:Array<{sprite:FunkinSprite, cat:Dynamic}> = [];
var numbers:Array<{text:FunkinText, cat:Dynamic}> = [];

function postCreate() {
    add(appText = new FunkinText(322, 171, 0, 'Appearance')).setFormat(Paths.font('newRoblox.ttf'), 35, FlxColor.BLACK);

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
        Reflect.setField(Options, n.cat.shyt, FlxMath.bound(Reflect.field(Options, n.cat.shyt) + FlxG.mouse.wheel * (FlxG.keys.pressed.SHIFT ? 10 : 1), n.cat.min, n.cat.max));
        n.text.text = Std.string(Reflect.field(Options, n.cat.shyt));
        changeFPS(Reflect.field(Options, n.cat.shyt));
    }
}

function changeFPS(change:Float)
    FlxG.updateFramerate < Std.int(change) ? FlxG.drawFramerate = FlxG.updateFramerate = Std.int(change) : FlxG.updateFramerate = FlxG.drawFramerate = Std.int(change);