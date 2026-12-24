import flixel.addons.display.FlxBackdrop;
import flixel.util.FlxGradient;

var shader = game.createRuntimeShader("perspective");
var whiteFloor:FlxSprite; // nuevo 17bucks pijes!
var cedric:FlxSprite;

function onCreatePost()
{
    whiteFloor = new FlxSprite(-2600, 600).makeGraphic(1, 1, 0xFF000000);
    whiteFloor.scale.set(6600, 2000);
    whiteFloor.shader = shader;
    whiteFloor.updateHitbox();
    insert(0, whiteFloor);

    cedric = new FlxBackdrop(Paths.image("game/backgrounds/rotoploings/bg"), 0x11);
    cedric.setPosition(0, -400);
    cedric.scrollFactor.set(0.4, 0.5);
    insert(0, cedric);

    gf.scrollFactor.set(0.6, 0.6);

    dad.scrollFactor.set(1.2, 1.2);
    boyfriend.scrollFactor.set(1.2, 1.2);

    for(i in [cedric, whiteFloor])
        i.color = 0xFF777C6D;

    setVar("pisillo", whiteFloor);
    setVar("bgdemierda", cedric);
}

function onUpdatePost(e)
{
    //FlxG.camera.zoom = defaultCamZoom = 0.2;

    shader.setFloat("u_top", ((game.camGame.scroll.x/1280)/3));
    whiteFloor.scale.y = (-(game.camGame.scroll.y))+2000.;
}