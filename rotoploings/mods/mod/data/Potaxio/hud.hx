import backend.ClientPrefs;

var whitePortrait:FlxSprite;
var score:FlxSprite;
var name:FlxSprite;
var dot:FlxSprite;

var nums = [];

function onCreatePost()
{
    whitePortrait = new FlxSprite(20, FlxG.height).loadGraphic(Paths.image("game/hud/white/retrato/normalfeo"));
    whitePortrait.camera = camHUD;
    whitePortrait.scale.set(0.3, 0.3);
    whitePortrait.updateHitbox();
    whitePortrait.y -= whitePortrait.height + 20;
    add(whitePortrait);

    if(ClientPrefs.data.downScroll)
        whitePortrait.y = 20;

    score = new FlxSprite(whitePortrait.x + whitePortrait.width + 10, whitePortrait.y + whitePortrait.height).loadGraphic(Paths.image("game/hud/white/score"));
    score.camera = camHUD;
    score.scale.set(0.3, 0.3);
    score.updateHitbox();
    score.y -= score.height + 10;
    add(score);

    name = new FlxSprite(whitePortrait.x + whitePortrait.width + 10, whitePortrait.y + 10).loadGraphic(Paths.image("game/hud/white/domarino"));
    name.camera = camHUD;
    name.scale.set(0.3, 0.3);
    name.updateHitbox();
    add(name);

    if(ClientPrefs.data.downScroll)
    {
        score.y = whitePortrait.y + 10;
        name.y = whitePortrait.y + whitePortrait.height - 50;
    }

    dot = new FlxSprite(whitePortrait.x + whitePortrait.width, whitePortrait.y + (whitePortrait.height / 2)).loadGraphic(Paths.image("game/hud/white/hud1"));
    dot.camera = camHUD;
    dot.scale.set(0.3, 0.3);
    dot.updateHitbox();
    add(dot);

    for (i in 0...6)
    {
        var numScore:FlxSprite = new FlxSprite((score.x + 10) + score.width + (40 * i), score.y).loadGraphic(Paths.image('game/hud/white/0'));
        numScore.scale.set(0.35, 0.35);
        numScore.updateHitbox();
        numScore.camera = camHUD;
        add(numScore);
        nums.push(numScore);
    }
}

function onUpdate()
{
    if(game.songScore == null)
        return;

    for (i in 0...Std.string(game.songScore).length)
    {
        var num = nums[i];
        num.loadGraphic((Paths.image('game/hud/white/' + Std.string(game.songScore).charAt(i))));
        num.updateHitbox();
    }
}

var once = false;
function onUpdatePost()
{
    if(curStep > 289 && !once)
    {
        camHUD.alpha = 1;
        camGame.alpha = 1;

        game.moveCameraSection();
        game.isCameraOnForcedPos = false;
        once = true;

        for(num in nums) {
            num.x += 120;
            num.alpha = 0.6;
        }
        for(spr in [whitePortrait, score, name, dot]) {
            spr.x += 120;
            spr.alpha = 0.6;
        }

        whitePortrait.loadGraphic(Paths.image("game/hud/white/retrato/normal"));

        game.getLuaObject("black").visible = false;
        game.getLuaObject("plug").visible = false;
        game.getLuaObject("sprite1").visible = true;

        for(spr in [game.getLuaObject("sprite2"), game.getLuaObject("sprite3"), game.getLuaObject("sprite4"), game.getLuaObject("sprite5"),game.getLuaObject("sprite6"), game.getLuaObject("sprite7"), game.getLuaObject("sprite8"), game.getLuaObject("sprite9"), game.getLuaObject("sprite10"), game.getLuaObject("sprite11"), game.getLuaObject("sky")])
        {
            spr.visible = true;
            spr.alpha = 1;
        }

        dad.y = 2350;
        dad.x = 252;

        boyfriend.x = 1036;
        boyfriend.y = 2550;
    }
}