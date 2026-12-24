import flixel.addons.display.FlxBackdrop;

var bg:FlxSprite;
var trail:FlxSprite;

function create(){
    bg = new FlxBackdrop(Paths.image('bgs/nyan/nyanbg'));
    bg.frames = Paths.getFrames('bgs/nyan/nyanbg');
    bg.animation.addByPrefix('idle', 'nyanbg idle', 12);
    bg.animation.play('idle');
    bg.scale.set(6, 6);
    insert(members.indexOf(dad)-1,bg);

    trail = new FlxSprite(-1460, 130).loadGraphic(Paths.image('bgs/nyan/GoodRainbow'));
    trail.frames = Paths.getFrames('bgs/nyan/GoodRainbow');
    trail.animation.addByPrefix('idle', 'GoodColors', 12);
    trail.animation.play('idle');
    trail.scale.set(0.5, 0.5);
    insert(members.indexOf(bg)+1,trail);
}