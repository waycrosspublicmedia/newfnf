import web.GameplayModifiersMenu;
import web.InputProfiles;
import web.TouchControls;
import funkin.savedata.FunkinSave;
import flixel.text.FlxTextAlign;
import flixel.util.FlxColor;
import flixel.text.FlxTextBorderStyle;

var songs:Array<String> = [
    'mmm', 'dance mama', 'shorts', 'jazzafras', 'goo goo ga gaaaa', 'neddy beddy', 'gumbly'
];

var songGroup:FlxTypedGroup<FlxSprite>;
var arrowLeft:FunkinSprite;
var arrowRight:FunkinSprite;
var curSelected:Int = 0;
var canDoShit:Bool = true;
var bg:FunkinSprite;
var defaultScale:Array<Float> = [0, 0];
static var lastSelected:Int = 0;

var scoreText:FlxText;
var missesText:FlxText;

function postCreate() {
    PlayState.isStoryMode=false;
    CoolUtil.playMenuSong();

    bg = new FunkinSprite(0, 0, Paths.image('menus/freeplay/bg'));
    bg.setGraphicSize(FlxG.width * 1.1, FlxG.height * 1.1);
    bg.updateHitbox();
    defaultScale[0] = bg.scale.x;
    defaultScale[1] = bg.scale.y;
    bg.screenCenter();
    add(bg);

    var counter:Float = 0;
    for (a => b in songs) {
        var s = FunkinSave.getSongHighscore(b, 'hard');
        if (s != null && s.date != null) counter++;
    }
    //if (counter == songs.length - 1) songs.push('gumbly');

    add(songGroup = new FlxTypedGroup(songs.length));
    for (a => b in songs) {
        var thumbnail = new FunkinSprite(0, 0, Paths.image('menus/freeplay/thumbnails'));
        thumbnail.addAnim('idle', b.toLowerCase());
        thumbnail.playAnim('idle');
        thumbnail.scale.set(0.4, 0.4);
        thumbnail.screenCenter();
        thumbnail.alpha = 0;
        songGroup.add(thumbnail);
    }

    arrowLeft = new FunkinSprite(0, 0, Paths.image('menus/freeplay/Arrow'));
    arrowLeft.flipX = true;
    arrowRight = new FunkinSprite(0, 0, Paths.image('menus/freeplay/Arrow'));
    for (a in [arrowLeft, arrowRight]) {
        a.scale.set(0.4, 0.4);
        a.screenCenter();
        a.x += (a == arrowLeft) ? -500 : 500;
        add(a);
    }

    scoreText = new FlxText(15, FlxG.height - 70, FlxG.width, "", 24);
    scoreText.setFormat(Paths.font("boulder.ttf"), 24, FlxColor.WHITE, FlxTextAlign.LEFT);
    scoreText.setBorderStyle(FlxTextBorderStyle.OUTLINE, FlxColor.BLACK, 2);
    scoreText.scrollFactor.set(0, 0);
    add(scoreText);

    missesText = new FlxText(15, FlxG.height - 40, FlxG.width, "", 24);
    missesText.setFormat(Paths.font("boulder.ttf"), 24, FlxColor.WHITE, FlxTextAlign.LEFT);
    missesText.setBorderStyle(FlxTextBorderStyle.OUTLINE, FlxColor.BLACK, 2);
    missesText.scrollFactor.set(0, 0);
    add(missesText);

    curSelected = lastSelected;
    changeSelection(0);
}

var elapsedTime:Float = 0.0;
function postUpdate(elapsed:Float) {
    elapsedTime += elapsed;
    if (elapsedTime >= 0.5) {
        elapsedTime = 0.0;
        bg.skew.set(FlxG.random.float(-0.3, 0.3), FlxG.random.float(-0.3, 0.3));
    }
    bg.scale.set(lerp(bg.scale.x, defaultScale[0], 0.06), lerp(bg.scale.y, defaultScale[1], 0.06));

    if (FlxG.sound.music.volume < 0.8 && canDoShit) FlxG.sound.music.volume += 0.5 * elapsed;
    if(!canDoShit)return;
    if(controls.BACK){canDoShit=false;FlxG.switchState(new MainMenuState());return;}
    if(FlxG.keys.justPressed.CONTROL){openSubState(new GameplayModifiersMenu());return;}
    var tap=TouchControls.takeTap(FlxG.state);
    if(tap!=null && tap.y>FlxG.height-34 && tap.x>320 && tap.x<960){openSubState(new GameplayModifiersMenu());return;} // the hint line
    if(tap!=null){if(tap.x<270)changeSelection(-1);else if(tap.x>1010)changeSelection(1);else loadSong();}
    else if(FlxG.mouse.justPressed && !TouchControls.recentlyTouched() && !TouchControls.pointerOnControl()){
     if(FlxG.mouse.overlaps(arrowLeft))changeSelection(-1);
     else if(FlxG.mouse.overlaps(arrowRight))changeSelection(1);
     else if(FlxG.mouse.overlaps(songGroup.members[curSelected]))loadSong();
    }
    for (a in [arrowLeft, arrowRight]) {
        a.scale.set(lerp(a.scale.x, 0.4, 0.15), lerp(a.scale.y, 0.4, 0.15));
    }
    if (controls.LEFT_P || controls.RIGHT_P || controls.UP_P || controls.DOWN_P) {
        changeSelection((controls.LEFT_P || controls.UP_P) ? -1 : 1);
        var arrow = controls.LEFT_P ? arrowLeft : arrowRight;
        arrow.scale.set(0.35, 0.35);
    }
    if (controls.ACCEPT) loadSong();
}

function beatHit(curBeat:Int) {
    if (curBeat % 4 == 0) bg.scale.set(defaultScale[0] * 1.02, defaultScale[1] * 1.02);
}

function changeSelection(ok:Int) {
    if (ok != 0) FlxG.sound.play(Paths.sound('scrollMenu'));
    if (songGroup != null && songGroup.members.length > 0) songGroup.members[curSelected].alpha = 0;
    curSelected = FlxMath.wrap(curSelected + ok, 0, songs.length - 1);
    lastSelected = curSelected;
    if (songGroup != null && songGroup.members.length > 0) songGroup.members[curSelected].alpha = 1;

    updateScoreAndMisses();
}

function updateScoreAndMisses() {
    var songName = songs[curSelected];
    var s:FunkinSave = null;
    try {
        s = FunkinSave.getSongHighscore(songName, 'hard');
    } catch (e:Dynamic) { s = null; }

    if (s != null && s.date != null) {
        scoreText.text = "SCORE: " + Std.string(s.score) + InputProfiles.scoreSuffix();
        missesText.text = "MISSES: " + Std.string(s.misses);
    } else {
        scoreText.text = "SCORE: —";
        missesText.text = "MISSES: —";
    }
}

var stages:Array<String> = ['bart', 'flanders', 'homer', 'lisa', 'maggie', 'marge'];
function loadSong() {
    if(!canDoShit)return;canDoShit=false;
    PlayState.isStoryMode=false;
    PlayState.loadSong(songs[curSelected], 'hard');
    if (songs[curSelected] == 'gumbly') PlayState.SONG.stage = stages[FlxG.random.int(0, stages.length - 1)];
    FlxG.sound.music.stop();
    FlxG.switchState(new PlayState());
}
