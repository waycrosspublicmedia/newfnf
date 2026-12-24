import funkin.menus.FreeplayState.FreeplaySonglist;

import flixel.addons.display.FlxBackdrop;
import flixel.tweens.FlxTweenType;
import flixel.FlxObject;

import funkin.backend.FunkinText;
import funkin.savedata.FunkinSave;

import funkin.backend.utils.DiscordUtil;
import funkin.backend.MusicBeatTransition;
import web.TouchControls;

var songs = FreeplaySonglist.get(true).songs;
var titleCards:Array<FunkinSprite> = [];
var startSFX:FlxSound;

function create() {
    DiscordUtil.call("onMenuLoaded", ["Freeplay Menu"]);

    playMenuMusic('freeplay');
    Conductor.changeBPM(95.0, Flags.DEFAULT_BEATS_PER_MEASURE, Math.floor(Flags.DEFAULT_STEPS_PER_BEAT));
    
    startSFX = FlxG.sound.load(Paths.sound('songStart'));
    FlxG.camera.zoom = 0.4785;

    FlxG.cameras.add(camAbove = new FlxCamera(), false).bgColor = 0;
    camAbove.zoom = FlxG.camera.zoom;

    gradient = new FunkinSprite(0, 0, Paths.image('menus/freeplay/gradient'));
    gradient.screenCenter();

    gradient.antialiasing = Options.antialiasing;
    add(gradient);

    addScrollingTxt();
    addPortraits();
    addTitleCards();

    wall = new FunkinSprite(0, 0, Paths.image('menus/freeplay/wall'));
    wall.screenCenter(0x10);

    bar = new FunkinSprite(0, -480, Paths.image('menus/freeplay/bar'));
    bar.screenCenter(0x01);

    highscoreTitle = new FunkinSprite(850, -90, Paths.image('menus/freeplay/highscore'));
    highscoreTitle.setGraphicSize(Std.int(highscoreTitle.width * 0.85));

    ostTitle = new FunkinSprite(650, -320, Paths.image('menus/freeplay/official_ost'));

    ostTitle.scale.set(0.88, 0.88);
    FlxTween.tween(ostTitle.scale, {x: 0.85, y: 0.85}, Conductor.crochet / 1200, {ease: FlxEase.cubeOut});

    for (freeplayItems in [wall, bar, highscoreTitle, ostTitle]) {
        freeplayItems.antialiasing = Options.antialiasing;
        freeplayItems.camera = camAbove;
        add(freeplayItems);
    }

    remove(wall);
    insert(members.indexOf(plrPortrait) - 1, wall);

    remove(bar);
    insert(members.indexOf(plrPortrait), bar);

    addScoreShit();
    addFreeplayTitle();

    switchSong();
}

function addScrollingTxt() {
    // Rows after 26 have negative opacity and never contribute to the scene.
    for (i in 1...27) {
        scrollingTxt = new FlxBackdrop(Paths.image('menus/freeplay/scrollingTxt/${FlxG.random.int(1, 6)}'), FlxAxes.X);
        scrollingTxt.y -= 500 - ((scrollingTxt.height * 0.7) * i);

        scrollingTxt.rotation = 10.2;
        scrollingTxt.setGraphicSize(Std.int(scrollingTxt.width * 0.7));

        if (i % 2 == 1) {
            scrollingTxt.velocity.set(FlxG.random.int(20, 40), 0);
        } else {
            scrollingTxt.velocity.set(FlxG.random.int(-20, -40), 0);
        }

        scrollingTxt.alpha = 0.75 - (i * 0.028);
        scrollingTxt.antialiasing = Options.antialiasing;
        add(scrollingTxt);
    }
}

var oppPortraitGroup:Array<FunkinSprite> = [];
var plrPortraitGroup:Array<FunkinSprite> = [];

var martActivated:Bool = false;

function addPortraits() {
    for (i => song in songs) {
        var oppPortraitPath:String = 'menus/freeplay/portraits/opponent/${song.portraits[0]}';
        if (!Assets.exists(Paths.image(oppPortraitPath))) {
            oppPortraitPath = 'menus/freeplay/portraits/opponent/placeholder';
        }
        oppPortrait = new FunkinSprite(0, -60);
        oppPortrait.loadSprite(Paths.image('menus/freeplay/portraits/opponent/${song.portraits[0]}'));

        if (FlxG.random.int(1, 100) == 1) martActivated = true;

        var plrPortraitPath:String = 'menus/freeplay/portraits/player/${song.portraits[1]}';
        if (!Assets.exists(Paths.image(plrPortraitPath))) {
            plrPortraitPath = 'menus/freeplay/portraits/player/placeholder';
        }
        
        if (martActivated) song.portraits[1] = 'mart'; // lucky you!
        plrPortrait = new FunkinSprite(1660, 180);
        plrPortrait.loadSprite(Paths.image('menus/freeplay/portraits/player/${song.portraits[1]}'));

        if (martActivated) plrPortrait.y += 270;
        plrPortrait.camera = camAbove;

        for (portraitItems in [oppPortrait, plrPortrait]) {
            portraitItems.animation.add('idle', [for (i in 0...portraitItems.animation.numFrames) i]);
            if (portraitItems.animation.getByName('idle') != null) {
                portraitItems.animation.play('idle');
            }

            portraitItems.antialiasing = Options.antialiasing;
            add(portraitItems);
        };

        FlxTween.tween(oppPortrait, {x: -640}, 2, {ease: FlxEase.quintOut});
        if (martActivated) FlxTween.tween(plrPortrait, {x: 1150}, 2, {ease: FlxEase.quintOut});
        else FlxTween.tween(plrPortrait, {x: 830}, 2, {ease: FlxEase.quintOut});

        if (martActivated) plrPortrait.setGraphicSize(Std.int(plrPortrait.width * 2.7));

        oppPortraitGroup.push(oppPortrait);
        plrPortraitGroup.push(plrPortrait);
    }
}

var camFollow:FlxObject = new FlxObject(640, 350, 1, 1);
var titleCardAmount:Int = 0;

function addTitleCards() {
    FlxG.cameras.add(camSongs = new FlxCamera(), false).bgColor = 0;
    camSongs.zoom = FlxG.camera.zoom - 0.1;

    add(camFollow);
    camSongs.follow(camFollow, null, 0.12);

    for (i => song in songs) {
        var titleCardPath:String = 'menus/freeplay/songs/${song.name}';
        if (!Assets.exists(Paths.image(titleCardPath))) {
            titleCardPath = 'menus/freeplay/songs/placeholder';
        }

        titleCard = new FunkinSprite(-100, 250, Paths.image(titleCardPath));
        titleCard.x += (160 * i);
        titleCard.y -= (270 * i);

        FlxTween.tween(titleCard, {y: titleCard.y - 30}, 3.0, {ease: FlxEase.sineInOut, type: FlxTweenType.PINGPONG});

        titleCard.antialiasing = Options.antialiasing;
        titleCard.camera = camSongs;
        add(titleCard);
        titleCards.push(titleCard);

        titleCardAmount++;
    }
}

var lerpAccuracy:Float = 0;
var intendedAccuracy:Int = 0;

var lerpScore:Float = 0;
var intendedScore:Int = 0;

function addScoreShit() {
    clearedTxt = new FunkinText(1000, -40, FlxG.width, 'cleared');
    accuracyTxt = new FunkinText(clearedTxt.x, clearedTxt.y + clearedTxt.height * 3, FlxG.width, '${intendedAccuracy}%');

    for (accuracyTxtItems in [clearedTxt, accuracyTxt]) {
        accuracyTxtItems.setFormat(Paths.font("URW_DIN_Arabic_SemiCond_Bold.ttf"), 64, FlxColor.WHITE, "center");
    }

    scoreTxt = new FunkinText(accuracyTxt.x + 15, accuracyTxt.y + accuracyTxt.height, FlxG.width, '${intendedScore}');
    scoreTxt.setFormat(Paths.font("URW_DIN_Arabic_SemiCond_Bold_Italic.ttf"), 128, FlxColor.WHITE, "center");
    scoreTxt.letterSpacing = -30.0;

    for (textItems in [clearedTxt, accuracyTxt, scoreTxt]) {
        textItems.antialiasing = Options.antialiasing;
        textItems.camera = camAbove;
        add(textItems);
    }
}

var freeplayLetterGroup:Array<FunkinSprite> = [];

function addFreeplayTitle() {
    for (i => letter in ['f', 'r', 'e', 'e', 'p', 'l', 'a', 'y']) {
        curLetter = new FunkinSprite(-750, -275, Paths.image('menus/freeplay/freeplayLetters/${letter}'));
        curLetter.x += (curLetter.width + 120 * i);

        curLetter.antialiasing = Options.antialiasing;
        curLetter.camera = camAbove;
        add(curLetter);

        FlxTween.tween(curLetter, {y: curLetter.y - 100}, 1.5, {ease: FlxEase.sineInOut, startDelay: i * 0.3, type: FlxTweenType.PINGPONG});

        freeplayLetterGroup.push(curLetter);
    }
}

function postCreate() {
    new FlxTimer().start(0.01, function (tmr:FlxTimer) {
        forceTrans = false;
        MusicBeatTransition.script = "data/transitions/transMain.hx";
    });
}

var curSelected:Int = 0;
var transitioning:Bool = false;

function update(elapsed:Float) {
    Conductor.songPosition = freeplayMusic.time;
    scoreHandler();
    
    if (transitioning) return;

    if (controls.BACK || FlxG.mouse.justPressedRight) {
        transitioning = true;
        CoolUtil.playMenuSFX(2, 0.6).persist = true;
        FlxG.switchState(new MainMenuState());
        return;
    }

    /*if (controls.UP_P || FlxG.mouse.wheel > 0) {
        switchSong(true);
    } else if (controls.DOWN_P || FlxG.mouse.wheel < 0) {
        switchSong(false);
    }*/

    if (controls.ACCEPT) {
        goToSong(curSelected);
        return;
    }
    var touchTap = TouchControls.takeTap(FlxG.state);
    if (FlxG.mouse.justPressed || touchTap != null) {
        var point = FlxG.mouse.getViewPosition(camSongs);
        if (touchTap != null) point.set((touchTap.x-camSongs.x)/camSongs.zoom+camSongs.viewMarginX,(touchTap.y-camSongs.y)/camSongs.zoom+camSongs.viewMarginY);
        for (i in 0...titleCards.length) {
            var bounds = titleCards[i].getScreenBounds(null, camSongs);
            var hit = bounds.containsPoint(point);
            bounds.put();
            if (hit) { point.put(); goToSong(i); return; }
        }
        point.put();
    }
}

function scoreHandler() {
    lerpScore = lerp(lerpScore, intendedScore, 0.15);
    lerpAccuracy = lerp(lerpAccuracy, intendedAccuracy, 0.15);

    scoreTxt.text = '${Math.round(lerpScore)}...'; // dots to prevent clipping
    if (intendedScore <= 0 || FlxG.save.data.aethosComplete != true) scoreTxt.text = "0000000...";

    accuracyTxt.text = '${Math.round(lerpAccuracy)}%';
    if (FlxG.save.data.aethosComplete != true) accuracyTxt.text = '0%';
}

function updateScore() {
    switch (curSelected) {
        case 0:
            if (FunkinSave.getSongHighscore('aethos', 'normal').score <= 0) {
                intendedAccuracy = 0;
                intendedScore = 0;
                return;
            }

            intendedScore = FunkinSave.getSongHighscore('aethos', 'normal').score;
            intendedAccuracy = Math.floor(FunkinSave.getSongHighscore('aethos', 'normal').accuracy * 100);
    }
}

var initialised:Bool = false;

function switchSong(isUp:Bool = false) {
    updateScore();

    if (!initialised) {
        initialised = true;

        for (i in 1...oppPortraitGroup.length) {
            oppPortraitGroup[i].alpha = 0.001;
        }
        for (i in 1...plrPortraitGroup.length) {
            plrPortraitGroup[i].alpha = 0.001;
        }

        return;
    }

    curCurSelected = curSelected;
    if (!isUp) {
        CoolUtil.playMenuSFX(0).persist = true;

        curSelected--;
        if (curSelected < 0) curSelected = songs.length - 1;
    } else {
        CoolUtil.playMenuSFX(0).persist = true;

        curSelected++;
        if (curSelected >= songs.length) curSelected = 0;
    }

    for (i in 0...oppPortraitGroup.length) {
        oppPortraitGroup[i].alpha = if (i == curSelected) 1.0 else 0.001;
    }
    for (i in 0...plrPortraitGroup.length) {
        plrPortraitGroup[i].alpha = if (i == curSelected) 1.0 else 0.001;
    }
}

function goToSong(curSong:Int) {
    transitioning = true;
    CoolUtil.playMenuSFX(1).persist = true;

    camSongs.shake(0.005, 0.4);

    switch (curSong) {
        case 0: PlayState.loadSong("Aethos", "normal");
    }

    for (cams in [FlxG.camera, camAbove]) {
        FlxTween.tween(cams, {zoom: cams.zoom + 0.02}, 1.2, {ease: FlxEase.sineOut});
    }
    FlxTween.tween(camSongs, {zoom: camSongs.zoom + 0.05}, 1.8, {ease: FlxEase.sineOut});

    camAbove.fade(FlxColor.BLACK, 2.2, false);

    playMenuMusic(null);
    startSFX.play();

	startSFX.onComplete = function() {
        MusicBeatTransition.script = "data/transitions/transAethos.hx";

        FlxG.mouse.visible = false;
        FlxG.switchState(new PlayState());
    };
}

function beatHit(curBeat) {
    //ostTitle.scale.set(0.88, 0.88);
    //FlxTween.tween(ostTitle.scale, {x: 0.85, y: 0.85}, Conductor.crochet / 1200, {ease: FlxEase.cubeOut});
}

function destroy() {
    FlxG.camera.zoom = 1.0;
}
