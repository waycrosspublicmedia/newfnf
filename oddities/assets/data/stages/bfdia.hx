import flixel.addons.display.FlxBackdrop;

var coiny:FlxSprite;
var pin:FlxSprite;
var book:FlxSprite;
var puffball:FlxSprite;
var bomby:FlxSprite;
var clouds:FlxSprite;
var canBombyGo:Bool = true;
var isBombyOnRightSide:Bool = true;

function create(){
    clouds = new FlxBackdrop(Paths.image('bgs/bfdia/clouds_shit'), FlxAxes.X);
    insert(2, clouds);
    clouds.alpha = 0.85;
    clouds.velocity.set(20, 0);
    clouds.scrollFactor.set(0.5, 0.5);
    clouds.scale.set(0.8, 0.8);
    clouds.y -= 250;

    coiny = new FlxSprite(-300, 500).loadGraphic(Paths.image('bgs/bfdia/ignitionboppers'));
    coiny.frames = Paths.getFrames('bgs/bfdia/ignitionboppers');
    coiny.animation.addByPrefix('idle', 'coiny', 24, false);
    insert(6, coiny);
    coiny.animation.play('idle', false);

    pin = new FlxSprite(-50, 307).loadGraphic(Paths.image('bgs/bfdia/ignitionboppers'));
    pin.frames = Paths.getFrames('bgs/bfdia/ignitionboppers');
    pin.animation.addByPrefix('idle', 'pin', 24, false);
    insert(6, pin);
    pin.animation.play('idle', false);

    book = new FlxSprite(1240, 400).loadGraphic(Paths.image('bgs/bfdia/ignitionboppers'));
    book.frames = Paths.getFrames('bgs/bfdia/ignitionboppers');
    book.animation.addByPrefix('idle', 'book', 24, false);
    insert(6, book);
    book.animation.play('idle', false);

    puffball = new FlxSprite(900, 250).loadGraphic(Paths.image('bgs/bfdia/ignitionboppers'));
    puffball.frames = Paths.getFrames('bgs/bfdia/ignitionboppers');
    puffball.animation.addByPrefix('idle', 'puffy', 24, false);
    insert(6, puffball);
    puffball.animation.play('idle', false);

    bomby = new FlxSprite(2500, 600).loadGraphic(Paths.image('bgs/bfdia/ignitionboppers'));
    bomby.frames = Paths.getFrames('bgs/bfdia/ignitionboppers');
    bomby.animation.addByPrefix('idle', 'bomby', 24, true);
    insert(15, bomby);
    bomby.animation.play('idle', true);
    bomby.scale.set(1.5, 1.5);
}

function beatHit(curBeat){
    if (curBeat % 2 == 0){
        coiny.animation.play('idle', false);
        pin.animation.play('idle', false);
        book.animation.play('idle', false);
        puffball.animation.play('idle', false);
    }
    var bombyWalk:Int;
    bombyWalk = FlxG.random.int(1, 30);
    if (bombyWalk == 1 && canBombyGo){
        if (isBombyOnRightSide){
            bomby.flipX = false;
            FlxTween.tween(bomby, {x: -900}, 15, {ease: FlxEase.linear, onComplete: function(){
                canBombyGo = true;
                isBombyOnRightSide = false;
            }});
        }
        if (!isBombyOnRightSide){
            bomby.flipX = true;
            FlxTween.tween(bomby, {x: 2500}, 15, {ease: FlxEase.linear, onComplete: function(){
                canBombyGo = true;
                isBombyOnRightSide = true;
            }});
        }
        canBombyGo = false;
    }
    trace(bombyWalk);
}

function postUpdate(elapsed){
    puffball.y = Math.sin(Conductor.songPosition / 200) * 15 + 200;
    puffball.x = Math.sin(Conductor.songPosition / 400) * 10 + 900;
}