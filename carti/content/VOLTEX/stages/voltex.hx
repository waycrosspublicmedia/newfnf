var maxima:FlxSprite;
var logo:FlxSprite;

function onLoad(){
    var sprite = new FlxSprite().loadGraphic(Paths.image("bgAssets/skybox"));
    sprite.scrollFactor.set();
    sprite.screenCenter();
    add(sprite);

    var sprite = new FlxSprite().loadGraphic(Paths.image("bgAssets/clouds"));
    sprite.scrollFactor.set();
    sprite.screenCenter();
    sprite.y += -150;
    sprite.x += 25;
    add(sprite);

    var sprite = new FlxSprite().loadGraphic(Paths.image("bgAssets/sun"));
    sprite.scale.set(1.25, 1.25);
    sprite.updateHitbox();
    sprite.scrollFactor.set();
    sprite.screenCenter();
    sprite.y += -50;
    sprite.x += 25;
    add(sprite);

    logo = new FlxSprite().loadGraphic(Paths.image('uiElements/BOSSINTRO'));
    logo.scrollFactor.set();
    logo.scale.set(1, 1);
    logo.updateHitbox();
    logo.screenCenter();
    logo.y -= 500;
    logo.antialiasing = true;
    logo.alpha = 0;
    add(logo);

    maxima = new FlxSprite();
    maxima.frames = Paths.getSparrowAtlas('uiElements/maxima/MAXIMA');
    maxima.animation.addByPrefix('idle-max', 'MAXIMA MAX STATIC', 24, true);
    maxima.animation.addByPrefix('idle', 'MAXIMA STATIC', 24, true);
    maxima.animation.addByPrefix('listen', 'MAXIMA LISTEN', 24, false);
    maxima.animation.addByPrefix('go', 'MAXIMA GO', 24, false);
    maxima.animation.addByPrefix('one more set', 'MAXIMA ONE MORE SET', 24, false);
    maxima.animation.play('idle');
    maxima.scale.set(2.5,2.5);
    maxima.updateHitbox();
    maxima.screenCenter();
    maxima.x += 50;
    maxima.scrollFactor.set();
    maxima.antialiasing = true;
    maxima.useColorTransform = true;
    add(maxima);

    var sprite = new FlxSprite();
    sprite.frames = Paths.getSparrowAtlas('bgAssets/waterloop');
    sprite.animation.addByPrefix('abua', 'abua', 24, true);
    sprite.animation.play('abua');
    sprite.scale.set(2, 2);
    sprite.updateHitbox();
    sprite.scrollFactor.set();
    sprite.screenCenter();
    sprite.y += 75;
    add(sprite);

    var hills = new FlxSprite();
    hills.frames = Paths.getSparrowAtlas('bgAssets/hillvortex');
    hills.animation.addByPrefix('hillvortex', 'cascadeloop', 24, true);
    hills.animation.play('hillvortex');
    hills.scale.set(2, 2);
    hills.updateHitbox();
    hills.scrollFactor.set();
    hills.screenCenter();
    hills.y += 200;
    add(hills);

    var sprite = new FlxSprite().loadGraphic(Paths.image("bgAssets/add"));
    sprite.scrollFactor.set();
    sprite.screenCenter();
    sprite.blend = BlendMode.ADD;
    add(sprite);
    // addObjectBlend(sprite,'add');

    skipCountdown = false;
    countdownDelay = 0.5;
    trace(skipCountdown);

}

function preReceptorGeneration() {
    PlayState.instance.skipArrowStartTween = true;
}

function onCreatePost() {

    for (i in 1...3) {
        playerStrums.members[i].addOffset('confirm', 0,45);
        playerStrums.members[i].addOffset('pressed', 0,45);
    }
    playerStrums.members[0].addOffset('confirm', 0,38);
    playerStrums.members[0].addOffset('pressed', 0,38);

    playerStrums.members[3].addOffset('confirm', 2,38);
    playerStrums.members[3].addOffset('pressed', 2,38);

    playerStrums.members[4].addOffset('pressed', 0,25);
    playerStrums.members[4].addOffset('confirm', 0,25);

    // playerStrums.members[5].addOffset('confirm', 1,-5);
    // playerStrums.members[5].addOffset('pressed', 1,-5);
    // playerStrums.members[6].addOffset('confirm', -1,-6.8);
    // playerStrums.members[6].addOffset('pressed', -1,-6.8);

    for (i in 0...4) {
        playerStrums.members[i].addOffset('static', 0,5);
    }

    for(m in [boyfriendGroup, dadGroup]) stage.remove(m);


    // for (i in 0...4) {
    //     playerStrums.members[i].animation.getByName('pressed').delay *=1.5;
    //     playerStrums.members[i].animation.getByName('confirm').delay *=1.5;
    // }

}

function onEvent(eventName, value1, value2){
    if(eventName == 'maxima'){
        switch(value1){
            case 'rise':
                FlxTween.tween(logo.scale, {x: 1.25, y: 1.25 }, 1.5, {ease: FlxEase.backOut});
                FlxTween.tween(logo, {alpha: 1, y: -365 }, 2, {ease: FlxEase.backOut});
                FlxTween.tween(logo.scale, {x: 1, y: 1 }, 1.5, {startDelay: 2, ease: FlxEase.backIn});
                FlxTween.tween(logo, {alpha: 0, y: -340 }, 1.5, {startDelay: 2, ease: FlxEase.backIn});

                FlxTween.tween(maxima, {alpha: 1, y: -400}, 4.25, {startDelay: 0.75, ease: FlxEase.quadOut});
                FlxTween.num(255, 0, 4.25, {startDelay: 0.75, ease: FlxEase.quadOut, onUpdate: function(twn){ maxima.setColorTransform(1,1,1,1,twn.value,twn.value,twn.value,0); } } );
                // FlxTween.color(maxima, 5, 0xFF000000, 0xFFFFFFFF, {startDelay: 0.75, ease: FlxEase.quadOut});
            case 'one':
                maximaAnim('one more set');
            case 'ultimate':
                FlxTween.num(255, 0, 4.25, {ease: FlxEase.quadOut, onUpdate: function(twn){ maxima.setColorTransform(1,1,1,1,twn.value,twn.value,twn.value,0); } } );
                maximaAnim('idle-max');
            default:
                maximaAnim(value1);
        }
    }
}

function maximaAnim(anim){
    maxima.animation.play(anim, true);
    maxima.centerOffsets();

    // maxima.screenCenter();
    switch(anim){
        case 'listen':
            maxima.x = 462.25;
        case 'go':
            maxima.x = 464.25;
    }
}

// function onUpdate(elapsed){ logo.updateHitbox(); }