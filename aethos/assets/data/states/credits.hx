import funkin.backend.MusicBeatState;

import funkin.backend.FunkinText;
import flixel.text.FlxTextBorderStyle;
import openfl.display.BlendMode;
import funkin.backend.utils.DiscordUtil;

import flixel.tweens.FlxTweenType;
import openfl.Lib;

function create() {
    DiscordUtil.call("onMenuLoaded", ["Viewing the Credits"]);

    FlxG.mouse.visible = false;
    MusicBeatState.skipTransIn = true;
    
    playMenuMusic(null);
    CoolUtil.playMusic(Paths.music('credits'), false, 1.0, false);

    add(camFollow = new FunkinSprite(639, 359).makeGraphic(1, 1, FlxColor.TRANSPARENT));
    FlxG.camera.follow(camFollow);
    FlxG.camera.bgColor = FlxColor.BLACK;
    
    FlxG.camera.zoom = 1.85;
    camFollow.setPosition(1000, 520);

    addJerry();

    addMarvin();
    addRose();
    add8Ball();

    dustHandler();

    midThing = new FunkinSprite(450, -195, Paths.image('menus/credits/midThing'));

    midThing.addAnim('idle', 'idle', 24, true);
    midThing.playAnim('idle');

    midThing.setGraphicSize(Std.int(midThing.width * 0.76));
    midThing.antialiasing = Options.antialiasing;
    midThing.alpha = 0.001;
    add(midThing);

    addCredits();
}

var jerryArray:Array<FunkinSprite> = [];

function addJerry() {
    jerryTorso = new FunkinSprite(816, 361, Paths.image('menus/credits/jerry/torso'));
    jerryTorso.addAnim('idle', 'idle', 24, true);
    jerryTorso.playAnim('idle');

    jerryHead = new FunkinSprite(600, 215, Paths.image('menus/credits/jerry/head'));
    jerryHead.animateAtlas.anim.addBySymbol("idle", "jerryHead", 24, false);
    
    jerryHandLeft = new FunkinSprite(837, 464, Paths.image('menus/credits/jerry/handLeft'));
    jerryHandLeft.animateAtlas.anim.addBySymbol("idle", "jerryHandLeft", 24, true);

    jerryHandLeftEnd = new FunkinSprite(855, 540, Paths.image('menus/credits/jerry/handLeftEnd'));

    jerryHandRight = new FunkinSprite(995, 468, Paths.image('menus/credits/jerry/handRight'));
    jerryHandRight.animateAtlas.anim.addBySymbol("idle", "jerryHandRight", 24, true);

    jerryHandRightEnd = new FunkinSprite(945, 485, Paths.image('menus/credits/jerry/handRightEnd'));
    jerryHandRightEnd.animateAtlas.anim.addBySymbol("idle", "handRightEnd", 24, false);
    jerryHandRightEnd.alpha = 0.001;

    catPiano = new FunkinSprite(639, 526, Paths.image('menus/credits/jerry/catPiano'));

    jerryTear = new FunkinSprite(993, 395, Paths.image('menus/credits/jerry/tear'));
    jerryTear.addAnim('idle', 'idle', 24, false);

    jerrySpotlight = new FunkinSprite(550, -116, Paths.image('menus/credits/jerry/light'));

    jerrySpotlight.blend = BlendMode.OVERLAY;

    for (jerryItems in [jerryTorso, jerryHead, jerryHandLeft, jerryHandRight, catPiano, jerryHandLeftEnd, jerryHandRightEnd, jerryTear, jerrySpotlight]) {
        jerryItems.setGraphicSize(Std.int(jerryItems.width * 0.76));
        jerryItems.antialiasing = Options.antialiasing;
        add(jerryItems);

        jerryArray.push(jerryItems);
    }
    
    for (jerryItems in jerryArray) {
        jerryItems.alpha = 0.001;
    }
}

var dustShader:CustomShader = new CustomShader("dust");
var dustPos:Array<Float> = [0, 0];

function dustHandler() {
    dustShader.cameraZoom = FlxG.camera.zoom;
    dustShader.cameraPosition = [FlxG.camera.scroll.x, FlxG.camera.scroll.y];
    dustShader.res = [FlxG.width, FlxG.height];

    dustShader.flipY = true;
    dustShader.pixely = false;

    dustShader.time = 0;

    dustShader.LAYERS = 12;
    dustShader.DEPTH = 0.8;
    dustShader.WIDTH = 0.5;
    dustShader.SPEED = 0.2;
    dustShader.STARTING_LAYERS = 4;
    dustShader.BRIGHT = 7;
    dustShader.Wzoom = FlxG.camera.zoom;

    FlxG.camera.addShader(dustShader);

    dustPos[0] = FlxTween.num(-100, 100, 9, {ease: FlxEase.sineInOut, type: FlxTweenType.PINGPONG});
    dustPos[1] = FlxTween.num(-30, 60, 8, {ease: FlxEase.sineInOut, type: FlxTweenType.PINGPONG});
}

var marvinArray:Array<FunkinSprite> = [];

function addMarvin() {
    sun = new FunkinSprite(-45, 90, Paths.image('menus/credits/sideShit/daddy/sun'));
    sun.addAnim('idle', 'idle', 24, true);
    sun.playAnim('idle');

    sunGlow = new FunkinSprite(-465, -320, Paths.image('menus/credits/sideShit/daddy/glow'));

    for (sunItems in [sun, sunGlow]) {
        sunItems.setGraphicSize(Std.int(sunItems.width * 0.72));
        sunItems.antialiasing = Options.antialiasing;
        add(sunItems);

        marvinArray.push(sunItems);
    }

    marvin = new FunkinSprite(16, 132, Paths.image('menus/credits/sideShit/daddy/marvin'));
    marvin.setGraphicSize(Std.int(marvin.width * 0.69));

    marvinHand = new FunkinSprite(241, 220, Paths.image('menus/credits/sideShit/daddy/hand'));
    marvinHand.setGraphicSize(Std.int(marvinHand.width * 0.8));
    marvinHand.angle = -20;

    for (marvinItems in [marvin, marvinHand]) {
        marvinItems.setGraphicSize(Std.int(marvinItems.width * 0.72));
        marvinItems.antialiasing = Options.antialiasing;
        add(marvinItems);

        marvinArray.push(marvinItems);
    }

    for (marvinItems in marvinArray) {
        marvinItems.alpha = 0.001;
    }
}

var roseArray:Array<FunkinSprite> = [];

function addRose() {
    dbtg = new FunkinSprite(-96, -30, Paths.image('menus/credits/sideShit/mommy/dbtg'));
    dbtg.setGraphicSize(Std.int(dbtg.width * 0.72));

    rose = new FunkinSprite(100, 310, Paths.image('menus/credits/sideShit/mommy/rose'));
    rose.addAnim('idle', 'idle', 24, true);
    rose.playAnim('idle');
    rose.setGraphicSize(Std.int(rose.width * 0.76));

    for (roseItems in [dbtg, rose]) {
        roseItems.antialiasing = Options.antialiasing;
        add(roseItems);

        roseArray.push(roseItems);
    }

    for (roseItems in roseArray) {
        roseItems.alpha = 0.001;
    }
}

var ballArray:Array<FunkinSprite> = [];

function add8Ball() {
    ballGlow = new FunkinSprite(-380, 100, Paths.image('menus/credits/sideShit/aethos/glow'));
    ballGlow.setGraphicSize(Std.int(ballGlow.width * 0.78));

    ball = new FunkinSprite(1295, 195, Paths.image('menus/credits/sideShit/aethos/8ball'));
    ball.animateAtlas.anim.addBySymbol("idle", "8bal", 24, false);
    ball.setGraphicSize(Std.int(ball.width * 0.76));

    ballSpotlight = new FunkinSprite(85, -50, Paths.image('menus/credits/sideShit/aethos/light'));
    ballSpotlight.addAnim('idle', 'idle', 24, true);
    ballSpotlight.playAnim('idle');
    ballSpotlight.setGraphicSize(Std.int(ballSpotlight.width * 0.96));

    for (ballItems in [ballGlow, ball, ballSpotlight]) {
        ballItems.antialiasing = Options.antialiasing;
        add(ballItems);

        ballArray.push(ballItems);
    }

    for (ballItems in ballArray) {
        ballItems.alpha = 0.001;
    }
}

var creditsReal:Array<String> = [
    ['jeffyfansml99', 'composing aethos and credits song and sprite animation'],
    ['swedishmeatfactory', '99% of the art'],
    ['ayecarumba', 'icons, hud and cutscene art help'],
    ['iwouldeathim', 'painting "breakdown" animation, phase 4 jerry sprites, menus'],
    ['_fusion_', 'programmed the mod. what a sweetheart!'],
    ['detroitdestroyer', '3D modelling'],
    ['theimposter', 'made the chart, programming'],
    ['bubblegumbootybutt', 'drew something for the cutscene'],
    ['neminized', 'gave birth to 5 logans'],
    ['aqua', 'programming'],
    ['swordbattle', 'animation']
];
var creditsFake:Array<String> = [
    ['ticklemetom', 'programmed "jeffy sex mechanic"'],
    ['jeffreywoods', 'went to sleep'],
    ['turntechgodhead', 'threw down sick fires'],
    ['mommy', 'screamed into the sky'],
    ['daddy', 'fell into the sun'],
    ['doesbadthingsguy', 'met up with mommy'],
    ['princerupert', 'drew and animated "phase 6" sprites'],
    ['marvinfansml100', 'composed marvinthos'],
    ['logan thirtyacre', 'volunteered his severed head'],
    ['venezuelan river ape', 'god help us all'],
    ['sneakyleaks', 'delivered free leaks to the. poor'],
    ['lexy', 'stole the proj'],
    ['photoshopfella', 'literally made the entire mod, and everyone needs to know about it'],
    ['thepenismonkey', 'aughhhhh'],
    ['cole', 'walked in'],
    ['murmurr', 'coded the entire mod, twice'],
    ['dae', 'is bae'],
    ['alphalamb', 'drew all the bgs marco antonio style'],
    ['gang gingus', 'made shucks sprite'],
    ['gang gingus', "People don't think of you when thinking of your own ideas,\rthey think of me and always will"],
    ['hella bro', 'warned you about stairs']
];

var creditsAll:Array<Dynamic> = [];
var creditArray:Array<FunkinText> = [];

function addCredits() {
    titleTxt = new FunkinText(-340, 720, FlxG.width, "JEFFY'S ENDLESS AETHOS!");
    titleTxt.setFormat(Paths.font("arial_black.ttf"), 32, FlxColor.WHITE, "center", FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);

    creditsAll = creditsReal.concat(creditsFake);
    FlxG.random.shuffle(creditsAll);

    creditTxt = new FunkinText(-340, titleTxt.y + titleTxt.height * 2, FlxG.width, creditTxtShit(creditsAll));
    creditTxt.setFormat(Paths.font("arial_black.ttf"), 16, FlxColor.WHITE, "center", FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);

    for (txtItems in [titleTxt, creditTxt]) {
        txtItems.borderSize = 4;

        txtItems.antialiasing = Options.antialiasing;
        add(txtItems);

        creditArray.push(txtItems);
    }
}

function creditTxtShit(creditsList:Array<Dynamic>):String {
    var lines:Array<String> = [];

    for (credits in creditsList) {
        lines.push('${credits[0]}\r${credits[1]}');
    }

    return lines.join('\n\n\n');
}

var canSkip:Bool = true;

function stepHit(curStep:Int) {
    switch(curStep) {
        case 26:
            for (jerryItems in jerryArray) {
                jerryItems.alpha = 1.0;
            }
            jerryTear.alpha = jerryHandLeftEnd.alpha = jerryHandRightEnd.alpha = 0.001;
        case 30:
            for (jerryHands in [jerryHandLeft, jerryHandRight]) {
                jerryHands.playAnim('idle', true);
            }
            new FlxTimer().start(0.26, function(swagTimer:FlxTimer) {
                remove(jerryHandLeft);
                insert(members.indexOf(catPiano) + 1, jerryHandLeft);
		    });
        case 31:
            remove(jerryHandRight);
            insert(members.indexOf(catPiano) + 1, jerryHandRight);
        case 96:
            FlxTween.tween(camFollow, {x: 639, y: 359}, 2.5, {ease: FlxEase.sineInOut});
            FlxTween.tween(FlxG.camera, {zoom: 1.0}, 2.5, {ease: FlxEase.sineInOut});

            jerryHead.playAnim('idle', true);
            FlxTween.tween(midThing, {alpha: 1.0}, 1.2, {ease: FlxEase.sineInOut});

            for (marvinItems in marvinArray) {
                marvinItems.alpha = 1.0;
            }
            FlxTween.tween(marvin, {x: marvin.x + 5, y: marvin.y - 8, 'scale.x': marvin.scale.x - 0.085, 'scale.y': marvin.scale.y - 0.085, angle: marvin.angle + 5}, 14);
            FlxTween.tween(marvinHand, {y: marvinHand.y + 4, 'scale.x': marvinHand.scale.x - 0.04, 'scale.y': marvinHand.scale.y - 0.04, angle: marvinHand.angle + 13}, 14);

            for (sunItems in [sun, sunGlow]) {
                FlxTween.tween(sunItems.scale, {x: sunItems.scale.x + 0.06, y: sunItems.scale.y + 0.06}, 14);
            }

            for (creditItems in creditArray) {
                FlxTween.tween(creditItems, {y: creditItems.y -FlxG.height * 5.3}, 44.5);
            }
        case 160:
            for (marvinItems in marvinArray) {
                FlxTween.cancelTweensOf(marvinItems);
                marvinItems.alpha = 0.001;
            }
            rose.alpha = 1.0;

            FlxTween.tween(rose, {x: rose.x + 8}, 14);
            FlxTween.tween(dbtg, {x: dbtg.x - 8, alpha: 1.0}, 14);
        case 224:
            for (roseItems in roseArray) {
                FlxTween.cancelTweensOf(roseItems);
                roseItems.alpha = 0.001;
            }
            ballGlow.alpha = ball.alpha = 1.0;
            FlxTween.tween(ballSpotlight, {alpha: 0.65}, 21);
            
            ball.playAnim('idle');
        case 320:
            jerryHandLeftEnd.alpha = jerryHandRightEnd.alpha = 1;
            jerryHandRight.alpha = jerryHandLeft.alpha = 0;

            jerryHandRightEnd.playAnim('idle');
            FlxG.camera.zoom = 1.85;
            camFollow.setPosition(1000, 520);

            for (ballItems in ballArray) {
                FlxTween.cancelTweensOf(ballItems);
                ballItems.alpha = 0.001;
            }
            midThing.alpha = 0.001;
        case 334:
            jerryTear.playAnim('idle');
            jerryTear.alpha = 1.0;
        case 336:
            canSkip = false;

            for (jerryItems in jerryArray) {
                jerryItems.alpha = 0.001;
            }
            jerryTear.alpha = 1.0;
            jerryHandRightEnd.alpha =0;
        case 343:
            if (FlxG.sound.music != null) {
                FlxG.sound.music.stop();
                FlxG.sound.music = null;
            }

            new FlxTimer().start(2.0, function(swagTimer:FlxTimer) {
                MusicBeatState.skipTransOut = true;
                FlxG.switchState(new MainMenuState());
		    });
    }
}

var dustFrameTime:Float = 1/30;
var dustFrameCounter:Float = 0;
var dustTotalTime:Float = FlxG.random.float(100, 1000);

function update(elapsed:Float) {
    if (!skippedCredits && canSkip && (controls.ACCEPT || FlxG.mouse.justPressed)) {
        skipCredits();
    }

    dustTotalTime += elapsed;

    dustFrameCounter += elapsed;
    if (dustFrameCounter > dustFrameTime) {
        dustFrameCounter = 0;
        dustShader.time = dustTotalTime * 0.7;
    }

    dustShader.cameraZoom = FlxG.camera.zoom;
    dustShader.cameraPosition = [FlxG.camera.scroll.x, FlxG.camera.scroll.y];
    dustShader.Wzoom = Math.max(0.9, 1 / (Lib.application.window.width / FlxG.width));
}

var skippedCredits:Bool = false;

function skipCredits() {
    skippedCredits = true;
    Conductor.songPosition = FlxG.sound.music.time = 66320;

    FlxG.camera.visible = false;
}

function updateSpeed(fast:Bool) {
    FlxG.timeScale = Conductor.pitch = fast ? 10 : 1;
}

function onGamePause() updateSpeed(false);
function onSongEnd() updateSpeed(false);

function destroy() {
    FlxG.mouse.visible = true;
    FlxG.timeScale = 1;
}