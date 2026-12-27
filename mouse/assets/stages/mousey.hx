import openfl.display.BlendMode;

public var background = new FlxSprite(400, 60).loadGraphic(Paths.image('stages/mousey/Background'));
public var background2 = new FlxSprite(6400, 60).loadGraphic(Paths.image('stages/mousey/Background'));

public var Music = new FlxSprite(0, -60).loadGraphic(Paths.image('stages/mousey/Music'));
public var Papers = new FlxSprite(0, -60).loadGraphic(Paths.image('stages/mousey/Papers'));

public var hudStuffA = new FlxSprite(480, 286).loadGraphic(Paths.image('stages/mousey/yeOlde'));
public var yellowOlde = new FlxSprite(0, 0).loadGraphic(Paths.image('stages/mousey/yellowOlde'));
public var hudStuffB = new FlxSprite(0, 0).loadGraphic(Paths.image('stages/mousey/cameraStuff'));

function create(){
    gf.visible = false;

    for (i in [background, background2]) {
        i.scale.set(1.2,1.2);
        insert(0 ,i);
    }

    Music.frames = Paths.getFrames('stages/mousey/Music');
    Music.animation.addByPrefix('idle', 'music', 8, true);
    Music.animation.play('idle', true);
    Music.alpha = 0;
    insert(3, Music);

    Papers.frames = Paths.getFrames('stages/mousey/Papers');
    Papers.animation.addByPrefix('idle', 'papers', 8, true);
    Papers.animation.play('idle', true);
    Papers.alpha = 0;
    add(Papers);

    hudStuffA.scale.set(4,4.5);
    hudStuffA.cameras = [camOther];
    //hudStuffA.screenCenter(FlxAxes.XY);
    hudStuffA.blend = BlendMode.MULTIPLY;
    hudStuffA.frames = Paths.getFrames('stages/mousey/yeOlde');
    hudStuffA.animation.addByPrefix('idle', 'idle', 12, true);
    hudStuffA.animation.play('idle', true);
    insert(1, hudStuffA);
    
    yellowOlde.scale.set(4,4.5);
    yellowOlde.cameras = [camOther];
    yellowOlde.blend = BlendMode.MULTIPLY;
    insert(2, yellowOlde);

    hudStuffB.scale.set(0.7,0.7);
    hudStuffB.cameras = [camOther];
    hudStuffB.screenCenter(FlxAxes.XY);
    insert(3, hudStuffB);
}

function postUpdate(elapsed:Float) {
    for (i in [background, background2]) {
        i.x--;
    }
    if (background.x <= -5600) {
        background.x = 400;
        background2.x = 6400;
    }
}