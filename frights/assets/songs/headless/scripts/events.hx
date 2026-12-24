function create()
    camHUD.fade(FlxColor.BLACK, 0.0001, false);

function postCreate()
    camZooming = true;

function onSongStart()
    camHUD.fade(FlxColor.BLACK, 5.79, true);