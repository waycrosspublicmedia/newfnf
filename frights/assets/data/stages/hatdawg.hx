import flixel.addons.display.FlxBackdrop;
var adjustColor:CustomShader = new CustomShader('adjustColor');
public static var crazy:FunkinSprite;

function postCreate() {
    for (a in [addLayer, addLayerPico, multiplyLayer, multiplyLayerPico]) a.blend = (a == multiplyLayer || a == multiplyLayerPico) ? 9 : 0;

    insert(members.indexOf(dad) +1, crazy = new FunkinSprite(dad.x -19, dad.y -79, Paths.image('stages/hat dawg/hatdawgangry'))).scale.set(0.705,0.705);
    crazy.addAnim('grr', 'angryanim', 24);
    crazy.visible = false;
    crazy.antialiasing = Options.antialiasing;

    if (PlayState.difficulty != 'pico') {
        skyPico.visible = addLayerPico.visible = multiplyLayerPico.visible = false;

        var clouds = new FlxBackdrop(Paths.image('stages/hat dawg/clouds'), FlxAxes.X);
        clouds.scrollFactor.set(0.5, 0.5);
        clouds.velocity.x = 30;
        clouds.y -= 200;
        insert(members.indexOf(volcano), clouds);
    }
    else {
        sky.visible = addLayer.visible = multiplyLayer.visible = false;

        adjustColor.brightness = -30;
        adjustColor.hue = -30;
        adjustColor.saturation = -30;
        adjustColor.contrast = 15;


        for (grp in [stage.stageSprites, [boyfriend, gf, dad, crazy]]) for (a in grp) {
            if (StringTools.startsWith(a.name, 'bush')) adjustColor.hue = -40;
            a.shader = adjustColor;
        }
    }

    doorleft.origin.x = 0;
    doorright.origin.x = doorright.width;
}

function beatHit(curBeat:Int) {
    switch (curBeat) {
        case 2:
            for (door in [doorleft, doorright]) FlxTween.tween(door, {'scale.x': 0.01}, 2, {ease: FlxEase.cubeOut});
    }
}