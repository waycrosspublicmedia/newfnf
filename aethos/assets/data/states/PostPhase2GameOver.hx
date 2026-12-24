import funkin.backend.utils.DiscordUtil;

var jerry:FunkinSprite;

function create() {
    DiscordUtil.call("onGameOver", []);
    
    add(new FlxSprite().makeGraphic(FlxG.width, FlxG.height, FlxColor.BLACK));

    jerry = new FunkinSprite(0, 0, Paths.image("jerryIntro"));
    jerry.screenCenter();
    add(jerry);

    FlxG.sound.playMusic(Paths.music('gameoverambience'), 1, true);

    FlxG.camera.fade(FlxColor.BLACK, 0.001, false);
}

function update(elapsed:Float) {
    if (controls.ACCEPT) {
        CoolUtil.playMenuSFX(1).persist = true;
        FlxG.camera.fade(0xFF000000, 1, false, function() {
            FlxG.switchState(new PlayState());
        });
    }

    if (controls.BACK) {
        FlxG.switchState(PlayState.isStoryMode ? new StoryMenuState() : new FreeplayState());
    }
}
