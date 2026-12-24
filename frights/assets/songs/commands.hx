

var dominus:FunkinSprite;
var isFlying:Bool = false;
var godMode:Bool = false;
var cancelBfAnims:Bool = false;
var bfOriginY:Float;
var ice:FunkinSprite;

function postCreate() {
    dominus = new FunkinSprite(0, 0, Paths.image('commands/free_dominus'));
    dominus.camera = newHUDcam;
    dominus.scale.set(FlxG.height/dominus.height, FlxG.height/dominus.height);
    dominus.screenCenter();
    add(dominus);
    dominus.alpha = 0;

    ice = new FunkinSprite(0, 0, Paths.image('commands/ice'));
    ice.setGraphicSize(ice.width * 1.3, ice.height * 1.5);
    ice.setPosition(boyfriend.x - 25, (boyfriend.y + boyfriend.height) - 85);
    ice.alpha = 0;
    insert(members.indexOf(boyfriend)+1, ice);

    bfOriginY = boyfriend.y - 300;
}

function onSendMessage(text){
    switch(text){
        case '/kill':
            camHUD.flash(FlxColor.RED);
            boyfriend.alpha = 0;
            for (note in playerStrums.notes.members)
                note.kill();
        case '/fly':
            isFlying = !isFlying;
        case '/e free':
            FlxTween.cancelTweensOf(dominus);
            dominus.alpha = 1;
            FlxTween.tween(dominus, {alpha: 0}, 2.7);
            var sound = FlxG.sound.play(Paths.sound('win'));
            sound.time = 500;
            sound.fadeOut(3);
        case '/kick':
            FlxG.switchState(new MainMenuState());
        case '/invisible':
            boyfriend.alpha = 0;
        case '/visible':
            boyfriend.alpha = 1;
        case '/godmode':
            godMode = !godMode;
        case '/blind':
        case '/freeze':
            cancelBfAnims = true;
        case '/unfreeze':
            cancelBfAnims = false;
    }
}

var time:Float = 0;
function postUpdate(elapsed:Float) {
    time += elapsed;
    //boyfriend.y = lerp(boyfriend.y, (isFlying) ? Math.sin(time) * 40 + bfOriginY : bfOriginY + 300, 0.15);
    if (godMode) health = 2;
    ice.alpha = lerp(ice.alpha, (cancelBfAnims) ? 1 : 0, 0.07);
    if (cancelBfAnims){
        boyfriend.__lockAnimThisFrame = true;
    }
}

function onNoteHit(e){
    if (cancelBfAnims && e.note.strumLine.ID == 1) e.cancelAnim();
}

function onPlayerMiss(e){
    if (cancelBfAnims) e.cancelAnim();
}

function onInputUpdate(event) if (cancelBfAnims && event.strumLine == playerStrums) event.cancel();