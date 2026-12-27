var Pluto = new FlxSprite(-270, -60).loadGraphic(Paths.image('stages/mouse stage/Pluto'));
var Goofy = new FlxSprite(300, 80).loadGraphic(Paths.image('stages/mouse stage/Goofy'));
var Goofy = new FlxSprite(300, 80).loadGraphic(Paths.image('stages/mouse stage/'));
public var Toodles = new FlxSprite(-305, -50).loadGraphic(Paths.image('stages/mouse stage/Toodles'));
public var DonaldWalk = new FlxSprite(-360, -80).loadGraphic(Paths.image('stages/mouse stage/Donald0'));
public var DonaldBop = new FlxSprite(-80, 20).loadGraphic(Paths.image('stages/mouse stage/Donald'));

var Sky2 = new FlxSprite(-1150, -800).loadGraphic(Paths.image('stages/mouse stage/Sky2'));
var Back2 = new FlxSprite(-1150, -800).loadGraphic(Paths.image('stages/mouse stage/back2'));
var Fore2 = new FlxSprite(-1150, -800).loadGraphic(Paths.image('stages/mouse stage/Fore 2'));

var Phase3Junk = new FlxSprite(-628, -60).loadGraphic(Paths.image('stages/mouse stage/Grass'));

public var Phase = 1;

function create() {
    for (i in [Sky2, Back2, Fore2, Pluto, DonaldBop]) {
        i.scale.set(0.8 ,0.8);
    }
    Phase3Junk.scale.set(0.66, 0.68);
    Goofy.scale.set(0.9, 0.9);

    Sky2.frames = Paths.getFrames('stages/mouse stage/Sky2');
    Sky2.animation.addByPrefix('sky', 'sky', 48, true);
    Sky2.animation.play('sky', true);

    Pluto.frames = Paths.getFrames('stages/mouse stage/Pluto');
    Pluto.animation.addByPrefix('idle', 'pluto', 12, true);
    Pluto.animation.play('idle', true);

    Goofy.frames = Paths.getFrames('stages/mouse stage/Goofy');
    Goofy.animation.addByPrefix('idle', 'goofy', 12, false);
    Goofy.animation.play('idle', true);

    Toodles.frames = Paths.getFrames('stages/mouse stage/Toodles');
    Toodles.animation.addByPrefix('start', 'toodles', 12, false);

    DonaldWalk.frames = Paths.getFrames('stages/mouse stage/Donald0');
    DonaldWalk.animation.addByPrefix('walk', 'ani', 10, false);
    DonaldWalk.visible = false;

    DonaldBop.frames = Paths.getFrames('stages/mouse stage/Donald');
    DonaldBop.animation.addByPrefix('walk', 'walk', 12, false);
    DonaldBop.animation.addByPrefix('idle', 'idle', 12, false);
    DonaldBop.visible = false;
    DonaldBop.animation.play('idle', true);

    Phase3Junk.frames = Paths.getFrames('stages/mouse stage/Grass');
    Phase3Junk.animation.addByPrefix('front', 'front', 5, true);
    Phase3Junk.animation.play('front', true);

    insert(members.indexOf(gf), Pluto);
    insert(members.indexOf(gf), Goofy);
    insert(members.indexOf(dad), Toodles);
    insert(members.indexOf(dad), DonaldBop);
    insert(members.indexOf(stage.getSprite('Fg')), DonaldWalk);
}

function postCreate(){
    GameOverSubstate.script = 'data/scripts/gameOver/welcome';
    Toodles.visible = false;
}

function update(elapsed) {
    if (Phase == 2) {
        gf.x = 500;
        boyfriend.x = 800;
        insert(0, Sky2);
        insert(1, Back2);
        insert(2, Fore2);
        stage.getSprite('Sky').destroy();
        stage.getSprite('Back').destroy();
        stage.getSprite('Fore').destroy();
        stage.getSprite('Fg').destroy();
        DonaldWalk.destroy();
        DonaldBop.destroy();
        Goofy.destroy();
        Pluto.destroy(); 
        flies.visible = true;
        Phase = 0;
    }
    if (Phase == 3) {
        add(Phase3Junk);
        Sky2.destroy();
        Back2.destroy();
        Fore2.destroy();
        stage.getSprite('Sky').destroy();
        stage.getSprite('Back').destroy();
        stage.getSprite('Fore').destroy();
        stage.getSprite('Fg').destroy();
        flies.destroy();
        Phase = 0;
    }
}

function beatHit(curBeat) {
        if (curBeat % 2 == 0){
            if (curBeat >= 90) {
                DonaldBop.animation.play('idle', false);
            }
        Goofy.animation.play('idle', false);
    }
    if (curBeat == 80) {
        DonaldWalk.visible = true;
        DonaldWalk.animation.play('walk', true);
        trace('walked yes');
    }
    if (curBeat == 88) {
        DonaldBop.visible = true;
        DonaldBop.animation.play('walk', true);
        trace('walked yes2');
    }
}