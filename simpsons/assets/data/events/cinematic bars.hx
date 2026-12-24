var topBar:FunkinSprite;
var bottomBar:FunkinSprite;

function create(){
    topBar = new FunkinSprite(0, 0).makeSolid(FlxG.width, FlxG.height, FlxColor.BLACK);
    bottomBar = new FunkinSprite(0, FlxG.height).makeSolid(FlxG.width, FlxG.height, FlxColor.BLACK);
    for (a in [topBar, bottomBar]){
        a.cameras = [camHUD];
        insert(0, a);
    }
    topBar.y -= topBar.height;
}

function onEvent(e){
    if (e.event.name == 'cinematic bars'){
        var stupid = Std.parseInt(e.event.params[0]); // bruh WHY IS IT A STRING
        var shit = (e.event.params[2]) ? stupid : -stupid;
        FlxTween.tween(topBar, {y: topBar.y + shit}, (Conductor.stepCrochet / 1000) * e.event.params[1], {ease: CoolUtil.flxeaseFromString(e.event.params[3], e.event.params[4])});
        FlxTween.tween(bottomBar, {y: bottomBar.y - shit}, (Conductor.stepCrochet / 1000) * e.event.params[1], {ease: CoolUtil.flxeaseFromString(e.event.params[3], e.event.params[4])});
    }
}