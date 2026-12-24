var dir:String = 'stages/cotp/';

function postCreate()
{
    vignette = new FunkinSprite().loadGraphic(Paths.image(dir + 'normal/vignette'));
    vignette.cameras = [camHUD];
    vignette.screenCenter();
    vignette.scrollFactor.set();
    vignette.zoomFactor = 1.2;
    vignette.forceIsOnScreen = true;
    //vignette.blend = 0;
    //add(vignette);
}