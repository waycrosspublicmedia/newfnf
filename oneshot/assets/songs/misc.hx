var stupidBG:FunkinSprite;

function create() {
	PauseSubState.script = 'data/scripts/pause';
	if (playCutscenes)
		cutscene = Paths.script('data/scripts/cutscene');
}

function postCreate() {
	if (playCutscenes) {
		stupidBG = new FunkinSprite().makeSolid(FlxG.width, FlxG.height, 0xFF000000);
		stupidBG.zoomFactor = 0;
		stupidBG.scrollFactor.set();
		stupidBG.cameras = [PlayState.instance.camHUD];
		add(stupidBG);
	}
}

function onStartCountdown()
	if (playCutscenes)
		FlxTween.tween(stupidBG, {alpha: 0}, 0.5, {ease: FlxEase.cubeIn});

function onSongEnd()
	if (playCutscenes && endCutscene != null)
		FlxTween.tween(stupidBG, {alpha: 1}, 0.5, {ease: FlxEase.cubeIn});