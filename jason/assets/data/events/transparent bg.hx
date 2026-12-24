import funkin.backend.utils.NdllUtil;
import openfl.Lib;
import openfl.display.BlendMode;

var setTaskbarVisible = NdllUtil.getFunction("ndllexample","ndllexample_set_taskbar_visible",1);
var minimizeOtherWindows = NdllUtil.getFunction("ndllexample","ndllexample_minimize_other_windows",0);
var transWindow = NdllUtil.getFunction("ndllexample", "ndllexample_set_windows_transparent", 4);

var defaultAntialiasing:Bool;
var defaultWindowX:Int;
var defaultWindowY:Int;
var defaultWindowWidth:Int;
var defaultWindowHeight:Int;
var defaultFullscreen:Bool;

var window;

function postCreate(){
    window = Lib.application.window;
	defaultAntialiasing = FlxG.enableAntialiasing;
    defaultWindowX = window.x;
    defaultWindowY = window.y;
    defaultWindowWidth = window.width;
    defaultWindowHeight = window.height;
    defaultFullscreen = window.fullscreen;
}

function onEvent(event) {
    if (event.event.name == "transparent bg") {
        if (event.event.params[0]){
            transWindow(true, 250, 0, 0);
            setTaskbarVisible(false);
            FlxG.autoPause = false;
            window.borderless = true;
            window.fullscreen = false;
            window.width = Lib.current.stage.fullScreenWidth;
            window.height = Lib.current.stage.fullScreenHeight;
            window.y = 1;
            window.x = 0;
            camera.bgColor = FlxColor.fromRGB(250,0,0);
            FlxG.enableAntialiasing = false;
        } else {
            transWindow(false, 250, 0, 0);
            setTaskbarVisible(true);
            window.width = defaultWindowWidth;
            window.height = defaultWindowHeight;
            window.y = defaultWindowY;
            window.x = defaultWindowX;
            window.borderless = false;
            window.fullscreen = defaultFullscreen;
            camera.bgColor = FlxColor.fromRGB(0,0,0);
            FlxG.enableAntialiasing = defaultAntialiasing;
            Lib.current.stage.focus = Lib.current.stage;
            FlxG.autoPause = true;
        }

        if (event.event.params[1])
            minimizeOtherWindows();
    }
}