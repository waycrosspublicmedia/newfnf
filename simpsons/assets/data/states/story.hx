import funkin.game.PlayState;
import funkin.savedata.FunkinSave;

var dir:String = 'menus/storymode/';
var extraStuff:Array<String> = [
    'ExtraParts', 'HighScoreMenu'
];
var buttons:Array<String> = [
    'NB', 'SIMPSONS'
];
var buttonGroup:FlxTypedGroup<FlxSprite>;
var curSelected:Int = 1;
var highScoreText:FunkinText;
var bg:FunkinSprite;
var saveData:FunkinSave;
var canDoShit:Bool = true;
var white:FunkinSprite = new FunkinSprite().makeSolid(FlxG.width, FlxG.height, FlxColor.WHITE);

function postCreate() {
    CoolUtil.playMenuSong();

    bg = new FunkinSprite(0, 0, Paths.image(dir + 'BG'));
    bg.setGraphicSize(FlxG.width * 1.05, FlxG.height * 1.05);
    bg.updateHitbox();
    bg.screenCenter();
    add(bg);

    white.alpha = 0;
    add(white);

    for (b in extraStuff){
        var item = new FunkinSprite(0, 0, Paths.image(dir + b));
        item.setGraphicSize(FlxG.width, FlxG.height);
        item.updateHitbox();
        item.screenCenter(); 
        add(item);
    }

    add(buttonGroup = new FlxTypedGroup(buttons.length));
    for (a => b in buttons){
        var button = new FunkinSprite(100, 50, Paths.image(dir + 'buttons'));
        button.addAnim('idle', b + 'Idle', 1, true);
        button.addAnim('selected', b + 'Select', 1, true);
        button.playAnim('idle');
        button.ID = a;
        button.updateHitbox();
        switch(b){
            case 'SIMPSONS':
                button.origin.set(300, 175);
            case 'NB':
                button.origin.set(400, 350);
        }
        buttonGroup.add(button);
    }

    highScoreText = new FunkinText(840, 215, 380, 'pooooooooooooooooooooooooooooooooop', 35);
    highScoreText.font = Paths.font('simpsons.ttf');
    add(highScoreText);

    changeSelection(0);
}

var elapsedTime:Float = 0.0;
function postUpdate(elapsed:Float) {
    if (FlxG.sound.music.volume < 0.8 && canDoShit) FlxG.sound.music.volume += 0.5 * elapsed;

    elapsedTime += elapsed;
    if (elapsedTime >= 1) {
        elapsedTime = 0.0;
        bg.skew.set(FlxG.random.float(-0.2, 0.2),FlxG.random.float(-0.2, 0.2));
    }

    if (canDoShit){
        if (controls.BACK){
            var sound:FlxSound = new FlxSound().loadEmbedded(Paths.sound("cancelMenu")); sound.volume = 1; sound.play();
            canDoShit = false;
            FlxTween.tween(FlxG.sound.music, {volume: 0.2}, 0.4);
            new FlxTimer().start(1, function(){
                FlxG.switchState(new ModState('main'));
            });
        }

        if (controls.LEFT_P || controls.RIGHT_P || controls.DOWN_P || controls.UP_P) {
            usingMouse = false;
            if (controls.LEFT_P || controls.UP_P) changeSelection(1);
            else changeSelection(-1);
        }
    
        if (FlxG.mouse.deltaScreenX != 0 || FlxG.mouse.deltaScreenY != 0) {
            for (icon in buttonGroup.members) 
                if (FlxG.mouse.overlaps(icon)) {
                    if(icon.ID != curSelected && (curSelected == -1 || !FlxG.mouse.overlaps(buttonGroup.members[curSelected])))
                        changeSelection(icon.ID - curSelected);
                }
        }
    
        var tap=web.TouchControls.takeTap(FlxG.state);
        if(tap!=null){changeSelection(curSelected==0?1:-1);if(tap.y>400)loadSong();}
        else if(FlxG.mouse.justPressed && !web.TouchControls.recentlyTouched() && !web.TouchControls.pointerOnControl())for(button in buttonGroup.members)if(FlxG.mouse.overlaps(button)){if(curSelected!=button.ID)changeSelection(button.ID-curSelected);loadSong();break;}
        if (controls.ACCEPT) loadSong();
    }
}

function loadSong(){
    if(!canDoShit)return;
    canDoShit = false;
    white.alpha = 1;
    FlxTween.tween(white, {alpha: 0}, 0.7);
    FlxG.sound.play(Paths.sound('confirmMenu'));
    FlxG.sound.music.volume = 0.35;
    new FlxTimer().start(1.5, function(){
        switch(buttons[curSelected]){
            case 'NB':
                PlayState.loadWeek({id:'neddy beddy', songs: [{name: 'neddy beddy'}], difficulties: ['hard']}, "hard");
            case 'SIMPSONS':
                PlayState.loadWeek({
                    id: "simpsons",
                    songs: [{name: 'mmm'}, {name: 'dance mama'}, {name: 'shorts'}, {name: 'jazzafras'}, {name: 'goo goo ga gaaaa'}],
                    difficulties: ['hard']
                    }, "hard");
        }
        FlxG.sound.music.stop();
        FlxG.switchState(new PlayState());
    });
}

function changeSelection(ok:Int){
    if (ok != 0) FlxG.sound.play(Paths.sound('scrollMenu'));
    buttonGroup.members[curSelected].animation.play('idle');
    FlxTween.cancelTweensOf(buttonGroup.members[curSelected]);
    curSelected = FlxMath.wrap(curSelected + ok, 0, buttonGroup.length - 1);
    buttonGroup.members[curSelected].animation.play('selected');
    buttonGroup.members[curSelected].scale.set(1.1, 1.1);
    FlxTween.tween(buttonGroup.members[curSelected], {'scale.x': 1, 'scale.y': 1}, 0.6, {ease: FlxEase.elasticOut});
    switch(curSelected){
        case 1: saveData = FunkinSave.getWeekHighscore('simpsons', 'hard');
        case 0: saveData = FunkinSave.getSongHighscore('neddy beddy', 'Hard');
    }
    if(saveData==null)saveData={accuracy:0,misses:0};
    highScoreText.text = web.InputProfiles.scoreSuffix()+'\nAccuracy: ' + FlxMath.roundDecimal(saveData.accuracy * 100, 2) + '%\n\n\nMisses: ' + saveData.misses;
}
