// Funk a Brainrot web main menu. There are no weeks, so: Freeplay, Options, Credits.
import funkin.options.OptionsMenu;
import funkin.menus.credits.CreditsMain;

var names = ["freeplay", "options", "credits"];
var mascots = ["chimpanzini", "shrimp", "slimo"];
var items:Array<FunkinSprite> = [];
var buddies:Array<FunkinSprite> = [];
static var curMenu:Int = 0;
var leaving:Bool = false;
var sky:FunkinSprite;
var time:Float = 0;

function create() {
    FlxG.camera.alpha = 1; FlxG.camera.visible = true; FlxG.camera.stopFade();
    FlxG.mouse.visible = true;
    CoolUtil.playMenuSong();

    sky = new FunkinSprite(0, 0, Paths.image("menus/brainrot/menu-bg"));
    sky.antialiasing = Options.antialiasing;
    sky.scale.set(1.6, 1.6);
    sky.updateHitbox();
    sky.screenCenter();
    add(sky);

    var side = new FlxSprite(0, 0).makeGraphic(560, FlxG.height, 0x99000000);
    add(side);

    var logo = new FunkinSprite(36, 26, Paths.image("menus/brainrot/logo"));
    logo.antialiasing = Options.antialiasing;
    logo.scale.set(0.44, 0.44);
    logo.updateHitbox();
    add(logo);

    for (i in 0...names.length) {
        var it = new FunkinSprite(70, 250 + i * 140, Paths.image("menus/brainrot/item-" + names[i]));
        it.antialiasing = Options.antialiasing;
        it.scale.set(0.8, 0.8);
        it.updateHitbox();
        items.push(it);
        add(it);

        var b = new FunkinSprite();
        b.frames = Paths.getSparrowAtlas("brainrots/" + mascots[i]);
        b.animation.addByPrefix("walk", "walk", 24, true);
        b.animation.play("walk");
        b.scale.set(1.15, 1.15);
        b.updateHitbox();
        b.flipX = mascots[i] != "chimpanzini";
        b.antialiasing = Options.antialiasing;
        b.setPosition(860 - b.width / 2, FlxG.height / 2 - b.height / 2 + 40);
        b.alpha = 0;
        buddies.push(b);
        add(b);
    }
    select(0);
}

function select(change:Int) {
    curMenu = FlxMath.wrap(curMenu + change, 0, names.length - 1);
    if (change != 0) CoolUtil.playMenuSFX(0, 0.7);
}

function update(elapsed:Float) {
    time += elapsed;
    sky.angle += elapsed * 3;
    var r = Math.min(1, elapsed * 12);
    for (i in 0...items.length) {
        var on = i == curMenu;
        var it = items[i];
        it.x = FlxMath.lerp(it.x, on ? 110 : 70, r);
        it.alpha = FlxMath.lerp(it.alpha, on ? 1 : 0.55, r);
        it.color = on ? 0xFFFFE24A : 0xFFFFFFFF;
        var s = FlxMath.lerp(it.scale.x, on ? 0.9 : 0.8, r);
        it.scale.set(s, s);
        buddies[i].alpha = FlxMath.lerp(buddies[i].alpha, on ? 1 : 0, r);
        buddies[i].y = FlxG.height / 2 - buddies[i].height / 2 + 40 + Math.sin(time * 2.4 + i) * 10;
    }
    if (leaving) {
        items[curMenu].visible = Math.floor(time * 14) % 2 == 0;
        return;
    }

    var move = (controls.UP_P ? -1 : 0) + (controls.DOWN_P ? 1 : 0) - FlxG.mouse.wheel;
    if (move != 0) select(move);
    var hover = -1;
    for (i in 0...items.length) if (FlxG.mouse.overlaps(items[i])) hover = i;
    if (hover >= 0 && hover != curMenu && (FlxG.mouse.justMoved || FlxG.mouse.justPressed)) select(hover - curMenu);

    if (controls.BACK) {
        CoolUtil.playMenuSFX(2);
        FlxG.switchState(new ModState("brainrot/title"));
        return;
    }
    if (controls.ACCEPT || (FlxG.mouse.justPressed && hover >= 0)) {
        leaving = true;
        CoolUtil.playMenuSFX(1);
        new FlxTimer().start(0.6, (_) -> switch (names[curMenu]) {
            case "freeplay": FlxG.switchState(new ModState("brainrot/freeplay"));
            case "options": FlxG.switchState(new OptionsMenu());
            case "credits": FlxG.switchState(new CreditsMain());
        });
    }
}
