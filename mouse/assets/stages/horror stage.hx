public var Bathtub = new FlxSprite(-400, -200).loadGraphic(Paths.image('stages/horror stage/Bathtub'));
public var Wh = new FlxSprite(-320, -180).loadGraphic(Paths.image('stages/horror stage/Wh'));
public var bgg = new FlxSprite(-400, -200).loadGraphic(Paths.image('stages/horror stage/bgg'));

function create() {
    Bathtub.frames = Paths.getFrames('stages/horror stage/Bathtub');
    Bathtub.animation.addByPrefix('idle', 'bathtub', 8, true);
    Bathtub.animation.play('idle', true);

    Wh.frames = Paths.getFrames('stages/horror stage/Wh');
    Wh.animation.addByPrefix('wh', 'wh', 8, true);
    Wh.animation.play('wh', true);

    for (i in[Bathtub, bgg]) {
        i.scale.set(0.8, 0.8);
    }
    Wh.scale.set(0.665, 0.665);
    gf.visible=false;

    Wh.cameras = [camHUD];

    insert(0,bgg);
    insert(1,Bathtub);
    insert(0, Wh);
}