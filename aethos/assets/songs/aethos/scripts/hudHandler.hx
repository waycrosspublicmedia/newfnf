var updateIconPositionsBackup:Dynamic;
static var newHealthBarBG:FunkinSprite;

function postCreate() {
    accuracyTxt.alpha = 0.001;
    missesTxt.alpha = 0.001;

    updateIconPositionsBackup = updateIconPositions;

    newHealthBarBG = new FunkinSprite(0, healthBar.y - 105, Paths.image("game/hud/newHealthBar"));
    newHealthBarBG.alpha = 0.001;
    newHealthBarBG.camera = camHUD;
    newHealthBarBG.screenCenter(FlxAxes.X);
    newHealthBarBG.setGraphicSize(Std.int(newHealthBarBG.width * 0.6));

    if (downscroll) {
        newHealthBarBG.flipY = true;
        newHealthBarBG.y += 15;

        for (textItems in [accuracyTxt, missesTxt, scoreTxt]) {
            textItems.y -= 60;
        }
    } else {
        for (textItems in [accuracyTxt, missesTxt, scoreTxt]) {
            textItems.y -= 65;
        }
    }

    insert(members.indexOf(healthBarBG) - 3, newHealthBarBG);
    if (Options.gameplayShaders) motionBlurHandler();
}

var iconBlurShader = new CustomShader("box_blur");

function motionBlurHandler() {
    iconBlurShader.hset("u_radius", 0);
    iconBlurShader.hset("u_horizontal", true);

    for (icons in [iconP1, iconP2]) {
        icons.shader = iconBlurShader;
    }
}

function postUpdate() {
    if (!phase2) return;
    
    if(health <= 0.4) {
		iconP1.setPosition(FlxG.random.float(1042, 1048), FlxG.random.float(537, 543));
        iconP2.setPosition(60, 540);
	}
    else if(health >= 1.6) {
		iconP2.setPosition(FlxG.random.float(42, 48), FlxG.random.float(537, 543));
        iconP1.setPosition(1042, 540);
	}
    else {
        iconP1.setPosition(1042, 540);
        iconP2.setPosition(60, 540);
    }
}

var phase2:Bool = false;

function beatHit(beat:Int) {
    if (beat < 416) return;

    for (icons in [iconP1, iconP2]) {
        icons.setGraphicSize(Std.int(icons.width * 0.83));
        FlxTween.tween(icons.scale, {x: 0.8, y: 0.8}, Conductor.crochet / 1500, {ease: FlxEase.cubeOut});
    }

    if (beat == 416) {
        doIconBop = false;

        cinematicBars(true, 0.001, 12);

        accuracyTxt.alpha = 1.0;
        missesTxt.alpha = 1.0;

        remove(healthBarBG);
        insert(members.indexOf(newHealthBarBG), healthBarBG);

        healthBarBG.alpha = 0.001;
        newHealthBarBG.alpha = 1.0;

        remove(healthBar);
        insert(members.indexOf(newHealthBarBG) - 1, healthBar);

        healthBar.y -= 3;
        healthBar.setGraphicSize(Std.int(healthBar.width * 1.52));
        if (downscroll) healthBar.y += 15;

        if (health > 1.0) {
            FlxTween.num(health, 1.0, 0.8, {ease: FlxEase.quadOut}, function(num) {
                health = num;
            });
        }

        updateIconPositions = null;
        for (icons in [iconP1, iconP2]) {
            remove(icons);
            insert(members.indexOf(newHealthBarBG) + 1, icons);

            icons.setGraphicSize(Std.int(icons.width * 0.8));
        }
        
        FlxTween.tween(iconP1, {x: 1042, y: 540}, 1.0, {ease: FlxEase.quintOut});
        FlxTween.tween(iconP2, {x: 60, y: 540}, 1.0, {ease: FlxEase.quintOut, onComplete: function() {
            updateIconPositions = updateIconPositionsBackup;
            phase2 = true;
        }});

        FlxTween.num(0, 48, 0.4, {ease: FlxEase.quadInOut}, function(num) {
            iconBlurShader.hset("u_radius", Std.int(num > 24 ? 48 - num : num));
        });

        for (txtItems in [accuracyTxt, missesTxt, scoreTxt]) {
            remove(txtItems);
            insert(members.indexOf(newHealthBarBG) + 1, txtItems);

            txtItems.font = Paths.font('arial_black.ttf');
        }

        FlxTween.tween(accuracyTxt, {x: accuracyTxt.x - 100}, 2.0, {ease: FlxEase.quintOut});
        FlxTween.tween(scoreTxt, {x: scoreTxt.x + 100}, 2.0, {ease: FlxEase.quintOut});
    }
}