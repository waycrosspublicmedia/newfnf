import funkin.backend.utils.CoolUtil;
import funkin.savedata.FunkinSave;
import funkin.menus.MainMenuState;

var songNames:Array<String> = ["One Last Bite", null, null, null];
var paperPositions:Array<FlxPoint> = [];
var papers:FlxTypedGroup<FlxSprite>;
var bg:FlxSprite;
var spotlight:FlxSprite;
var songTitleText:FlxText;
var highscoreText:FlxText;
var curSelected:Int = 0;

var spotlightTween:FlxTween; 
var selectionMade:Bool = false;

var lastMouseX:Float = -1;
var lastMouseY:Float = -1;

function create() {
    
    FlxG.mouse.visible = true;
    CoolUtil.playMenuSong(true);

    bg = new FunkinSprite().loadGraphic(Paths.image('menu/story/table'));
    bg.x = -640;
    bg.y = -360;
    bg.scale.set(0.5, 0.5);
    add(bg);

    papers = new FlxTypedGroup<FlxSprite>();
    add(papers);

    for (i in 0...4) {
        var paperX = 120 + (i * 240);
        var paperY = 270;
        if (i == 1 || i == 3)
        {
            paperY = 170; 
        }

        var paper = new FunkinSprite(paperX, paperY).loadGraphic(Paths.image('menu/story/' + (i + 1)));
        paper.scale.set(0.6, 0.6);
        paper.antialiasing = true;
        paper.ID = i; 

        
        papers.add(paper);
        
        paperPositions.push(FlxPoint.get(paper.x + paper.width / 2, paper.y + paper.height / 2));
    }
    
    spotlight = new FunkinSprite().loadGraphic(Paths.image('menu/story/spotlight'));
    spotlight.scale.set(2.5,2.5);
    spotlight.alpha = 0.8;
    add(spotlight);

    songTitleText = new FunkinText(0, 20, FlxG.width, "???");
    songTitleText.setFormat(Paths.font("MDP.ttf"), 64, FlxColor.WHITE, "center");
    songTitleText.scrollFactor.set(0, 0);
    add(songTitleText);

    highscoreText = new FunkinText(0, songTitleText.y + 70, FlxG.width, "HIGH SCORE: 0");
    highscoreText.setFormat(Paths.font("MDP.ttf"), 32, FlxColor.WHITE, "center");
    highscoreText.scrollFactor.set(0, 0);
    add(highscoreText);

    FlxG.state.forEachOfType(FlxBasic, a -> if (Std.isOfType(a, FunkinSprite) || Std.isOfType(a, FunkinText)) a.antialiasing = Options.antialiasing);
    
    changeSelection(0, "instant");
}

function update(elapsed:Float) {
    
    if (!selectionMade) {
        
        var mouseMoved:Bool = (FlxG.mouse.x != lastMouseX || FlxG.mouse.y != lastMouseY);
        if (mouseMoved) {
            var bestCandidateID:Int = -1;
            for (paper in papers.members) {
                if (FlxG.mouse.overlaps(paper)) {
                    bestCandidateID = paper.ID;
                }
            }
            if (bestCandidateID != -1 && bestCandidateID != curSelected) {
                changeSelection(bestCandidateID, "mouse");
            }
        }
        lastMouseX = FlxG.mouse.x;
        lastMouseY = FlxG.mouse.y;

        if (controls.RIGHT_P) changeSelection(1, "keyboard");
        if (controls.LEFT_P) changeSelection(-1, "keyboard");

        if (controls.BACK || FlxG.mouse.justPressedRight) { 
            FlxG.switchState(new MainMenuState()); 
        }

        if (controls.ACCEPT || FlxG.mouse.justPressed) { 
            selectOption(); 
        }
    }

    FlxG.camera.scroll.x = FlxMath.lerp(FlxG.camera.scroll.x, (FlxG.mouse.screenX-(FlxG.width/2)) * 0.01, (1/30)*240*elapsed);
    FlxG.camera.scroll.y = FlxMath.lerp(FlxG.camera.scroll.y, (FlxG.mouse.screenY-6-(FlxG.height/2)) * 0.01, (1/30)*240*elapsed);
}

function changeSelection(change:Int = 0, mode:String = "keyboard")
{
    if (mode != "instant") {
        var sound = FlxG.sound.play(Paths.sound("menu/scroll"));
        sound.pitch = FlxG.random.float(0.8, 1.2);
        sound.volume = 0.7;
    }

    if (mode == "mouse" || mode == "instant") {
        curSelected = change;
    } else {
        curSelected += change;
    }

    if (curSelected < 0)
        curSelected = songNames.length - 1;
    if (curSelected >= songNames.length)
        curSelected = 0;

    if (songNames[curSelected] != null) {
        var songData = FunkinSave.getSongHighscore(songNames[curSelected], 'hard');

        if (songData.score == 0) {
            songTitleText.text = "???";
        }
        else {
            songTitleText.text = songNames[curSelected];
        }

        highscoreText.text = 'HIGH SCORE: ' + formatScore(songData.score);
    }
    else {
        songTitleText.text = "Coming Soon!";
        highscoreText.text = "...probably";
    }

    if (mode == "instant") {
        spotlight.setPosition(paperPositions[curSelected].x - spotlight.width / 2, paperPositions[curSelected].y - spotlight.height / 2);
    }
    else {
        if (spotlightTween != null)
            spotlightTween.cancel();

        spotlightTween = FlxTween.tween(spotlight, {x: paperPositions[curSelected].x - spotlight.width / 2, y: paperPositions[curSelected].y - spotlight.height / 2}, 0.2, {ease: FlxEase.circOut});
    }
}

function selectOption() {
    if (selectionMade) return;

    if (songNames[curSelected] != null) {
        selectionMade = true;
        
        PlayState.loadWeek({
            name: songNames[curSelected], id: "idfk",
            sprite: null, chars: [null, null, null],
            songs: [{name: songNames[curSelected], hide: true}], difficulties: ['hard'] 
        }, "hard");
        
        FlxG.sound.play(Paths.sound('menu/confirm'));
        FlxG.camera.fade(FlxColor.BLACK, 0.5, false, () -> {
            FlxG.switchState(new PlayState());
        });
        FlxG.sound.music.fadeOut(0.5);
    }
    else {
        FlxG.sound.play(Paths.sound('menu/buzzer'));
    }
}

function formatScore(score:Int):String {
    var scoreStr = Std.string(score);
    var len = scoreStr.length;

    if (len < 4) {
        return scoreStr;
    }

    var result = "";
    for (i in 0...len) {
        var reverseIndex = len - 1 - i;
        result += scoreStr.charAt(i);
        if (reverseIndex > 0 && reverseIndex % 3 == 0) {
            result += ",";
        }
    }
    return result;
}