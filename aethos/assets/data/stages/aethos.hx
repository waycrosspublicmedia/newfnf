import flixel.addons.display.FlxBackdrop;
import openfl.display.BlendMode;

import flixel.tweens.FlxTweenType;
import flixel.FlxCamera.FlxCameraFollowStyle;
import funkin.backend.MusicBeatState;

import funkin.menus.credits.CreditsMain;

import funkin.savedata.FunkinSave;
import Date;

import funkin.backend.MusicBeatTransition;

introLength = 0;
comboGroup.visible = false;

var beamSound:FlxSound = new FlxSound();
var chompSound:FlxSound = new FlxSound();
var phase2Ended:Bool = false;

var redVignette = new FlxSprite(Paths.image('vignette'));

function create() {
    holdShitEnabled = false;

    dadHoldFrame = [13, 13];
    bfHoldFrame = [8, 15];

    dadEndTime = 0.8;
    bfEndTime = 0.4;

    beamSound = FlxG.sound.load(Paths.sound('aethos/laserbeam'));
    beamSound.volume = 5.0;

    chompSound = FlxG.sound.load(Paths.sound('aethos/chomp'));
}

var staticShader:CustomShader = new CustomShader("static");

var friends:FlxBackdrop;
var friendsShader:CustomShader = new CustomShader("box_blur");

function postCreate() {
    if (Options.gameplayShaders) setupShaderShit();
    sky.shader = staticShader;
    mistHandler();

    FlxG.camera.fade(FlxColor.BLACK, 0.001, false);
    camHUD.alpha = 0.001;
    defaultCamZoom = FlxG.camera.zoom = 2.0;

    camZoomingStrength = 0;
    camZooming = true;
    
    camFollow.setPosition(1900, 200);
    FlxG.camera.snapToTarget();
    FlxG.camera.followLerp = 0.1;

    for (strums in strumLines.members[0]) {
        strums.scrollSpeed = 6.7;
    }

    for (i in 1...strumLines.members[0].characters.length) {
        strumLines.members[0].characters[i].alpha = 0.001;
    }
    for (i in 1...strumLines.members[1].characters.length) {
        strumLines.members[1].characters[i].alpha = 0.001;
    }

    for (vignetteItems in [vignette1, vignette2, vignette3]) {
        vignetteItems.screenCenter();
        vignetteItems.camera = camHUD;
        vignetteItems.blend = BlendMode.MULTIPLY;

        remove(vignetteItems);
        insert(0, vignetteItems);
    }

    redVignette.frames = Paths.getSparrowAtlas(("vignette"));
    redVignette.animation.addByPrefix('idle', "vignette", 24);
    redVignette.animation.play('idle', true);
    redVignette.scale.set(1280/1920, 720/1080);

    redVignette.alpha = 0.001;
    redVignette.screenCenter();
    insert(2, redVignette);

    new FlxTimer().start(0.002, function(_) {
        redVignette.camera = camCinematics;
    });

    for (loganHeadItems in [loganhead, loganheadp1, loganeyes, loganheadIntro]) {
        remove(loganHeadItems);
    }

    insert(members.indexOf(house) - 1, loganhead);
    insert(members.indexOf(loganhead) + 1, loganheadp1);
    insert(members.indexOf(loganhead) + 2, loganeyes);
    insert(members.indexOf(loganhead) + 3, loganheadIntro);

    painting.camera = camHUD;
    painting.screenCenter();
    
    remove(painting);
    insert(0, painting);

    question.camera = camHUD;
    question.screenCenter();

    friends = new FlxBackdrop(Paths.image('stages/aethos/phase4/friends'), 0x01);

    friends.scale.set(0.8, 0.8);
    friends.setPosition(500, 300);

    friends.alpha = 0.001;
    friends.velocity.set(-4000, 0);

    insert(members.indexOf(grad) + 1, friends);

    if (Options.gameplayShaders) {
        friends.shader = friendsShader;
        friendsShader.hset("u_radius", 24);
        friendsShader.hset("u_horizontal", true);
    }
}

var pincushionShader:CustomShader = new CustomShader('pincushion');
var bloomShader:CustomShader = new CustomShader("bloom");
var blurShader:CustomShader = new CustomShader("blur");

var reverseRippleShader:CustomShader = new CustomShader("reverseRipple");
var rippleShader:CustomShader = new CustomShader("ripple");

var shakeShader:CustomShader = new CustomShader("shake");

// Web perf: mirror the values that make each camGame pass a pixel-exact no-op.
// The engine skips flagged passes instead of rendering full-screen copies.
var bloomOn:Bool = false;
var reverseRippleCooldown:Float = 1000000.0;
var rippleCooldown:Float = 1000000.0;
var motionBlurRadius:Int = 0;

function rippleIdle(time:Float, fade:Float, cooldown:Float):Bool {
    var cycle:Float = fade + cooldown;
    var t:Float = time - cycle * Math.floor(time / cycle);
    return t >= fade + 0.05;
}

function flagIdentity(shader:CustomShader, identity:Bool) {
    Reflect.setField(shader, "__webIdentity", identity);
}

function setupShaderShit() {
    charShaderShit();

    pincushionShader.hset('depth', -0.15);
    camGame.addShader(pincushionShader);

    bloomShader.brightness = 0.0;
    bloomShader.threshold = 0.0;
    bloomShader.directions = 0.0;
    bloomShader.quality = 0.0;
    bloomShader.size = 0.0;
    camGame.addShader(bloomShader);

    blurShader.directions = 16.0;
    blurShader.size = 0.0;
    blurShader.quality = 4;
    bgback1.shader = blurShader;

    motionBlurHandler();

    for (rippleShaders in [reverseRippleShader, rippleShader]) {
        camGame.addShader(reverseRippleShader);
        camGame.addShader(rippleShader);

        rippleShaders.rippleTime = 0.0;
        rippleShaders.fadeTime = 2.5;
        rippleShaders.cooldown = 1000000.0;
    }

    reverseRippleShader.fadeTime = 1.5;

    shakeShader.strength = 0;
	shakeShader.speed = 50;
	shakeShader.even = true;
	shakeShader.detail = 2.0;
	shakeShader.baseScale = 2;

    camGame.addShader(shakeShader);
}

var phase1Lighting = new CustomShader('RTXLighting');
var phase2Lighting = new CustomShader('RTXLighting');

function charShaderShit() {
    phase1Lighting.overlayColor = [0.0, 0.0, 0.0, 0.0];
    phase1Lighting.satinColor = [0.2, 0.0, 0.0, 0.0];
    phase1Lighting.innerShadowColor = [0.1, 0.05, 0.05, 1.0]; 

    phase1Lighting.innerShadowAngle = 0.0;
    phase1Lighting.innerShadowDistance = 1.0;
    phase1Lighting.layernumbers = 4.0;
    phase1Lighting.layerseparation = 1.0;
    phase1Lighting.brightness = 1.0;

    for (charItems in [strumLines.members[0].characters[0], strumLines.members[1].characters[0]]) {
        charItems.shader = phase1Lighting;
    }

    phase2Lighting.overlayColor = [0, 0, 0, 0.01];
    phase2Lighting.satinColor = [20, 0, 0, 0.03];
    phase2Lighting.innerShadowColor = [0.7, 0.3, 0.2, 0.3];

    phase2Lighting.innerShadowDistance = 40;
    phase2Lighting.innerShadowAngle = -2;
    phase2Lighting.layernumbers = 12.0;
    phase2Lighting.layerseparation = 1.0;

    for (charItems in [strumLines.members[0].characters[1], strumLines.members[1].characters[1], strumLines.members[1].characters[5], strumLines.members[1].characters[6]]) {
        charItems.shader = phase2Lighting;
    }
}

var motionBlurShader = new CustomShader("box_blur");

function motionBlurHandler() {
    motionBlurShader.hset("u_radius", 0);
    motionBlurShader.hset("u_horizontal", true);

    camGame.addShader(motionBlurShader);
}

var mistFront:FlxBackdrop;
var mistMid:FlxBackdrop;
var mistBack:FlxBackdrop;

function mistHandler() {
    mistFront = new FlxBackdrop(Paths.image('stages/aethos/phase2/mist/front'), 0x01);
    mistFront.scale.set(1.5, 1.5);
    mistFront.velocity.set(20, 0);
    add(mistFront);

    mistMid = new FlxBackdrop(Paths.image('stages/aethos/phase2/mist/mid'), 0x11);
    mistMid.velocity.set(40, 0);
    insert(members.indexOf(bg2front), mistMid);

    mistBack = new FlxBackdrop(Paths.image('stages/aethos/phase2/mist/back'), 0x11);
    mistBack.velocity.set(60, 0);
    insert(members.indexOf(bgback2), mistBack);

    for (mistItems in [mistFront, mistMid, mistBack]) {
        mistItems.blend = BlendMode.MULTIPLY;
        mistItems.scrollFactor.set(0.6, 1.0);
        mistItems.y = 750;
        mistItems.alpha = 0.001;
    }
    mistFront.y = 1250;
}

var zoomThingy:Bool = false;

function stepHit(curStep:Int) {
    if (zoomThingy) {
        if (curStep % 16 == 4 || curStep % 16 == 10 || curStep % 16 == 14) {
            FlxG.camera.shake(0.005, 0.1);

           executeEvent({name: "Add Camera Zoom", params: [0.03, 'camGame']});
           executeEvent({name: "Add Camera Zoom", params: [0.05, 'camHUD']});
        }
    }

    switch(curStep) {
        case 112:
            FlxG.camera.fade(0xFF000000, 20, true);
        case 148:
            FlxTween.num(defaultCamZoom, 0.95, 10, {ease: FlxEase.quadInOut}, function(val) defaultCamZoom = val);
        case 200:
            FlxTween.num(blurShader.size, 15.0, 9, {ease: FlxEase.quadInOut}, function(val) blurShader.size = val);
        case 321:
            FlxTween.cancelTweensOf(camFollow);
            FlxTween.tween(camFollow, {x: 755, y: 924.25}, 0.2, {ease: FlxEase.quintOut});
        case 354:
            FlxTween.tween(camHUD, {alpha: 1}, 1.5, {ease: FlxEase.quadInOut});
        case 380:
            zoomThingy = true;
        case 570:
            //camGame.zoom = defaultCamZoom = 0.1;
            zoomThingy = false;
        case 576:
            zoomThingy = true;
        case 768:
            zoomThingy = false;
            camZoomingInterval = 1;
            camZoomingStrength = 2;
        case 826:
            house.playAnim('cut');
        case 886:
            manualCam = true;
            camZoomingStrength = 0;

            FlxTween.tween(camFollow, {x: loganhead.getPosition().x, y: loganhead.getPosition().y + 280}, 1.4, {ease: FlxEase.quadIn});
        case 896:
            loganhead.alpha = 0.001;
            loganeyes.alpha = 0.001;
            FlxTween.cancelTweensOf(camFollow);
            FlxG.camera.follow(loganhead, FlxCameraFollowStyle.LOCKON, 0.02);
            FlxTween.tween(loganhead, {x: 2800}, 2.5, {ease: FlxEase.backInOut});
            FlxTween.tween(loganhead, {y: 600}, 1, {ease: FlxEase.quadInOut, onComplete: function() {
                for (loganHeadItems in [loganhead, loganheadIntro, loganheadp1, loganeyes]) {
                    remove(loganHeadItems);
                }
                insert(members.indexOf(house) + 1, loganhead);
                insert(members.indexOf(loganhead) + 1, loganheadp1);
                insert(members.indexOf(loganheadp1) + 2, loganeyes);
                insert(members.indexOf(loganheadp1) + 3, loganheadIntro);
                loganhead.alpha = 0.001;
                loganeyes.alpha = 0.001;
                FlxTween.tween(loganhead, {y: 1150}, 1.5, {ease: FlxEase.sineInOut, onComplete: function() {
                    loganeyes.alpha = 1.0;
                    loganheadIntro.alpha = 0.001;
                    manualCam = false;

                    FlxTween.tween(loganhead, {x: loganhead.x - 20}, 2.5, {ease: FlxEase.quadInOut, type: FlxTweenType.PINGPONG});
                    FlxTween.tween(loganhead, {y: loganhead.y - 50}, 1.5, {ease: FlxEase.quadInOut, type: FlxTweenType.PINGPONG});
                }});
            }});

            FlxTween.tween(loganhead.scale, {x: 1.2, y: 1.2}, 2.5, {ease: FlxEase.quintInOut});
        case 928:
            zoomThingy = true;
        case 1136:
            zoomThingy = false;
        case 1152:
            zoomThingy = true;
            // have something happen here
        case 1264:
            manualCam = true;
            zoomThingy = false;

            FlxG.camera.follow(camFollow, FlxCameraFollowStyle.LOCKON, 0.1);
            FlxTween.tween(camFollow, {x: dad.getCameraPosition().x, y: dad.getCameraPosition().y}, 1.1, {ease: FlxEase.quadInOut});
        case 1280:
            zoomThingy = true;
            manualCam = false;
        case 1408:
            zoomThingy = false;
        case 1536:
            camZoomingInterval = 4;
            camZoomingStrength = 2;
        case 1652:
            reverseRippleShader.cooldown = reverseRippleCooldown = 0.5;
        case 1664:
            holdShitEnabled = true;
            manualCam = false;
            camZoomingInterval = 2;

            FlxG.camera.followLerp = 0.2;
            
            for (charItems in [strumLines.members[0].characters[0], strumLines.members[1].characters[0]]) {
                charItems.alpha = 0.001;
            }
            for (charItems in [strumLines.members[0].characters[1], strumLines.members[1].characters[1]]) {
                charItems.alpha = 1;
            }

            strumLines.members[1].characters[1].cameraOffset.x -= 600;

            iconP2.setIcon("jerryp2");
            iconP1.setIcon("marvinp2");

            if (Options.colorHealthBar) {
                healthBar.createFilledBar(0xFFD8A900, 0xFF974142);
                healthBar.updateBar();
            }

            bloomShader.brightness = 0.5;
            bloomShader.threshold = 0.01;
            bloomShader.directions = 10;
            bloomShader.quality = 10;
            bloomShader.size = 30.0;
            bloomOn = true;

            for (phase1 in [bgback1, bg1front, house, dancingLogan, loganheadIntro, loganheadp1]) {
                phase1.alpha = 0.001;
            }
            for (phase2 in [bgback2, bg2front, house2, loganeyes, loganhead]) {
                phase2.alpha = 1;
            }

            for (mistItems in [mistFront, mistMid, mistBack]) {
                mistItems.alpha = 0.5;
            }

            remove(loganhead);
            insert(members.indexOf(house2) + 1, loganhead);

            remove(loganeyes);
            insert(members.indexOf(loganhead) + 1, loganeyes);

            vignette1.alpha = 0.6;

            reverseRippleShader.cooldown = reverseRippleCooldown = 1000000.0;
            rippleShader.cooldown = rippleCooldown = 0.0;

            curGameOverSong = "p2death";
            curDeathSprite = "marvinp2";
            curLossSFX = "stab";
        case 1688:
            rippleShader.cooldown = rippleCooldown = 1000000.0;
        case 1904:
            zoomThingy = false;
            FlxTween.tween(black, {alpha: 1}, 0.5);
            FlxTween.tween(strumLines.members[0].characters[1], {alpha: 0.001}, 0.5);
            camZoomingStrength = 0;
        case 1908:
            beamSound.play();
        case 1910:
            strumLines.members[1].characters[1].alpha = 0.001;
            strumLines.members[1].characters[5].alpha = 1;
        case 1912:
            beam.alpha = 1.0;
            beam.playAnim('beam');
        case 1914:
            chompSound.play();
            FlxTween.tween(blooud, {alpha: 1, 'scale.x': 1, 'scale.y': 1}, 20);
        case 1920:
            redVignette.alpha = 1;
            zoomThingy = lerpShit = blurEnabled = true;
            black.alpha = 0;
            
            strumLines.members[0].characters[1].alpha = 1.0;
            strumLines.members[1].characters[5].alpha = 0.001;
            strumLines.members[1].characters[6].alpha = 1.0;
        case 2106:
            zoomThingy = false;
        case 2112:
            zoomThingy = true;
        case 2176:
            zoomThingy = lerpShit = blurEnabled = false;
            FlxG.camera.followLerp = 0.1;

            for (phase2 in [sky, bgback2, bg2front, house2, loganhead, mistFront, mistMid, mistBack, beam]) {
                FlxTween.tween(phase2.colorTransform, {redMultiplier: 0, greenMultiplier: 0, blueMultiplier: 0, redOffset: 0, greenOffset: 0, blueOffset: 0}, 1);
            }

            for (charItems in [strumLines.members[1].characters[1], strumLines.members[0].characters[1]]) {
                FlxTween.num(1, 0, 1.5, {ease: FlxEase.quadInOut}, function(val) {
                phase2Lighting.satinColor = [20 * val, 0, 0, 0.03 * val];
                phase2Lighting.innerShadowColor = [0.7 * val, 0.3 * val, 0.2 * val, 0.3 * val];
            });
        }
        case 2180:
            FlxTween.tween(camHUD, {alpha: 0.001}, 1, {ease: FlxEase.quadOut});
            FlxTween.tween(redVignette, {alpha: 0.001}, 1, {ease: FlxEase.quadOut});
        case 2192:
            strumLines.members[0].exists = false;
        case 2200: 
            camGame.alpha = 0.001;

            for (phase2 in [sky, bgback2, bg2front, blooud, house2, loganhead, mistFront, mistMid, mistBack, beam]) {
                phase2.alpha = 0;
            }
        case 2202:
            for (charItems in [strumLines.members[0].characters[1],strumLines.members[1].characters[1],strumLines.members[1].characters[6]]) {
                charItems.alpha = 0.001;
            }

            camZoomingStrength = 2;
            phase2Ended = true;
        case 2208:
            holdShitEnabled = false;
        case 2448:
            for (camItems in [camGame, camHUD]) {
                FlxTween.tween(camItems, {alpha: 1.0}, 0.8, {ease: FlxEase.quadInOut});
            }

            for (opponentStrum in strumLines.members[0].members) {
                opponentStrum.alpha = 0;
            }

            vignette2.alpha = 0.6;

            for (hudItems in [accuracyTxt, missesTxt, scoreTxt, healthBar, newHealthBarBG, iconP1, iconP2]) {
                hudItems.alpha = 0.001;
            }
        case 2470:
            FlxTween.tween(redVignette, {alpha: 1.0}, 5.0);
            
            strumLines.members[1].characters[2].screenCenter();
            strumLines.members[1].characters[2].y -= 30;
            strumLines.members[1].characters[2].alpha = 1;
            strumLines.members[1].characters[2].scale.set(0.5, 0.5);

            FlxTween.tween(strumLines.members[1].characters[2], {
                x: strumLines.members[1].characters[2].x + 15,
                y: strumLines.members[1].characters[2].y + 80,
                angle: -3}, 10.6, {ease: FlxEase.quintIn}
            );
            FlxTween.tween(strumLines.members[1].characters[2].scale, {x: 0.95, y: 0.95}, 10.4, {ease: FlxEase.quartIn});
        case 2592:
            strumLines.members[1].characters[2].alpha = 0.001;

            strumLines.members[1].characters[3].screenCenter();
            strumLines.members[1].characters[3].x += 17;
            strumLines.members[1].characters[3].y -= 95;
            strumLines.members[1].characters[3].alpha = 1;
            strumLines.members[1].characters[3].scale.set(1.2, 1.2);
            strumLines.members[1].characters[3].angle = -12;

            FlxTween.tween(strumLines.members[1].characters[3], {
                x: strumLines.members[1].characters[3].x - 5,
                y: strumLines.members[1].characters[3].y - 5,
                angle: -18}, 5.5, {ease: FlxEase.quadInOut}
            );

            camZoomingInterval = 1;
        case 2656:
            strumLines.members[1].characters[3].alpha = 0.001;

            finalshowdown.alpha = my.alpha = 1.0;
            finalshowdown.playAnim("showdown");
            finalshowdown.camera = camBrain;
            
            finalshowdown.setGraphicSize(FlxG.width * 1.05, FlxG.height * 1.05);
            finalshowdown.screenCenter();

            remove(finalshowdown);
            insert(members.indexOf(strumLines.members[1].characters[3]) + 3, finalshowdown);

            for (showdownTxtItems in [my, finale, show, down]) {
                showdownTxtItems.camera = camBrain;
                showdownTxtItems.screenCenter();

                remove(showdownTxtItems);
                insert(members.indexOf(finalshowdown) + 1, showdownTxtItems);
            }
        case 2672:
            finale.alpha = 1;
        case 2688:
            show.alpha = 1;
        case 2704:
            FlxTween.tween(camBrain, {zoom: camBrain.zoom *2}, 1.9, {ease: FlxEase.quartIn});            
            down.alpha = 1;
        case 2720:
            redVignette.alpha = 0.001;

            for (showdownItems in [finalshowdown, my, finale, show, down]) {
                showdownItems.alpha = 0.001;
            }

            for(strums in strumLines) {
                strums.forEach(function(strum) {
                    strum.alpha = 0.001;
                });
            }

            for (opponentStrum in strumLines.members[0].members) {
                opponentStrum.alpha = 0.001;
            }
			if (strumLines.members[0].notes != null) {
				for (note in strumLines.members[0].notes.members) {
					if (note != null)
						note.alpha = 0.001;
				}
			}
            
            strumLines.members[1].characters[2].setPosition(3110, 1250);
            strumLines.members[1].characters[2].setPosition(3090, 1250);

            camZoomingInterval = 2;

            painting.alpha = 1;
            FlxTween.tween(painting, {alpha: 0, angle: 10}, 45, {ease: FlxEase.quadInOut});
            FlxTween.tween(painting.scale, {x: 0.1, y: 0.1}, 45, {ease: FlxEase.quadInOut});
        case 2722:
            camZoomingStrength = 0;
        case 3292:
            painting.animation.play('breakdown', true);
            FlxTween.tween(painting, {alpha: 1, angle: 0}, 0.4, {ease: FlxEase.quadInOut});
            FlxTween.tween(painting.scale, {x: 1, y: 1}, 0.4, {ease: FlxEase.quadInOut});
        case 3305:
            FlxTween.num(0, 0.015, 0.4, {ease: FlxEase.quadInOut}, camHUD.shake);       
         case 3312:
            redVignette.alpha = 1;
            bf.cameraOffset.x = 2000;
            
            dad.cameraOffset.x = 0;
            bf.cameraOffset.y -= 1400;
            dad.cameraOffset.y -= 1480;
            vignette3.alpha = 0.6;

            for(strums in strumLines) {
                strums.forEach(function(strum) {
                    strum.alpha = 1.0;
                });
            }

            for (opponentStrum in strumLines.members[0].members) {
                opponentStrum.alpha = 0.001;
            }
			if (strumLines.members[0].notes != null) {
				for (note in strumLines.members[0].notes.members) {
					if (note != null)
						note.alpha = 0.001;
				}
			}

            for (phase4Items in [grad, grad2, eightball, friends]) {
                phase4Items.alpha = 1;
            }
            painting.alpha = 0;

            iconP2.setIcon("jerryp4");
            iconP1.setIcon("marvinp4");

            strumLines.members[0].characters[2].x =40;
            strumLines.members[0].characters[2].y = 500;
            strumLines.members[0].characters[2].alpha = 1;

            strumLines.members[1].characters[4].alpha = 1;
            strumLines.members[1].characters[4].y = strumLines.members[1].characters[4].y - 50;
        case 3567:
            camCinematics.fade(FlxColor.BLACK, 2, false);
        case 3605:
            camZoomingStrength = 0;

            vignette3.alpha = redVignette.alpha = 0.001;
            camCinematics.fade(FlxColor.BLACK, 0.001, true);
            camGame.alpha = 0.001;
            question.alpha = 1;
            FlxTween.tween(question, {alpha: 0}, 10, {ease: FlxEase.quadInOut});
            for (hudItems in [accuracyTxt, missesTxt, scoreTxt, healthBar, newHealthBarBG, iconP1, iconP2]) {
                hudItems.alpha = 0;
            }

            for(strums in strumLines) {
                strums.forEach(function(strum) {
                    strum.alpha = 0;
                });
            }
    }
}

function postUpdate(elapsed:Float) {
    staticShader.hset('iTime', Conductor.songPosition / 100000);
    shakeShader.hset('time', Conductor.songPosition / 100000);
    
    for (rippleShaders in [reverseRippleShader, rippleShader]) {
        rippleShaders.hset('iTime', Conductor.songPosition / 1000);
    }

    if (Options.gameplayShaders) {
        var songTime:Float = Conductor.songPosition / 1000;
        flagIdentity(bloomShader, !bloomOn);
        flagIdentity(reverseRippleShader, rippleIdle(songTime, 1.5, reverseRippleCooldown));
        flagIdentity(rippleShader, rippleIdle(songTime, 2.5, rippleCooldown));
        flagIdentity(shakeShader, !phase2Ended);
        flagIdentity(motionBlurShader, motionBlurRadius <= 0);
    }

    var eyeX:Float = loganhead.alpha == 1 ? loganhead.x + 70 : loganhead.x + 44;
    var eyeY:Float = loganhead.alpha == 1 ? loganhead.y + 158 : loganhead.y + 143;

    if (loganeyes.x != eyeX || loganeyes.y != eyeY) {
        loganeyes.setPosition(eyeX, eyeY);
    }

    if (loganhead.alpha != 1) {
        loganeyes.scale.set(loganhead.scale.x * 1.1, loganhead.scale.y);
        loganeyes.angle = -2;
    } else if (loganeyes.scale.x != loganhead.scale.x || loganeyes.scale.y != loganhead.scale.y) {
        loganeyes.scale.set(loganhead.scale.x, loganhead.scale.y);
    }

    if (loganhead.alpha == 1) {
        loganeyes.angle = 0;
    }

    if (loganheadp1.angle != loganhead.angle) {
        loganheadp1.angle = loganhead.angle;
        loganeyes.angle = loganhead.angle;
    }
    if (loganheadIntro.angle != loganhead.angle) {
        loganheadIntro.angle = loganhead.angle;
    }

    if (loganheadp1.x != loganhead.x - 457 || loganheadp1.y != loganhead.y - 233) {
        loganheadp1.setPosition(
            loganhead.x - 457,
            loganhead.y - 233
        );
    }
    if (loganheadIntro.x != loganhead.x - 457 || loganheadIntro.y != loganhead.y - 233) {
        loganheadIntro.setPosition(
            loganhead.x - 457,
            loganhead.y - 233
        );
    }

    if (loganheadp1.scale.x != loganhead.scale.x * 0.8666667 || loganheadp1.scale.y != loganhead.scale.y * 0.8666667) {
        loganheadp1.scale.set(
            loganhead.scale.x * 0.8666667,
            loganhead.scale.y * 0.8666667
        );
    }
    if (loganheadIntro.scale.x != loganhead.scale.x * 0.8666667 || loganheadIntro.scale.y != loganhead.scale.y * 0.8666667) {
        loganheadIntro.scale.set(
            loganhead.scale.x * 0.8666667,
            loganhead.scale.y * 0.8666667
        );
    }

    if (phase2Ended && shakeShader.strength > 0.0) shakeShader.strength = FlxMath.lerp(shakeShader.strength, 0.0, 0.5);
}

var manualCam:Bool = false;

function onCameraMove(e) {
    if (manualCam) e.cancel();
}

var lerpShit:Bool = false;
var blurEnabled:Bool = false;

function onEvent(e) {
    if (e.event.name != 'Camera Movement') return;

    new FlxTimer().start(0.01, (_) -> {
        switch(curCameraTarget) {
            case 0: // dad
                if (lerpShit) FlxG.camera.followLerp = 0.3;
            case 1: // bf
                if (lerpShit) FlxG.camera.followLerp = 0.15;
        }
    });

    if (e.event.params[4] != 'InOut' && blurEnabled) {
        FlxTween.num(0, 48, 0.25, {ease: FlxEase.quadInOut}, function(num) {
            motionBlurRadius = Std.int(num > 24 ? 48 - num : num);
            motionBlurShader.hset("u_radius", motionBlurRadius);
        });
    }
}

var curGameOverSong:String = "p1death";
var curDeathSprite:String = "marvinp1";
var curLossSFX:String = "pop";

function onGameOver(event:GameOverEvent) {
    if(controls.RESET) event.cancel();

    if (phase2Ended) {
        event.cancel();
        MusicBeatState.skipTransIn = MusicBeatState.skipTransOut = true;
        FlxG.switchState(new ModState("PostPhase2GameOver"));
    }

    event.gameOverSong = 'aethos/${curGameOverSong}';
    event.deathCharID = curDeathSprite;
	event.lossSFX = 'aethos/death/${curLossSFX}';
    event.retrySFX = 'aethos/death/retry';
}

function onDadHit() {
    if (phase2Ended) camGame.shake(0.01, 0.1);
}

function onSongEnd(e) {
    if (FlxG.save.data.seenAethosCredits == true) return;
    e.cancel();

    endingSong = true;
	canPause = false;

    for (strumLine in strumLines.members) strumLine.vocals.stop();
	inst.stop();
	vocals.stop();

    if (validScore) {
		FunkinSave.setSongHighscore(PlayState.SONG.meta.name, PlayState.difficulty, PlayState.variation, {
			score: songScore,
			misses: misses,
			accuracy: accuracy,
			hits: [],
			date: (new Date()).toString()
		}, []);
	}

    FlxG.mouse.visible = false;
    FlxG.save.data.seenAethosCredits = true;

    forceTrans = false;
    MusicBeatTransition.script = "data/transitions/transMain.hx";
    
    MusicBeatState.skipTransIn = MusicBeatState.skipTransOut = true;
    FlxG.switchState(new CreditsMain());
}