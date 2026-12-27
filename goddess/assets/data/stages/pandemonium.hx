import funkin.backend.system.framerate.Framerate;

var lucesitas = 1;
var funkinModchart = null;
var iTime:Array<Float> = [];
var time:Float = 0;
var camFx:Array<CustomShader> = [];

if (Options.gameplayShaders) {
    importScript("data/scripts/dust-shader");
}

function create() {

    bgCam = new FlxCamera();
    bgCam.bgColor = 0x00000000;
    bgCam.filters = [];

    femmeNoteCam = new FlxCamera();
    femmeNoteCam.bgColor = 0x00000000;
    femmeNoteCam.filters = [];
    femmeNoteCam.alpha = 0.6;

    camGame.bgColor = 0x00000000;

    FlxG.cameras.remove(camGame, false);
    FlxG.cameras.remove(camHUD, false);
    FlxG.cameras.add(bgCam, false);
    FlxG.cameras.add(femmeNoteCam, false);
    FlxG.cameras.add(camGame, true);
    FlxG.cameras.add(camHUD, false);

    whitebg = new FunkinSprite(-25, -25).makeSolid(1, 1, 0xFFFFFFFF);
    whitebg.scrollFactor.set(0, 0);
    whitebg.zoomFactor = 0;
	insert(0, whitebg);
    whitebg.color = 0xFFFFFFFF;

    whitebg.scale.set(camGame.width + 50, camGame.height + 50);
    whitebg.updateHitbox();
}

function postCreate() {
    Framerate.debugMode = 0; //if you went inside options and it enabled itself again, ahh it ruins the vibe so i'm taking it out -Liru

    var managerClass = Type.resolveClass("modchart.Manager");

    funkinModchart = Type.createInstance(managerClass, []);
    PlayState.instance.add(funkinModchart);

    bf.alpha = 0;
    bf.cameraOffset.x -= 185;
    bf.cameraOffset.y -= 450;
    table.origin.set(1919, 44);
    shadow.camera = camHUD;

    light01.blend = BlendMode.SCREEN;
    light01.alpha = 0.5;
    light02.blend = BlendMode.ADD;
    light02.alpha = 0.5;

    overlay.blend = BlendMode.ADD;

    objects1.alpha = 1;
    objects2.alpha = 1;

    camHUD.alpha = 1;

    executeEvent({
        name: "Cinematic Bars",
        time: 0,
        params: [false, 1.1, 4, "linear", "In", "camHUD2"]
    });

    if (Options.gameplayShaders) {
        warp1 = new CustomShader("warp");
        warp1.distortion = 0.75;

        radial = new CustomShader("radial");
        radial.center = [0.5, 0.5];
        radial.blur = 0.015;

        snowSpeed = 0.75;
        snowShader.BRIGHT = 1.1;
        snowShader2.BRIGHT = 1.5;
        for (snow in [snowShader, snowShader2]) {
            snow.snowMeltRect = [-700, 800, 1500, 100];
            snow.STARTING_LAYERS = 1;
            snow.LAYERS = 4;
            snow.flipY = false;
        }

        bloomsito = new CustomShader("bloom");
        bloomsito.size = 0;
        bloomsito.brightness = 1;
        bloomsito.directions = 8; 
        bloomsito.quality = 4;
        FlxG.game.addShader(bloomsito);

        drunken = new CustomShader("heatwave");
		drunken.data.time.value = iTime;
		drunken.speed = 2;
		drunken.even = true;
		drunken.strength = 0;
        FlxG.game.addShader(drunken);
    }

    //color changing shaders don't make lag so i let them stay, they cool
    darkenShader = new CustomShader('darkenbutlights');
    darkenShader.tint = [0.042, 0.032, 0.15, 0.9];
    darkenShader.threshold = 0.105;
    darkenShader.gradientY = 0.5;
    darkenShader.gradientHeight = 0.125;
    darkenShader.strength = 0.6;
    if (Options.gameplayShaders) {
        // web port: warp, radial, both snows and darkenbutlights run as one pass per camera
        for (i => cam in [camGame, bgCam, femmeNoteCam]) {
            var fx = new CustomShader("pandemoniumcam");
            fx.distortion = i == 1 ? 0 : 0.75;
            fx.blur = 0.015;
            fx.strength = 0.6;
            fx.snowy = i == 0 ? 1 : 0;
            fx.res = [FlxG.width, FlxG.height];
            fx.time = 0; fx.snowOpacity = 1; fx.cameraZoom = 1; fx.cameraPosition = [0, 0];
            cam.addShader(fx);
            camFx.push(fx);
        }
    } else {
        camGame.addShader(darkenShader);
        bgCam.addShader(darkenShader);
        femmeNoteCam.addShader(darkenShader);
    }

    FlxTween.tween(light02, {alpha: 0}, Conductor.stepCrochet * 0.001 * 16, {type: 4, ease: FlxEase.smoothStepInOut});
    FlxTween.tween(light01, {alpha: 0}, Conductor.stepCrochet * 0.001 * 32, {type: 4, ease: FlxEase.smoothStepInOut});
    FlxTween.tween(overlay, {alpha: 0.25}, Conductor.stepCrochet * 0.001 * 16, {type: 4, ease: FlxEase.smoothStepInOut});

    FlxTween.tween(shadow, {alpha: 0.5}, Conductor.stepCrochet * 0.001 * 32, {type: 4, ease: FlxEase.smoothStepInOut});

    for (hello in [strumLines.members[0], strumLines.members[0].notes]){
        for (hi in hello){
            hi.alpha = 0;
            hi.camera = femmeNoteCam;
            hi.scrollFactor.set(0.8,0.8);
            hi.x += 320;
        }
    }

    for (hello in [strumLines.members[1], strumLines.members[1].notes]){
        for (hi in hello) hi.alpha = 0;
    }

    for (hi in [healthframe, healthfill, iconP1, iconP2]){
        hi.alpha = 0;
    }

    for (bye in [scoreTxt, missesTxt, accuracyTxt]){
        bye.alpha = 0;
    }

    for (killingmyselfrn in [bottlerack, whitebg, light01,light02]){
        killingmyselfrn.camera = bgCam;
    }

    funkinModchart.addModifier("boost");
    funkinModchart.addModifier("drunk");

    funkinModchart.ease("boost", 0, 4, 0, FlxEase.sineInOut, 0);
    funkinModchart.ease("wave", 0, 4, 0, FlxEase.sineInOut, 0);
    funkinModchart.ease("drunk", 0, 4, 0.3, FlxEase.sineInOut, 0);
    funkinModchart.ease("drunkZ", 0, 4, -0.3, FlxEase.sineInOut, 0);
    funkinModchart.set("reverse", 0, Options.downscroll ? 1 : 0, 0);
    funkinModchart.ease("brake", 0, 4, 2, FlxEase.sineInOut, 0);
}

function stepHit(step:Int) {

    if (lucesitas == 1 && step % 16 == 0) {
        whitebg.alpha = 1;
        FlxTween.tween(whitebg, {alpha: 0}, Conductor.stepCrochet * 0.001 * 15, {ease: FlxEase.cubeOut});

        if (Options.gameplayShaders){
            bloomsito.size = 4;
            bloomsito.brightness = 2;
            FlxTween.tween(bloomsito, {size: 1}, Conductor.stepCrochet * 0.001 * 15, {ease: FlxEase.quartOut});
            FlxTween.tween(bloomsito, {brightness: 1}, Conductor.stepCrochet * 0.001 * 15, {ease: FlxEase.quartOut});
        }
    }
    if (lucesitas == 2 && step % 8 == 0) {
        whitebg.alpha = 1;
        FlxTween.tween(whitebg, {alpha: 0}, Conductor.stepCrochet * 0.001 * 7, {ease: FlxEase.cubeOut});

        if (Options.gameplayShaders){
            bloomsito.size = 4;
            bloomsito.brightness = 2;
            FlxTween.tween(bloomsito, {size: 1}, Conductor.stepCrochet * 0.001 * 7, {ease: FlxEase.quartOut});
            FlxTween.tween(bloomsito, {brightness: 1}, Conductor.stepCrochet * 0.001 * 7, {ease: FlxEase.quartOut});
        }
    }
    if (lucesitas == 3 && step % 4 == 0) {
        whitebg.alpha = 1;
        FlxTween.tween(whitebg, {alpha: 0}, Conductor.stepCrochet * 0.001 * 3, {ease: FlxEase.cubeOut});

        if (Options.gameplayShaders){
            bloomsito.size = 8;
            bloomsito.brightness = 4;
            FlxTween.tween(bloomsito, {size: 1}, Conductor.stepCrochet * 0.001 * 3, {ease: FlxEase.quartOut});
            FlxTween.tween(bloomsito, {brightness: 1}, Conductor.stepCrochet * 0.001 * 3, {ease: FlxEase.quartOut});
        }
    }

    switch (step) {
        case 191:
            lucesitas = 2;

        case 120:
            for (hello in [strumLines.members[1], strumLines.members[1].notes]){
                for (hi in hello) FlxTween.tween(hi, {alpha: 1}, Conductor.stepCrochet * 0.001 * 16, {ease: FlxEase.cubeOut});
            }

        case 184:
            for (hello in [strumLines.members[1], strumLines.members[1].notes]){
                for (hi in hello) FlxTween.tween(hi, {alpha: 0}, Conductor.stepCrochet * 0.001 * 3, {ease: FlxEase.quintIn});
            }            

        case 192:
            for (hello in [strumLines.members[0], strumLines.members[0].notes]){
                for (hi in hello) hi.alpha = 1;
            }

            for (hello in [strumLines.members[1], strumLines.members[1].notes]){
                for (hi in hello) hi.alpha = 1;
            }

            for (hi in [healthframe, healthfill, iconP1, iconP2]){
                hi.alpha = 1;
            }

            for (bye in [scoreTxt, missesTxt, accuracyTxt]){
                bye.alpha = 1;
            }
        
        case 831:
            lucesitas = 3;

        case 832:
            funkinModchart.ease("brake", 0, 4, 0.2, FlxEase.sineInOut, 0);
            funkinModchart.ease("wave", 0, 4, -0.74, FlxEase.sineInOut, 0);
            funkinModchart.ease("drunk", 0, 4, 0.3, FlxEase.sineInOut, 0);
            funkinModchart.ease("drunkZ", 0, 4, -0.3, FlxEase.sineInOut, 0);
            funkinModchart.ease("boost", 0, 4, -5.5, FlxEase.sineInOut, 0);

            funkinModchart.ease("boost", 0, 4, 0.5, FlxEase.sineInOut, 1);
            funkinModchart.ease("brake", 0, 4, 0.2, FlxEase.sineInOut, 1);
            funkinModchart.ease("wave", 0, 4, -1, FlxEase.sineInOut, 1);
            funkinModchart.ease("drunk", 0, 4, 0.3, FlxEase.sineInOut, 1);
            funkinModchart.ease("drunkZ", 0, 4, -0.3, FlxEase.sineInOut, 1);

            if (Options.gameplayShaders){
                snowSpeed = 2;
            }

            FlxTween.tween(iconP2, {angle: 360 * 100}, Conductor.stepCrochet * 0.001 * 1000, {type: 4, ease: FlxEase.smoothStepInOut});
        
        case 1087:
            lucesitas = 1;

        case 1103:
            lucesitas = 3;

        case 1104:
            if (Options.gameplayShaders){
                drunken.strength = 0.125;
                for (i in [0, 2]) camFx[i].distortion = 2.0;
            }

        case 1231:
            lucesitas = 1;
        
        case 1232:
        for (hello in [strumLines.members[0], strumLines.members[0].notes]){
            for (bru in hello) FlxTween.tween(bru, {alpha: 0}, Conductor.stepCrochet * 0.001 * 30, {ease: FlxEase.quintOut});
        }

        for (hello in [strumLines.members[1], strumLines.members[1].notes]){
            for (bru in hello) FlxTween.tween(bru, {alpha: 0}, Conductor.stepCrochet * 0.001 * 30, {ease: FlxEase.quintOut});
        }

        for (hi in [healthframe, healthfill, iconP1, iconP2]){
            FlxTween.tween(hi, {alpha: 0}, Conductor.stepCrochet * 0.001 * 30, {ease: FlxEase.quintOut});
        }

        for (bye in [scoreTxt, missesTxt, accuracyTxt]){
            FlxTween.tween(bye, {alpha: 0}, Conductor.stepCrochet * 0.001 * 30, {ease: FlxEase.quintOut});
        }
    }
}

function update(elapsed:Float){
    table.skew.x = -(camGame.scroll.x / 16) + 10;
    table.scale.y = 0.4 - (camGame.scroll.y / 440);
}

function postUpdate(elapsed:Float){
    if (Options.gameplayShaders){
        for(snow in [snowShader, snowShader2]) {
            snow.cameraPosition = [FlxG.camera.scroll.x * .4, FlxG.camera.scroll.y * .4];
        }
        var fx = camFx[0];
        fx.time = snowShader.time;
        fx.snowOpacity = snowAlpha;
        fx.cameraZoom = FlxG.camera.zoom;
        fx.cameraPosition = [FlxG.camera.scroll.x * .4, FlxG.camera.scroll.y * .4];
        iTime[0] = time += elapsed;
    }
}

function draw(event) {
    for (cam in [bgCam]) {
        cam.scroll.copyFrom(camGame.scroll);
        cam.zoom = camGame.zoom;
        cam.angle = camGame.angle;
    }
    
    femmeNoteCam.scroll.set(camGame.scroll.x / 3, camGame.scroll.y / 3);
    femmeNoteCam.zoom = camGame.zoom * 3;
    femmeNoteCam.angle = camGame.angle;
}

function onDadHit(event) {
    if (health > 0.20) health -= 0.015;
}

function onSongEnd() {
    if (!PlayState.chartingMode) playCutscenes = true;
}
