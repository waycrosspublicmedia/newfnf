import funkin.backend.scripting.events.StateEvent;
import flixel.addons.display.FlxBackdrop;

var bg:FlxBackdrop;
var spinner:FunkinSprite;
var vignette:FunkinSprite;
var loadingCam:FlxCamera;
var cancel:FunkinSprite;
var songName:FlxText;
var composer:FlxText;
var loadingText:FlxText;
var done:Bool = false;

function create(){
    loadingCam = new FlxCamera();
    loadingCam.bgColor = FlxColor.TRANSPARENT;
    FlxG.cameras.add(loadingCam, false);
    loadingCam.fade(FlxColor.BLACK, 0.7, true);

    bg = new FlxBackdrop(Paths.image('loading/darkLoadingTexture'));
    bg.camera = loadingCam;
    add(bg);

    spinner = new FunkinSprite(0, 0, Paths.image('loading/LoadingSpinner'));
    spinner.scale.set(1.3, 1.3);
    spinner.updateHitbox();
    spinner.camera = loadingCam;
    spinner.x = (FlxG.width - spinner.width) - 30;
    spinner.y = (FlxG.height - spinner.height) - 30;
    add(spinner);
    
    vignette = new FunkinSprite(0, 0, Paths.image('loading/loadingvignette'));
    vignette.setGraphicSize(FlxG.width, FlxG.height);
    vignette.updateHitbox();
    vignette.alpha = 0.5;
    vignette.camera = loadingCam;
    add(vignette);

    songName = new FlxText(70, FlxG.height - 150, 0, PlayState.SONG.meta.displayName, 35);
    songName.setFormat(Paths.font('newRobloxBold.ttf'), 40, FlxColor.WHITE, 2);
    songName.camera = loadingCam;
    add(songName);

    composer = new FlxText(70, songName.y + 50, 0, 'By ' + PlayState.SONG.meta.customValues?.musician, 20);
    composer.setFormat(Paths.font('newRobloxBold.ttf'), 23, FlxColor.WHITE, 2);
    composer.camera = loadingCam;
    add(composer);

    loadingText = new FlxText(0, 0, 0, 'Loading...');
    loadingText.setFormat(Paths.font('newRobloxBold.ttf'), 17, FlxColor.WHITE, 2);
    loadingText.x = (spinner.x + (spinner.width / 2)) - (loadingText.width / 2);
    loadingText.y = (spinner.y + (spinner.height / 2)) - (loadingText.height / 2);
    loadingText.camera = loadingCam;
    add(loadingText);
    var dotCount:Int = 0;
    new FlxTimer().start(0.5, function(tmr:FlxTimer) {
        dotCount = (dotCount + 1) % 4;
        var dots = "";
        for (i in 0...dotCount) dots += ".";
        loadingText.text = "Loading" + dots;
        tmr.reset();
    });
    
    cancel = new FunkinSprite(0, 0, Paths.image('loading/cancelButton'));
    cancel.scale.set(0.4, 0.4);
    cancel.updateHitbox();
    cancel.x = FlxG.width - cancel.width;
    cancel.camera = loadingCam;
    add(cancel);

    new FlxTimer().start(FlxG.random.float(3, 6), function(){
        done = true;
        changeMouse(cursor);
        FlxTween.tween(loadingCam, {alpha: 0}, 0.3, {ease: FlxEase.cubeOut, onComplete: function(){
            close();
        }});
    });
}

var lastMouse:String = '';
function postUpdate(elapsed:Float){
    var isHovering = cancel.overlapsPoint(FlxG.mouse.getScreenPosition(loadingCam), true, loadingCam);
    var newMouse:String = isHovering ? click : cursor;
    if (newMouse != lastMouse) {
        changeMouse(newMouse);
        lastMouse = newMouse;
    }
    if (!done && isHovering && FlxG.mouse.justPressed) FlxG.switchState(new MainMenuState());

    spinner.angle += elapsed * 140;
}

function destroy() changeMouse(cursor);