import flixel.addons.display.FlxBackdrop;
import openfl.display.BlendMode;

public var addLight:FunkinSprite;

function postCreate() {
    remove(dad);
    remove(gf);
    remove(boyfriend);
    remove(comboGroup);

    dad.x = 325;
    dad.y = 60;
    boyfriend.x = 1325;
    boyfriend.y = -110;
    gf.x = 2250;
    gf.y = -380;
    //gf.flipX = true;

    for (a in [boyfriend, gf, dad]) a.scrollFactor.set(1, 1);

    add(backBG = new FlxSprite(-1500, -1750).loadGraphic(Paths.image("stages/bart/SKY"))).antialiasing = true;
    backBG.scrollFactor.set(0.9, 0.9);

    add(bgWall = new FlxSprite(-1500, -1450).loadGraphic(Paths.image("stages/bart/Trees_BG"))).antialiasing = true;
    add(couchProp = new FlxSprite(-1750, -1112.5).loadGraphic(Paths.image("stages/bart/MainFG"))).antialiasing = true;
    add(stupidCar = new FlxSprite(2175, -75).loadGraphic(Paths.image("stages/bart/Car"))).antialiasing = true;

    add(gf);
    add(dad);
    add(boyfriend);
    add(comboGroup);

    add(addLight = new FlxSprite(-1500, -1500).loadGraphic(Paths.image("stages/bart/LIGHT"))).antialiasing = true; addLight.blend = BlendMode.ADD;

    defaultCamZoom = camGame.zoom = 0.4;
}