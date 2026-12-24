// Funk a Brainrot web freeplay: one card per playable song, backed by that song's own stage art.
// The cancelled build lists "mechanism" (missing) and "infinite-genius" (no audio); only playable songs are shown.
import funkin.backend.MusicBeatState;
import funkin.game.HealthIcon;
import flixel.text.FlxText.FlxTextBorderStyle;

var songs = [
    {id: "sahur", icon: "tung", color: 0xFFC8576D, bpm: 132},
    {id: "4score", icon: "lincon icon", color: 0xFF8A7CFF, bpm: 178},
    {id: "67", icon: "mason", color: 0xFF6ED36E, bpm: 88}
];
static var curSong:Int = 0;
var cards:Array<FunkinSprite> = [];
var titles:Array<FunkinSprite> = [];
var icons:Array<HealthIcon> = [];
var dots:Array<FlxSprite> = [];
var bar:FlxSprite;
var info:FlxText;
var hint:FlxText;
var leftArrow:FlxText;
var rightArrow:FlxText;
var leaving:Bool = false;
var time:Float = 0;
var slide:Float = 0;

function create() {
    FlxG.camera.alpha = 1; FlxG.camera.visible = true; FlxG.camera.stopFade();
    FlxG.mouse.visible = true;
    CoolUtil.playMenuSong();

    for (i in 0...songs.length) {
        var c = new FunkinSprite(0, 0, Paths.image("menus/brainrot/card-" + songs[i].id));
        c.antialiasing = Options.antialiasing;
        c.alpha = 0;
        cards.push(c);
        add(c);
    }
    bar = new FlxSprite(0, FlxG.height / 2 - 120).makeGraphic(FlxG.width, 240, 0xFFFFFFFF);
    bar.alpha = 0.78;
    add(bar);

    for (i in 0...songs.length) {
        var t = new FunkinSprite(0, 0, Paths.image("menus/brainrot/song-" + songs[i].id));
        t.antialiasing = Options.antialiasing;
        titles.push(t);
        add(t);
        var ic = new HealthIcon(songs[i].icon, false);
        ic.antialiasing = Options.antialiasing;
        icons.push(ic);
        add(ic);
    }

    leftArrow = arrow("<", 40);
    rightArrow = arrow(">", FlxG.width - 110);

    info = new FlxText(0, FlxG.height / 2 + 132, FlxG.width, "", 28);
    info.setFormat(Paths.font("vcr.ttf"), 28, 0xFFFFFFFF, "center", FlxTextBorderStyle.OUTLINE, 0xFF000000);
    info.borderSize = 3;
    add(info);

    for (i in 0...songs.length) {
        var d = new FlxSprite(FlxG.width / 2 - songs.length * 18 + i * 36 + 8, FlxG.height - 70).makeGraphic(20, 20, 0xFFFFFFFF);
        dots.push(d);
        add(d);
    }

    var header = new FlxText(0, 26, FlxG.width, "FREEPLAY", 44);
    header.setFormat(Paths.font("vcr.ttf"), 44, 0xFFFFFFFF, "center", FlxTextBorderStyle.OUTLINE, 0xFF000000);
    header.borderSize = 4;
    add(header);
    hint = new FlxText(0, FlxG.height - 40, FlxG.width, "LEFT/RIGHT choose   ENTER play   ESC back", 18);
    hint.setFormat(Paths.font("vcr.ttf"), 18, 0xFFDDDDDD, "center", FlxTextBorderStyle.OUTLINE, 0xFF000000);
    add(hint);

    change(0);
    cards[curSong].alpha = 1;
}

function arrow(text:String, x:Float):FlxText {
    var a = new FlxText(x, FlxG.height / 2 - 48, 70, text, 80);
    a.setFormat(Paths.font("vcr.ttf"), 80, 0xFFFFFFFF, "center", FlxTextBorderStyle.OUTLINE, 0xFF000000);
    a.borderSize = 5;
    add(a);
    return a;
}

function change(by:Int) {
    curSong = FlxMath.wrap(curSong + by, 0, songs.length - 1);
    slide = by * 140;
    if (by != 0) CoolUtil.playMenuSFX(0, 0.7);
    var s = songs[curSong];
    info.text = "BPM " + s.bpm + "   -   NORMAL";
}

var reported:Bool = false;
function layoutCard(i:Int, r:Float, col:Int) {
    var on = i == curSong;
    cards[i].alpha = FlxMath.lerp(cards[i].alpha, on ? 1 : 0, r);
    var t = titles[i];
    var ic = icons[i];
    t.visible = on;
    ic.visible = on;
    var k = 1 + 0.03 * Math.sin(time * 4);
    t.scale.set(k, k);
    t.updateHitbox();
    var total = t.width + 30 + ic.width;
    t.x = FlxG.width / 2 - total / 2 + slide;
    t.y = FlxG.height / 2 - t.height / 2;
    ic.x = t.x + t.width + 30;
    ic.y = FlxG.height / 2 - ic.height / 2 + Math.sin(time * 3) * 6;
    dots[i].alpha = on ? 1 : 0.35;
    dots[i].color = on ? col : 0xFFFFFFFF;
}

function update(elapsed:Float) {
    time += elapsed;
    if (!leaving) handleInput();
    var r = Math.min(1, elapsed * 10);
    slide = FlxMath.lerp(slide, 0, r);
    var col = songs[curSong].color;
    bar.color = col;
    for (i in 0...songs.length) {
        try layoutCard(i, r, col) catch (e:Dynamic) {
            if (!reported) { reported = true; trace("brainrot freeplay layout " + songs[i].id + ": " + e); }
        }
    }
    leftArrow.x = 40 - Math.abs(Math.sin(time * 3)) * 8;
    rightArrow.x = FlxG.width - 110 + Math.abs(Math.sin(time * 3)) * 8;
    if (leaving) titles[curSong].visible = Math.floor(time * 14) % 2 == 0;
}

function handleInput() {
    var move = (controls.LEFT_P || controls.UP_P ? -1 : 0) + (controls.RIGHT_P || controls.DOWN_P ? 1 : 0) - FlxG.mouse.wheel;
    var tapped = false;
    if (FlxG.mouse.justPressed) {
        if (FlxG.mouse.x < FlxG.width * 0.22) move = -1;
        else if (FlxG.mouse.x > FlxG.width * 0.78) move = 1;
        else if (FlxG.mouse.y > bar.y && FlxG.mouse.y < bar.y + bar.height) tapped = true;
    }
    if (move != 0) change(move > 0 ? 1 : -1);

    if (controls.BACK) {
        CoolUtil.playMenuSFX(2);
        FlxG.switchState(new ModState("brainrot/mainmenu"));
        return;
    }
    if (controls.ACCEPT || tapped) {
        leaving = true;
        CoolUtil.playMenuSFX(1);
        FlxG.camera.flash(songs[curSong].color, 0.5);
        new FlxTimer().start(0.7, (_) -> {
            MusicBeatState.skipTransOut = true;
            PlayState.loadSong(songs[curSong].id, "normal");
            FlxG.switchState(new PlayState());
        });
    }
}
