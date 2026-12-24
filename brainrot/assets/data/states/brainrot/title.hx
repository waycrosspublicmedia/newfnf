// Funk a Brainrot web title: the brainrots parade across the steal lot under the logo.
var logo:FunkinSprite;
var press:FunkinSprite;
var walkers:Array<FunkinSprite> = [];
var leaving:Bool = false;
var time:Float = 0;
var logoScale:Float = 0.82;
var bump:Float = 0;
static var WALK_HEIGHT:Float = 190;
static var WALK_GAP:Float = 330;   // 4 walkers * 330 = 1320 > screen width, so the loop never shows a gap
static var GROUND:Float = 610;

function create() {
    FlxG.camera.alpha = 1; FlxG.camera.visible = true; FlxG.camera.stopFade();
    FlxG.mouse.visible = true;
    CoolUtil.playMenuSong();

    var bg = new FunkinSprite(0, 0, Paths.image("menus/brainrot/title-bg"));
    bg.antialiasing = Options.antialiasing;
    add(bg);

    // Same sheets, direction and flips as the mod's own steal stage.
    // One line of walkers: same height, feet on the same ground line, evenly spaced, moving together.
    var rows = [["chimpanzini", false], ["ambaladu", false], ["shrimp", true], ["slimo", true]];
    for (i in 0...rows.length) {
        var s = new FunkinSprite();
        s.frames = Paths.getSparrowAtlas("brainrots/" + rows[i][0]);
        s.animation.addByPrefix("walk", "walk", 24, true);
        s.animation.play("walk");
        var k = WALK_HEIGHT / s.frameHeight;
        s.scale.set(k, k);
        s.updateHitbox();
        s.flipX = rows[i][1];
        s.antialiasing = Options.antialiasing;
        s.x = i * WALK_GAP;
        s.y = GROUND - s.height;
        walkers.push(s);
        add(s);
    }

    var shade = new FlxSprite(0, 0).makeGraphic(FlxG.width, 260, 0x66000000);
    add(shade);

    logo = new FunkinSprite(0, 0, Paths.image("menus/brainrot/logo"));
    logo.antialiasing = Options.antialiasing;
    logo.scale.set(logoScale, logoScale);
    logo.updateHitbox();
    logo.screenCenter(0x01);
    logo.y = 18;
    add(logo);

    press = new FunkinSprite(0, 0, Paths.image("menus/brainrot/press"));
    press.antialiasing = Options.antialiasing;
    press.scale.set(0.8, 0.8);
    press.updateHitbox();
    press.screenCenter(0x01);
    press.y = FlxG.height - press.height - 22;
    add(press);
}

function beatHit(beat:Int) {
    bump = 0.05;
}

function update(elapsed:Float) {
    time += elapsed;
    // Conveyor: each walker centres in its slot; slots wrap together so spacing never drifts.
    var span = WALK_GAP * walkers.length;
    for (i in 0...walkers.length) {
        var s = walkers[i];
        var slot = ((i * WALK_GAP + time * 100) % span) - WALK_GAP;
        s.x = slot + (WALK_GAP - s.width) / 2;
    }
    bump = Math.max(0, bump - elapsed * 0.25);
    var k = logoScale * (1 + bump);
    logo.scale.set(k, k);
    logo.angle = Math.sin(time * 1.6) * 1.5;

    if (leaving) {
        press.visible = Math.floor(time * 14) % 2 == 0;
        return;
    }
    press.alpha = 0.55 + 0.45 * Math.abs(Math.sin(time * 3));

    if (controls.ACCEPT || FlxG.mouse.justPressed) {
        leaving = true;
        CoolUtil.playMenuSFX(1);
        FlxG.camera.flash(0xFFFFFFFF, 0.6);
        new FlxTimer().start(0.9, (_) -> FlxG.switchState(new ModState("brainrot/mainmenu")));
    }
}
