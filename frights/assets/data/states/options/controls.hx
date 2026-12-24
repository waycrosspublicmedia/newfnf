var categories:Array<Dynamic> = [
    {name: 'NOTES', header: true},
    {name: 'Left', shyt: 'NOTE_LEFT'},
    {name: 'Down', shyt: 'NOTE_DOWN'},
    {name: 'Up', shyt: 'NOTE_UP'},
    {name: 'Right', shyt: 'NOTE_RIGHT'},
    
    {name: 'UI', header: true},
    {name: 'Accept', shyt: 'ACCEPT'},
    {name: 'Back', shyt: 'BACK'},
    {name: 'Switch Mod', shyt: 'SWITCHMOD'}
];

var col = 0, row = 0;
var rebind = null;
var bindGroup:FlxTypedGroup<FunkinText>;
var keys = [];

function postCreate() {
    add(new FunkinText(322, 171, 0, 'Controls').setFormat(Paths.font('newRoblox.ttf'), 35, FlxColor.BLACK));
    add(bindGroup = new FlxTypedGroup());

    for (c in categories) if (c.header) {
        add(new FunkinText(342 + col * 200, 246, 0, c.name).setFormat(Paths.font('newRoblox.ttf'), 28, FlxColor.BLACK));
        col++; 
        row = 0;
    } else {
        bindGroup.add(txt = new FunkinText(342 + (col - 1) * 200, 256 + (++row) * 40, 0, c.name + ': ' + CoolUtil.keyToString(Reflect.field(Options, 'P1_' + c.shyt)[0]))).setFormat(Paths.font('newRoblox.ttf'), 20, FlxColor.BLACK);
        keys.push(c.shyt);
    }
}

var hovering:Bool = false;
function postUpdate(elapsed:Float) {
    if (FlxG.mouse.overlaps(bindGroup) != hovering) changeMouse((hovering = FlxG.mouse.overlaps(bindGroup)) ? click : cursor);
    if (FlxG.mouse.justPressed && rebind == null) for (i in 0...bindGroup.length) if (FlxG.mouse.overlaps(bindGroup.members[i])) rebind = bindGroup.members[i];

    if (FlxG.keys.justPressed.ANY && rebind != null) {
        Reflect.setField(Options, 'P1_' + keys[bindGroup.members.indexOf(rebind)], [FlxG.keys.firstJustPressed()]);

        rebind.text = rebind.text.split(':')[0] + ': ' + CoolUtil.keyToString(FlxG.keys.firstJustPressed());
        rebind.visible = true;
        Options.applyKeybinds(); 
        Options.save();
        rebind = null;
    }
}

function stepHit() if (rebind != null) rebind?.visible = !rebind?.visible;