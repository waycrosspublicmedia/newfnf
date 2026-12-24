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

    colorShader = new CustomShader('adjustColorWow');
    colorShader.hue = -30;
    colorShader.saturation = -30;
    colorShader.contrast = 2;
    colorShader.brightness = -5;
    camGame.addShader(colorShader);
}