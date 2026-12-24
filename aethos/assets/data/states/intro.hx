import flixel.text.FlxTextBorderStyle;
import funkin.backend.MusicBeatState;
import funkin.backend.utils.DiscordUtil;

var titleLabel:FunkinText;
var icon, black:FunkinSprite;
var titleParts:Array<String> = ['Jeffy\'s', ' Endless', ' Aethos!'];
var delays:Array<Float> = [0.9, 0.7, 0.7];
var index:Int = 0;

function create() {
    // DiscordUtil.call("onMenuLoaded", ["Intro"]);
    MusicBeatState.skipTransIn = true;
    FlxG.mouse.visible = false;

    if (FlxG.sound.music != null)
        FlxG.sound.music.stop();
}

function postCreate() {
    icon = new FunkinSprite(0, 0, Paths.image('windowIconintro'));
    icon.scale.set(0.1, 0.1);
    icon.angle = 360;
    icon.screenCenter(FlxAxes.XY);
    add(icon);

    FlxTween.tween(icon, { angle: 0 }, 0.75, { ease: FlxEase.quintOut });
    FlxTween.tween(icon.scale, { x: 1, y: 1 }, 0.75, { ease: FlxEase.elasticOut });

    titleLabel = new FunkinText(0, FlxG.height * 0.75, FlxG.width, '').setFormat(Paths.font('arial_black.ttf'), 50, FlxColor.WHITE, 'center');
    titleLabel.setBorderStyle(FlxTextBorderStyle.OUTLINE, FlxColor.BLACK, 2, 2);
    titleLabel.alpha = 0;
    add(titleLabel);

    black = new FunkinSprite(0, 0);
    black.makeGraphic(FlxG.width, FlxG.height, FlxColor.BLACK);
    black.alpha = 0;
    add(black);

    FlxG.sound.load(Paths.sound('menu/startupsound')).play(true);
    new FlxTimer().start(0.88, function(_) {
        titleLabel.alpha = 1;
        after();
    });
}

function after() {
    if (index >= titleParts.length) {
        new FlxTimer().start(0.4, function(_) {
            black.alpha = 1;
            new FlxTimer().start(0.5, function(_) {
                MusicBeatState.skipTransOut = true;
                FlxG.switchState(new MainMenuState());
            });
        });
        return;
    }

    titleLabel.text += titleParts[index++];
    new FlxTimer().start(delays[index - 1], after);
}

function update(elapsed:Float) {
    if (controls.ACCEPT || FlxG.mouse.justPressed) {
        black.alpha = 1;
        MusicBeatState.skipTransOut = true;
        FlxG.switchState(new MainMenuState());
    }
}

function destroy() {
    FlxG.mouse.visible = true;
}