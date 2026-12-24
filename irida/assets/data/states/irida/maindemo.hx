import funkin.backend.MusicBeatState;
import hxvlc.flixel.FlxVideoSprite;
import funkin.editors.EditorPicker;
import funkin.options.OptionsMenu;


var buttons:Array<FunkinSprite> = [];
static var curMain:Int = 0;

var trans:Bool = false;

var sfx:FlxSound = FlxG.sound.load(Paths.sound("menu/confirm"));

function create() {
    FlxG.camera.alpha=1;FlxG.camera.visible=true;FlxG.camera.stopFade();
    FlxG.mouse.visible = true;
    if (FlxG.sound.music == null)
        CoolUtil.playMusic(Paths.music("menu"), true, 1, true);

    add(new FunkinSprite(0, 0, Paths.image("the d o r e the door"))).antialiasing = Options.antialiasing;

    for (num => a in ["play", "codemenu", "gallery", "options", "credits"]) {
        buttons.push(new FunkinSprite(0, 0, Paths.image("menus/maindemo/" + a)));
        buttons[num].setPosition(FlxG.width / 2 - buttons[num].width / 2, FlxG.height / 8 * (num + 2) - buttons[num].height / 2);
        add(buttons[num]).antialiasing = Options.antialiasing;
    }
}

function update() {
    for (a in 0...buttons.length)
        buttons[a].alpha = lerp(buttons[a].alpha, !trans ? (curMain == a ? 1 : 0.25) : (curMain == a ? curMain == 0 ? 0 : 1 : 0), !trans ? 0.11 : (curMain != a ? 0.11 : 0.04));

    if (!trans)
        curMain = FlxMath.wrap(curMain + ((controls.UP_P ? -1 : 0) + (controls.DOWN_P ? 1 : 0) + -FlxG.mouse.wheel), 0, buttons.length - 1);
    if (!trans && (FlxG.mouse.justMoved || FlxG.mouse.justPressed))
        for (i in 0...buttons.length) if (FlxG.mouse.overlaps(buttons[i])) curMain = i;

    if (controls.SWITCHMOD && !trans) {
        persistentUpdate = !(persistentDraw = true);
        trace("This web build contains this mod only.");
    }

    if (controls.BACK && !trans)
        FlxG.switchState(new ModState("irida/title"));

    if ((controls.ACCEPT || FlxG.mouse.justPressed) && !trans) {
        trans = true;
        sfx.play(true);
        var delay=sfx.length>0 && sfx.length<60000 ? Math.max(0.25,Math.min(1.5,sfx.length/4750)) : 0.65;
        new FlxTimer().start(delay, () -> switch (curMain) {
            case 0:
                MusicBeatState.skipTransOut = true;
                PlayState.loadSong("shucks");
                FlxG.switchState(new PlayState());
            case 1: FlxG.switchState(new ModState("irida/codes"));
            case 2: FlxG.switchState(new ModState("irida/gallery"));
            case 3: FlxG.switchState(new OptionsMenu());
            case 4: FlxG.switchState(new ModState("irida/credits"));
            default: trace("end");
        });
    }

    if (trans) {
        buttons[curMain].y = lerp(buttons[curMain].y, FlxG.height / 2 - buttons[curMain].height / 2, 0.11);
        if (curMain == 0) FlxG.sound.music.volume = FlxG.sound.music.pitch = lerp(FlxG.sound.music.volume, 0, 0.11);
    }
}
