import funkin.options.TreeMenu;
import funkin.options.OptionsMenu;
import funkin.editors.charter.Charter;
import funkin.menus.StoryMenuState;
import flixel.util.FlxStringUtil;
import funkin.game.PlayState;

var pauseCam = new FlxCamera();
var options:Array<String> = [
    'CONTINUE', 'RESTART', 'OPTIONS', 'EXIT'
];
var optionGroup:FlxTypedGroup<FunkinText>;
var bg:FunkinSprite;
var tween:FlxTween;
var canDoShit:Bool = true;

function create(e){
    e.cancel();

    FlxG.cameras.add(pauseCam, false).bgColor = 0;
    cameras = [pauseCam];
    pauseCam.alpha = 0;
    pauseCam.zoom = 0.1;
    tween = FlxTween.tween(pauseCam, {alpha: 1, zoom: 1}, 1, {ease: FlxEase.quintOut});

    var black = new FunkinSprite().makeSolid(FlxG.width, FlxG.height, FlxColor.BLACK);
    black.alpha = 0;
    black.zoomFactor = 0;
    add(black);
    FlxTween.tween(black, {alpha: 0.5}, 0.5, {ease: FlxEase.quartOut});

    bg = new FunkinSprite(0, 0, Paths.image('menus/Menu'));
    bg.setGraphicSize(FlxG.width, FlxG.height);
    bg.updateHitbox();
    bg.screenCenter();
    add(bg);

    add(optionGroup = new FlxTypedGroup(4));
    for (a => b in options){
        var newText = new FunkinText(0, ((a * 90)) + 130, 0, b, 70, true);
        newText.font = Paths.font('boulder.ttf');
        newText.screenCenter(FlxAxes.X);
        newText.alpha = 0.4;
        newText.borderSize = 4;
        optionGroup.add(newText);
    }

    var icon = new HealthIcon(PlayState.instance.dad.icon);
    icon.health = PlayState.instance.iconP2.health;
    icon.setPosition(60, 520);
    add(icon);

    var composer = switch(PlayState.instance.curSong){
        case 'mmm': 'Vibre';
        case 'dance mama': 'Crie';
        case 'shorts', 'jazzafras': 'JPR';
        case 'goo goo ga gaaaa': 'Kuro';
        case 'neddy beddy': 'Ezzy';
        case 'gumbly': 'galaxymp3';
    }
    var songTxt = new FunkinText(icon.x + 130, icon.y + 58, 0, FlxStringUtil.toTitleCase(PlayState.instance.curSong) + '\nBy: ' + composer, 34);
    songTxt.font = Paths.font('myriad.otf');
    songTxt.borderSize = 2;
    add(songTxt);

    changeSelection(0);
}

var okay:Float = 0.0;
function update(elapsed:Float) {
    if (pauseMusic!=null && pauseMusic.volume < 0.4 && canDoShit)
        pauseMusic.volume += 0.15 * elapsed;
    okay += elapsed;
    var poo = (Math.sin(okay * 10) / 20) + 1;
    selectedMember.scale.set(poo, poo);
    if (canDoShit){
        if(controls.BACK){canDoShit=false;closeMenu();return;}
        var tap=web.TouchControls.takeTap(FlxG.state.subState);
        if(tap!=null){var row=Std.int((tap.y-130)/90);if(row>=0 && row<4){changeSelection(row-curSelected);poop();return;}}
        if (controls.DOWN_P || controls.UP_P){
            changeSelection(controls.DOWN_P ? 1 : -1);
        }
        if (controls.ACCEPT){
            poop();
        }
    }
}

var selectedMember;
function changeSelection(okay:Float){
    if (okay != 0) FlxG.sound.play(Paths.sound('scrollMenu'), 0.5);
    optionGroup.members[curSelected].color = FlxColor.WHITE;
    optionGroup.members[curSelected].alpha = 0.5;
    optionGroup.members[curSelected].scale.set(1, 1);
    curSelected = FlxMath.wrap(curSelected + okay, 0, 3);
    selectedMember = optionGroup.members[curSelected];
    optionGroup.members[curSelected].color = FlxColor.YELLOW;
    optionGroup.members[curSelected].alpha = 1;
}

function closeMenu(){
    pauseMusic.fadeOut(0.3);
    tween?.cancel();
    tween = FlxTween.tween(pauseCam, {alpha: 0, zoom: 0.1}, 0.3, {ease: FlxEase.cubeIn, onComplete: function(){
        close();
    }});
}

function poop() {
    canDoShit = false;

    switch (options[curSelected]) {
        case 'CONTINUE':
            closeMenu();

        case 'RESTART':
            parentDisabler.reset();
            game.registerSmoothTransition();
            FlxG.resetState();

        case 'OPTIONS':
            TreeMenu.lastState = PlayState;
            FlxG.switchState(new OptionsMenu());

        case 'EXIT':
            if (PlayState.chartingMode && Charter.undos.unsaved) {
                game.saveWarn(false);
            } else {
                var ps:PlayState = cast(FlxG.state, PlayState);
                if (ps != null && Reflect.hasField(ps, "resetSongInfos")) {
                    ps.resetSongInfos();
                }

                if (Charter.instance != null) {
                    Charter.instance.__clearStatics();
                }

                game.strumLines.forEachAlive(function (grp) {
                    grp.notes.__forcedSongPos = Conductor.songPosition;
                });

                CoolUtil.playMenuSong();
                FlxG.switchState(PlayState.isStoryMode ? new StoryMenuState() : new FreeplayState());
            }
    }
}

function destroy(){if(pauseCam!=null)FlxG.cameras.remove(pauseCam,true);}
