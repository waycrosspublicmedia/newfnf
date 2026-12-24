// some of the code is by furo, and i modified and added on to it
// this menu is sorta unfinished right now as it's missing a few things from the original game, but at least its functional!!
// they will be added next update i promise :]
// - syrup

import flixel.util.FlxSort;
import flixel.FlxObject;
import animate.FlxAnimateFrames; // Web port: was flxanimate.frames.FlxAnimateFrames
import funkin.backend.system.framerate.Framerate;
import funkin.savedata.FunkinSave;
import haxe.io.Path;

var dj:FlxAnimate;

var backingCard = {};

// TODO: store these in json data maybe?
var characters = {
	bf:
	{
		texts:
		[
			"BOYFRIEND",
			"HOT BLOODED IN MORE WAYS THAN ONE",
			"PROTECT YO NUTS",
		],
		mainTextColor1: 0xFFFF9963,
		mainTextColor2: 0xFFFF9963,
		mainTextColor3: 0xFFFEA400,

		secondTextColor: 0xFFFFF383,
		thirdTextColor: FlxColor.WHITE,

		freeplayBGPath: "freeplayBGdad",

		freeplayData:
		[
			{
				song: "Come Out To Play",
				displayName: "Come Out To Play",
				icon: "mcx",
				bpm: 112,
				difficulty: 3
			}
		],
		
		freeplayCharPath: "freeplay-boyfriend",
		animations:
		[
			{
				name: "intro",
				prefix: "boyfriend dj intro",
				offsets: [-12.7, 5.6]
			},
			{
				name: "idle",
				prefix: "Boyfriend DJ",
				offsets: [-18, 3]
			},
			{
				name: "confirm",
				prefix: "Boyfriend DJ confirm",
				offsets: [-18, 3]
			},
			{
				name: "fistPump",
				prefix: "Boyfriend DJ fist pump",
				offsets: [-18, 3]
			},
			{
				name: "loss",
				prefix: "Boyfriend DJ loss reaction 1",
				offsets: [-18, 3]
			},
			{
				name: "switching",
				prefix: "Boyfriend DJ to CS",
				offsets: [-18, 3]
			}
		],
		introTimer: 1.2,
		transitionDelay: 0.45,

		bgColor: 0xFFFFD863
	},
	mcx:
	{
		texts:
		[
			"EM SEE EX",
			"THE SCARIEST DJ",
			"I AM GOD"
		],
		mainTextColor1: 0xFF6663FF,
		mainTextColor2: 0xFF6663FF,
		mainTextColor3: 0xFF4A3DFF,

		secondTextColor: 0xFF83A4FF,
		thirdTextColor: FlxColor.RED,

		freeplayBGPath: "freeplayBGmcx",

		freeplayData:
		[
			{
				song: "Come Out To Play MCX",
				displayName: "Come Out To Play",
				icon: "mcx",
				bpm: 112,
				difficulty: 5
			}
		],

		freeplayCharPath: 'freeplay-mcx',
		animations:
		[
			{
				name: "intro",
				prefix: "mcx dj intro",
				offsets: [10, 6]
			},
			{
				name: "idle",
				prefix: "Mcx Dj IDLE",
				offsets: [10, 6]
			},
			{
				name: "confirm",
				prefix: "mcx DJ Confirm",
				offsets: [10, 6]
			},
			{
				name: "fistPump",
				prefix: "mcx cheer",
				offsets: [10, 6]
			},
			{
				name: "loss",
				prefix: "mcx DJ loss",
				offsets: [10, 6]
			},
			{
				name: "switching",
				prefix: "mcx DJ Confirm",
				offsets: [10, 6]
			}
		],
		introTimer: 1,
		playTimer: 0.6,

		bgColor: 0xFF0014CA
	}
}

var curCharacter:Dynamic;

var curSelected:Int = 0;
var canSelect:Bool = false;

var capsules:Array<SongMenuItem> = [];

function create()
{
	FlxG.cameras.add(transitionCamera = new FlxCamera(), false);
	transitionCamera.bgColor = 0;

	FlxG.camera.bgColor = FlxColor.BLACK;
	Framerate.offset.y = 75;

	switch(FlxG.save.data.freeplayChar)
	{
		case 'bf':
			curCharacter = characters.bf;

		case 'mcx':
			curCharacter = characters.mcx;

		default: // null prevention
			curCharacter = characters.bf;
			
	}

	for (song in curCharacter.freeplayData)
	{
		var capsule = new SongMenuItem(0, 0, song);
		capsule.ID = capsules.length; // Web port: was `capsule.ID = song;` ... `song++;` (object, not an index)
		capsules.push(capsule);
	}
    createBackingCard();

	dj = new FreeplayDJ(640, 366, curCharacter);
	dj.antialiasing = true;
	add(dj);

	var angleMask = new CustomShader('angleMask');
	angleMask.endPosition = [90, 100];
	angleMask.extraTint = [2, 1, 1];

	blackOverlayBullshitLOLXD = new FlxSprite(FlxG.width, 0).loadGraphic(Paths.image("menus/freeplay/back"));
	//blackOverlayBullshitLOLXD.shader = angleMask;
	blackOverlayBullshitLOLXD.setGraphicSize(0, FlxG.height);
	blackOverlayBullshitLOLXD.updateHitbox();
	//add(blackOverlayBullshitLOLXD); // used to mask the text lol!

	bgDad = new FlxSprite(FlxG.width, 0).loadGraphic(Paths.image('menus/freeplay/' + curCharacter.freeplayBGPath));
	bgDad.shader = angleMask;
	bgDad.setGraphicSize(0, FlxG.height);
	bgDad.updateHitbox();
	add(bgDad);

	blackBar = new FunkinSprite(null, -35).makeSolid(FlxG.width, 100, FlxColor.BLACK);
	blackBar.visible = false;
	add(blackBar);

	switchCharText = new FunkinText(15, 8, 0, "[TAB] / TAP HERE to\nswitch characters", 32); // Web port: tap added
    switchCharText.font = Paths.font("5by7.ttf");
	switchCharText.alignment = 'center';
	switchCharText.visible = false;
	FlxTween.tween(switchCharText, {alpha: 0.4}, 0.5, {ease: FlxEase.quadInOut, type: 4});
	add(switchCharText);

	ostText = new FunkinText(FlxG.width - 284, 12, 0, 'OFFICIAL OST', 38);
	ostText.font = Paths.font('vcr.ttf');
	ostText.alignment = 'right';
	ostText.visible = false;
	add(ostText);

	for (capsule in capsules)
	{
		add(capsule);
	}

	highscoreSpr = new FlxSprite(FlxG.width, 70);
	highscoreSpr.frames = Paths.getSparrowAtlas('menus/freeplay/highscore');
	highscoreSpr.animation.addByPrefix('highscore', 'highscore small instance 1', 24, false);
	add(highscoreSpr);

	new FlxTimer().start(FlxG.random.float(6, 12), function(stupid:FlxTimer)
	{
		highscoreSpr.animation.play('highscore');
		stupid.reset(FlxG.random.float(6, 12));
	}, 0);

	//fp = new FreeplayScore(FlxG.width, 60, 7, 100);
	//for (i in 0...7)
	//{
	//	var scoreNum:ScoreNum = new ScoreNum(fp.x + (45 * i), fp.y, 0);
  	//  	fp.members.push(scoreNum);
	//}
	//add(fp);

	// work around for right now, couldn't get the assets working, sorry!
	fpText = new FunkinText(FlxG.width, 120, 0, null, 42);
    fpText.font = Paths.font("5by7.ttf");
	add(fpText);

	// not porting the class since we only have one album roll right now
	albumRoll = new FunkinSprite(FlxG.width, 375).loadGraphic(Paths.image('menus/freeplay/albumRoll/volumemcx'));
	albumRoll.antialiasing = true;
	albumRoll.angle = 5;
	add(albumRoll);

	//difficultyStars = new DifficultyStars(140, 39);
    //difficultyStars.visible = false;
    //add(difficultyStars);

	playIntro();

	//CoolUtil.playMenuSong();
}

function createBackingCard()
{
    backingCard.pinkBack = new FlxSprite(0).loadGraphic(Paths.image('menus/freeplay/pinkBack'));
	backingCard.pinkBack.x = -backingCard.pinkBack.width;
	add(backingCard.pinkBack);
	backingCard.pinkBack.color = 0xFFFFD863;

	backingCard.orangeBackShit = new FlxSprite(0, 440).makeGraphic(Std.int(backingCard.pinkBack.width), 75, 0xFFFEDA00);
	backingCard.orangeBackShit.x = -backingCard.orangeBackShit.width;
	add(backingCard.orangeBackShit);

	add(backingCard.funnyScroll = new BGScrollingText(0, 220, curCharacter.texts[0], FlxG.width / 2, false, 60));
	add(backingCard.funnyScroll2 = new BGScrollingText(0, 335, curCharacter.texts[0], FlxG.width / 2, false, 60));
	add(backingCard.moreWays = new BGScrollingText(0, 160, curCharacter.texts[1], FlxG.width, true, 43));
	add(backingCard.moreWays2 = new BGScrollingText(0, 397, curCharacter.texts[1], FlxG.width, true, 43));
	add(backingCard.txtNuts = new BGScrollingText(0, 285, curCharacter.texts[2], FlxG.width / 2, true, 43));
	add(backingCard.funnyScroll3 = new BGScrollingText(0, backingCard.orangeBackShit.y + 10, curCharacter.texts[0], FlxG.width / 2, false, 60));

	backingCard.moreWays.funnyColor = curCharacter.secondTextColor;
	backingCard.moreWays.speed = 6.8;

	backingCard.funnyScroll.funnyColor = curCharacter.mainTextColor1;
	backingCard.funnyScroll.speed = -3.8;

	backingCard.txtNuts.funnyColor = curCharacter.thirdTextColor;
	backingCard.txtNuts.speed = 3.5;

	backingCard.funnyScroll2.funnyColor = curCharacter.mainTextColor2;
	backingCard.funnyScroll2.speed = -3.8;

	backingCard.moreWays2.funnyColor = curCharacter.secondTextColor;
	backingCard.moreWays2.speed = 6.8;

	backingCard.funnyScroll3.funnyColor = curCharacter.mainTextColor3;
	backingCard.funnyScroll3.speed = -3.8;

	backingCard.flashBar = new FlxSprite(0).loadGraphic(Paths.image('menus/freeplay/pinkBack'));
	backingCard.flashBar.x = -backingCard.flashBar.width;
	add(backingCard.flashBar);
	backingCard.flashBar.alpha = 0;

	// a bit of a bandaid fix, i'll optimize later :P
	flashSprite = new FlxSprite().makeSolid(FlxG.width, FlxG.height, FlxColor.WHITE);
	flashSprite.alpha = 0;
	add(flashSprite);

	for (txt in [backingCard.funnyScroll, backingCard.funnyScroll2, backingCard.moreWays,
						backingCard.moreWays2, backingCard.txtNuts, backingCard.funnyScroll3, backingCard.orangeBackShit])
		txt.visible = false;
}

function playIntro()
{
	new FlxTimer().start(0.5, function(_)
	{
	    dj.playAnimation("intro");
	});

	new FlxTimer().start(curCharacter.introTimer, function()
	{
		for (txt in [backingCard.funnyScroll, backingCard.funnyScroll2, backingCard.moreWays,
								backingCard.moreWays2, backingCard.txtNuts, backingCard.funnyScroll3, backingCard.orangeBackShit,
								blackBar, switchCharText, ostText])
			txt.visible = true;

		flashSprite.alpha = 1;
		FlxTween.tween(flashSprite, {alpha: 0}, 1, {ease: FlxEase.quadOut});

		FlxG.camera.bgColor = curCharacter.bgColor;

		canSelect = true;
		changeSelection(0, true);

		var saveData = FunkinSave.getSongHighscore(curCharacter.freeplayData[curSelected].song, "hard", null);
    	var score = saveData.score;
		fpText.text = score;

		dj.playAnimation("idle");
	});

	for (i in 0...capsules.length)
	{
		if (i > curSelected + 3) continue;
		if (i < curSelected - 3) continue;
		var capsule = capsules[i];
		if (capsule == null) continue;

		capsule.x = capsule.targetPos.x = FlxG.width + (270 + (60 * (Math.sin((capsule.ID + 1) - curSelected))));
		capsule.targetPos.y = capsule.intendedY((capsule.ID + 1) - curSelected);
		capsule.y = capsule.targetPos.y;
		
		FlxTween.tween(capsule, {x: 270 + (60 * (Math.sin((capsule.ID + 1) - curSelected)))}, 0.7, {ease: FlxEase.quintOut});
		FlxTween.tween(capsule.targetPos, {x: 270 + (60 * (Math.sin((capsule.ID + 1) - curSelected)))}, 0.7, {ease: FlxEase.quintOut});
	}

	for (i in [bgDad, blackOverlayBullshitLOLXD])
	{
		FlxTween.tween(i, {x: (backingCard.pinkBack.width * 0.74)}, 0.7, {ease: FlxEase.quintOut});
	}
	FlxTween.tween(highscoreSpr, {x: 860}, 0.7, {ease: FlxEase.quintOut});
	FlxTween.tween(fpText, {x: 860}, 0.7, {ease: FlxEase.quintOut});
	FlxTween.tween(albumRoll, {x: 925}, 0.7, {ease: FlxEase.quintOut});
	//FlxTween.tween(fp, {x: 460}, 0.7, {ease: FlxEase.quintOut});
}

var switchingChars:Bool = false;

var flashingInt:Int = 0;
var fakeFramerate:Int = Math.round((1 / FlxG.elapsed) / 10);
function update()
{
	if (FlxG.keys.justPressed.TAB || (FlxG.mouse.justPressed && FlxG.mouse.overlaps(switchCharText))) // Web port: or a tap
	{
		switch (FlxG.save.data.freeplayChar)
		{
			case 'bf':
				FlxG.save.data.freeplayChar = 'mcx';
			case 'mcx':
				FlxG.save.data.freeplayChar = 'bf';
		}

		trySwitching();
	}

	//if (controls.UP_P) changeSelection(-1, true);
	//if (controls.DOWN_P) changeSelection(1, true);

	if (controls.ACCEPT)
	{
		playSong();
	}

	if (controls.BACK) FlxG.switchState(new MainMenuState());

	if (switchingChars)
	{
		flashingInt += 1;
    	if (flashingInt % fakeFramerate >= Math.floor(fakeFramerate / 2)) switchCharText.color = 0xFF33ffff;
    	else
    	  	switchCharText.color = FlxColor.WHITE;
	}
}

function trySwitching()
{
	if (!canSelect) return;
	canSelect = false;

	switchingChars = true;

	FlxTween.cancelTweensOf(switchCharText);
	switchCharText.alpha = 1;

	dj.playAnimation('switching');
	FlxG.sound.play(Paths.sound('CS_confirm'), 0.6);

	var transitionDelay:Float = curCharacter.transitionDelay ?? 0.25;
	new FlxTimer().start(transitionDelay, function()
	{
		transitionCharacters();
	});
}

var flashingInt:Int = 0;
var fakeFramerate:Int = Math.round((1 / FlxG.elapsed) / 10);
function transitionCharacters()
{
	var transitionGradient = new FlxSprite(0, 720).loadGraphic(Paths.image('menus/freeplay/transitionGradient'));
    transitionGradient.scale.set(1280, 2);
    transitionGradient.updateHitbox();
    transitionGradient.cameras = [transitionCamera];
	add(transitionGradient);

	FlxTween.tween(FlxG.sound.music, {volume: 0}, 0.9,
	{
		ease: FlxEase.quadOut,
		onComplete: function()
		{
			FlxG.sound.music.stop();
		}
	});
	FlxTween.tween(transitionGradient, {y: -720}, 0.8);

	FlxTween.tween(FlxG.camera.scroll, {y: 250}, 0.9, {ease: FlxEase.backIn});

	new FlxTimer().start(1.1, function()
	{
		FlxG.camera.visible = false;
		FlxG.resetState();
	});
}

function playMusic(path, isRandom)
{
	FlxG.sound.playMusic(path, 0);
	FlxG.sound.music.fadeIn(2, 0, 1);
	if (!isRandom)
		FlxG.sound.music.endTime = FlxG.sound.music.length * 0.2;
}

function changeSelection(change, force = false)
{
	if (change == null) change = 0;

	if (change == 0 && !force) return;
	if (!canSelect) return;

	curSelected = FlxMath.wrap(curSelected + change, 0, capsules.length - 1);

	if (change != 0)
		CoolUtil.playMenuSFX();

	for (capsule in capsules)
	{
		capsule.selected = capsule.ID == curSelected;
		capsule.updateSelected();

		capsule.targetPos.y = capsule.intendedY((capsule.ID + 1) - curSelected);
		capsule.targetPos.x = 270 + (60 * (Math.sin((capsule.ID + 1) - curSelected)));
		if ((capsule.ID + 1) < curSelected) capsule.targetPos.y -= 100; // another 100 for good measure

		if (force)
		{
			capsule.x = capsule.targetPos.x;
			capsule.y = capsule.targetPos.y;
		}
	}

	playMusic(Paths.inst(curCharacter.freeplayData[curSelected].song, 'hard'), false);
}

function playSong()
{
	if (!canSelect) return;
	canSelect = false;

	var song:String = curCharacter.freeplayData[curSelected].song;

	PlayState.loadSong(song, 'hard', false, false);
	new FlxTimer().start(curCharacter.playTimer ?? 1, function()
	{
		FlxG.switchState(new PlayState());
	});

	capsules[curSelected].iconConfirm();

	CoolUtil.playMenuSFX(1);

	dj.playAnimation("confirm");
}

class FreeplayDJ extends FunkinSprite // Web port: was FlxAnimate (no script wrapper)
{
	public var char:Dynamic;

	public function new(x:Float, y:Float, char:Dynamic)
	{
		this.char = char;
		super(x, y);

		var path = 'menus/freeplay/' + char.freeplayCharPath;
		var animPath = Path.withoutExtension(Paths.image(path));

		// Web port: flixel-animate loader (was anim._loadAtlas + FlxAnimateFrames.fromTextureAtlas).
		this.frames = FlxAnimateFrames.fromAnimate(animPath);
	}

	public function playAnimation(name:String):Void
	{
		for (animData in char.animations)
		{
			if (animData.name == name)
			{
				// Web port: flixel-animate needs the symbol registered first; only the idle loops.
				if (anim.getByName(animData.prefix) == null) anim.addBySymbol(animData.prefix, animData.prefix, null, name == "idle");
				anim.play(animData.prefix, true);
				if (animData.offsets != null && animData.offsets.length == 2)
				{
					offset.set(animData.offsets[0], animData.offsets[1]);
				}
				else
				{
					offset.set();
				}
				return;
			}
		}
		trace('Animation "' + name + '" not found!');
	}
}

class SongMenuItem extends FlxObject
{
    private var members:Array<FlxObject> = [];

    private var capsule:FlxSprite;
    private var blurSongText:FlxText;
    private var songText:FlxText;
    private var icon:FlxSprite;

    private var selected:Bool = false;

    private function updateSelected()
    {
        songText.alpha = selected ? 1 : 0.6;
        blurSongText.visible = selected;
        capsule.offset.x = selected ? 0 : -5;
        capsule.animation.play(selected ? "selected" : "unselected");
    }

    private function initText(songTitle, size:Float):FlxText
    {
        var text:FlxText = new FlxText(0, 0, 0, songTitle, Std.int(size));
        text.font = Paths.font("5by7.ttf");
        return text;
    }

    private var capsuleScale:Float = 0.8;

    private var song:String;

    private var targetPos:FlxPoint = FlxPoint.get();

    private function intendedY(index:Int):Float
    {
        return (index * ((capsule.height * capsuleScale) + 10)) + 120;
    }

    private function makeCoolNumber(x, y, num, small)
    {
        var numToString:Array<String> = ["ZERO", "ONE", "TWO", "THREE", "FOUR", "FIVE", "SIX", "SEVEN", "EIGHT", "NINE"];
        var smallNumber:FlxSprite = new FlxSprite();
        smallNumber.frames = Paths.getSparrowAtlas('menus/freeplay/freeplayCapsule/' + (small ? 'smallnumbers' : 'bignumbers'));
        smallNumber.animation.addByPrefix("idle", numToString[num], 0, false);
        smallNumber.animation.play("idle");
        smallNumber.setGraphicSize(Std.int(smallNumber.width * 0.9));
        smallNumber.updateHitbox();
        switch (num)
        {
          	case 1:
          	  	smallNumber.offset.x -= 4;
          	case 3:
          	  	smallNumber.offset.x -= 1;
          	case 4 | 6 | 9:
          	  	//do nothing
          	default:
          	  	smallNumber.centerOffsets(false);
        }
        smallNumber.offset.x -= x;
        smallNumber.offset.y -= y;
        return smallNumber;
    }

    public function new(x:Float, y:Float, data:Dynamic)
    {
        super(x, y, null);

        song = data.song;

        capsule = new FlxSprite();
        capsule.frames = Paths.getSparrowAtlas('menus/freeplay/freeplayCapsule/capsule/freeplayCapsule');
        capsule.animation.addByPrefix('selected', 'mp3 capsule w backing0', 24, true);
        capsule.animation.addByPrefix('unselected', 'mp3 capsule w backing NOT SELECTED', 24, true);
        capsule.scale.set(capsuleScale, capsuleScale);
        add(capsule);

		var bpmText = new FlxSprite().loadGraphic(Paths.image('menus/freeplay/freeplayCapsule/bpmtext'));
        bpmText.setGraphicSize(Std.int(bpmText.width * 0.9));
        bpmText.offset.set(-144, -87);
        add(bpmText);

        var bpmString = Std.string(data.bpm);
        var strLen = bpmString.length;
        switch (strLen)
        {
            case 1:
                bpmString = "00" + bpmString;
            case 2:
                bpmString = "0" + bpmString;
        }
        for (i in 0...3)
            add(makeCoolNumber((185 + (i * 11)), 88.5, Std.parseInt(bpmString.charAt(i)), true));

		var difficultyText = new FlxSprite().loadGraphic(Paths.image('menus/freeplay/freeplayCapsule/difficultytext'));
        difficultyText.setGraphicSize(Std.int(difficultyText.width * 0.9));
        add(difficultyText);
        difficultyText.offset.set(-414, -87);

        var diffString = Std.string(data.difficulty);
        var strLen = diffString.length;
        switch (strLen)
        {
            case 1:
                diffString = "0" + diffString;
        }
        for (i in 0...2)
            add(makeCoolNumber(466 + (i * 30), 32, Std.parseInt(diffString.charAt(i)), false));

        icon = new FlxSprite();

        var charIcon = data.icon;
        if (charIcon != "" && charIcon != null)
        {
            icon.frames = Paths.getSparrowAtlas('menus/freeplay/icons/' + charIcon + "pixel");
            icon.animation.addByPrefix('idle', 'idle0', 1, false);
            icon.animation.addByPrefix('confirm', 'confirm0', 10, false);
            icon.scale.x = icon.scale.y = 2;
			icon.antialiasing = false;
            add(icon);
            icon.animation.play("idle");
            icon.offset.x = -160;
            icon.offset.y = -30;
			icon.origin.x = 100;
        }

        blurSongText = initText(data.displayName, Std.int(40 * capsuleScale));
        blurSongText.offset.set(-(capsule.width * 0.26), -45);
        add(blurSongText);
        blurSongText.shader = new CustomShader("gaussianBlur");
        blurSongText.shader._amount = 1;
        blurSongText.color = 0xFF00ccff;

        songText = initText(data.displayName, Std.int(40 * capsuleScale));
        songText.offset.set(-(capsule.width * 0.26), -45);
        add(songText);

        updateSelected();
    }

    public function update(elapsed)
	{
        x = state.lerp(x, targetPos.x, 0.3);
        y = state.lerp(y, targetPos.y, 0.4);

        for (a in members)
		{
            if (a != null && a.active)
			{
                a.update(elapsed);
            }
        }
    }

	public function iconConfirm()
	{
		icon.animation.play('confirm');
	}

    public function destroy()
	{
        for (a in members)
            a.destroy();
    }

    public function draw()
	{
        for (a in members) {
            if (a != null && a.exists && a.visible && a.alpha > 0)
			{
                if (a._cameras != _cameras)
                    a._cameras = _cameras;
                if (a.x != x)
                    a.x = x;
                if (a.y != y)
                    a.y = y;
                a.draw();
            }
        }
    }

    private function add(a) { members.push(a); }
    private function remove(a) { members.remove(a); }
}

// unfinished
class FreeplayScore extends FlxObject
{
	public var members:Array<FlxObject> = [];

	public var scoreShit:Int = 0;

	private function set_scoreShit(val):Int
  	{
    	if (members == null) return val;
		
    	var loopNum:Int = members.length - 1;
    	var dumbNumb = Std.parseInt(Std.string(val));
    	var prevNum:ScoreNum;

    	dumbNumb = Std.int(Math.min(dumbNumb, Math.pow(10, members.length) - 1));

    	while (dumbNumb > 0)
    	{
    	  	members[loopNum].digit = dumbNumb % 10;

    	  	// var funnyNum = members[loopNum];
    	  	// prevNum = members[loopNum + 1];

    	  	// if (prevNum != null)
    	  	// {
    	  	// funnyNum.x = prevNum.x - (funnyNum.width * 0.7);
    	  	// }

    	  	// funnyNum.y = (funnyNum.baseY - (funnyNum.height / 2)) + 73;
    	  	// funnyNum.x = (funnyNum.baseX - (funnyNum.width / 2)) + 450; // this plus value is hand picked lol!

    	  	dumbNumb = Math.floor(dumbNumb / 10);
    	  	loopNum--;
    	}

    	while (loopNum >= 0)
    	{
    	  	members[loopNum].digit = 0;
    	  	loopNum--;
    	}

    	return val;
  	}

	public function new(x:Float, y:Float, digitCount:Int, scoreShit:Int = 100)
  	{
  	  	super(x, y);

  	  	//for (i in 0...digitCount)
  	  	//{
		//	var scoreNum:ScoreNum = new ScoreNum(x + (45 * i), y, 0);
  	  	//  	add(scoreNum);
  	  	//}

  	  	this.scoreShit = scoreShit;
  	}

  	public function updateScore(scoreNew:Int)
  	{
  	  	scoreShit = scoreNew;
  	}

	private function add(a)
	{
		members.push(a);
	}
    private function remove(a)
	{
		members.remove(a);
	}
}

// unfinished
class ScoreNum extends FlxSprite
{
  	public var digit:Int = 0;

  	private function set_digit(val):Int
  	{
  	  	if (animation.curAnim != null && animation.curAnim.name != numToString[val])
  	  	{
  	    	animation.play(numToString[val], true, false, 0);
  	    	updateHitbox();

  	    	switch (val)
  	    	{
  	    	  	case 1:
  	    	  	  	offset.x -= 15;
  	    	  	case 5:
  	    	  	  	// set offsets
  	    	  	  	// offset.x += 0;
  	    	  	  	// offset.y += 10;

  	    	  	case 7:
  	    	  	  	// offset.y += 6;
  	    	  	case 4:
  	    	  	  	// offset.y += 5;
  	    	  	case 9:
  	    	  	  	// offset.y += 5;
  	    	  	default:
  	    	  	  	centerOffsets(false);
  	    	}
  	  	}

  	  	return val;
  	}

  	public var baseY:Float = 0;
  	public var baseX:Float = 0;

  	private var numToString:Array<String> = ["ZERO", "ONE", "TWO", "THREE", "FOUR", "FIVE", "SIX", "SEVEN", "EIGHT", "NINE"];

  	public function new(x:Float, y:Float, ?initDigit:Int = 0)
  	{
  	  	super(x, y);

  	  	baseY = y;
  	  	baseX = x;

  	  	frames = Paths.getSparrowAtlas('menus/freeplay/digital_numbers');

  	  	for (i in 0...10)
  	  	{
  	  	  	var stringNum:String = numToString[i];
  	  	  	animation.addByPrefix(stringNum, stringNum + ' DIGITAL', 24, false);
  	  	}

  	  	this.digit = initDigit;

  	  	animation.play(numToString[digit], true);

  	  	setGraphicSize(Std.int(width * 0.4));
  	  	updateHitbox();
  	}
}

class BGScrollingText extends FlxObject
{
	private var grpTexts:Array<FlxSprite> = [];
	private var widthShit:Float = FlxG.width;
	private var placementOffset:Float = 20;
	private var speed:Float = 1;
	private var size:Int = 48;
	private var alpha:Float = 1;
	private var funnyColor:Int = 0xFFFFFFFF;

	public function new(x:Float, y:Float, text:String, widthShit:Float = 100, ?bold:Bool = false, ?size:Int = 48)
	{
		super(x, y);

		if (size != null) this.size = size;

		var testText:FlxText = new FlxText(0, 0, 0, text, this.size);
		testText.font = Paths.font("5by7.ttf");
		testText.bold = bold;
		testText.updateHitbox();
		grpTexts.push(testText);

		var needed:Int = Math.ceil(widthShit / testText.frameWidth) + 1;

		for (i in 0...needed)
		{
		    var lmfao:Int = i + 1;

		    var coolText:FlxText = new FlxText((lmfao * testText.frameWidth) + (lmfao * 20), 0, 0, text, this.size);

		    coolText.font = Paths.font("5by7.ttf");
		    coolText.bold = bold;
		    coolText.updateHitbox();
		    grpTexts.push(coolText);
		}
	}

	public function destroy()
    {
		for (a in grpTexts)
			a.destroy();
	}

	public function draw()
    {
		for (txt in grpTexts)
        {
		    if (txt != null && txt.exists && txt.visible && txt.alpha > 0)
		        txt.draw();

		    if (txt.color != funnyColor)
		        txt.color = funnyColor;
		    if (txt.size != size)
		        txt.size = size;
		    if (txt.y != y)
		        txt.y = y;
		    if (txt.alpha != alpha)
		        txt.alpha = alpha;
		}
	}

	public function update(elapsed:Float)
	{
		for (txt in grpTexts) {
		    if (txt == null)
		        continue;

			txt.x -= 1 * (speed * (elapsed / (1 / 60)));

			if (speed > 0)
			{
			    if (txt.x < -txt.frameWidth)
			    {
			        txt.x = grpTexts[grpTexts.length - 1].x + grpTexts[grpTexts.length - 1].frameWidth + placementOffset;
			        sortTextShit();
			    }
			}
			else
			{
			    if (txt.x > txt.frameWidth * 2)
			    {
			        txt.x = grpTexts[0].x - grpTexts[0].frameWidth - placementOffset;
			        sortTextShit();
			    }
			}
		}

		super.update(elapsed);
	}

	private function sortTextShit():Void
	{
		grpTexts.sort(function(Obj1, Obj2)
        {
			return FlxSort.byValues(-1, Obj1.x, Obj2.x);
		});
	}
}

// unfinished
class AlbumRoll extends FlxObject
{
	public var members:Array<FlxObject> = [];

  	public var albumId:Null<String>;

	private var newAlbumArt:FunkinSprite;
  	private var albumTitle:FlxSprite;

	private var difficultyStars:DifficultyStars;

  	private function set_albumId(value:Null<String>):Null<String>
  	{
  	  	if (this.albumId != value || value == null)
  	  	{
  	  	  	this.albumId = value;
  	  	  	updateAlbum();
  	  	}

  	  	return value;
  	}

	public function new()
	{
		super();
	}

	private function add(a)
	{
		members.push(a);
	}
    private function remove(a)
	{
		members.remove(a);
	}
}

// unfinished
class DifficultyStars extends FlxObject
{
	public var members:Array<FlxObject> = [];

  	/**
  	 * Internal handler var for difficulty... ranges from 0... to 15
  	 * 0 is 1 star... 15 is 0 stars!
  	 */
  	private var curDifficulty:Int = 0;

  	/**
  	 * Range between 0 and 15
  	 */
  	public var difficulty:Int = 1;

  	public var stars:FlxAtlasSprite;

  	public var flames:FreeplayFlames;

  	public function new(x:Float, y:Float)
  	{
  	  	super(x, y);
		
  	  	flames = new FreeplayFlames(0, 0);
  	  	add(flames);
		
  	  	stars = new FlxAnimate(0, 0); // Web port: flixel-animate loader; "diff stars" is the atlas main timeline
  	  	stars.frames = FlxAnimateFrames.fromAnimate(Paths.animateAtlas("menus/freeplay/freeplayStars"));
  	  	stars.anim.addByTimeline("diff stars", stars.library.timeline, null, true);
  	  	stars.anim.play("diff stars");
  	  	add(stars);
  	}

  	public function update(elapsed:Float):Void
  	{
  	  	super.update(elapsed);
		
  	  	// "loops" the current animation
  	  	// for clarity, the animation file looks like
  	  	// frame : stars
  	  	// 0-99: 1 star
  	  	// 100-199: 2 stars
  	  	// ......
  	  	// 1300-1499: 15 stars
  	  	// 1500 : 0 stars
  	  	if (curDifficulty < 15 && stars.anim.curAnim != null && stars.anim.curAnim.curFrame >= (curDifficulty + 1) * 100)
  	  	{
  	  	  	stars.anim.play("diff stars", true, false, curDifficulty * 100);
  	  	}
  	}

  	private function set_difficulty(value:Int):Int
  	{
  	  	difficulty = value;
		
  	  	if (difficulty <= 0)
  	  	{
  	  	  	difficulty = 0;
  	  	  	curDifficulty = 15;
  	  	}
  	  	else if (difficulty <= 15)
  	  	{
  	  	  	difficulty = value;
  	  	  	curDifficulty = difficulty - 1;
  	  	}
  	  	else
  	  	{
  	  	  	difficulty = 15;
  	  	  	curDifficulty = difficulty - 1;
  	  	}
	  
  	  	flameCheck();
	  
  	  	return difficulty;
  	}

  	public function flameCheck():Void
  	{
  	  	if (difficulty > 10) flames.flameCount = difficulty - 10;
  	  	else
  	  	  	flames.flameCount = 0;
  	}

  	private function set_curDifficulty(value:Int):Int
  	{
  	  	curDifficulty = value;
  	  	if (curDifficulty == 15)
  	  	{
  	  	  	stars.anim.play("diff stars", true, false, 1500);
  	  	  	stars.anim.pause();
  	  	}
  	  	else
  	  	{
  	  	  	stars.anim.play("diff stars", true, false, curDifficulty * 100);
  	  	}

  	  	return curDifficulty;
  	}

  	private function add(a)
	{
		members.push(a);
	}
    private function remove(a)
	{
		members.remove(a);
	}
}

// unfinished
class FreeplayFlames extends FlxObject
{
	public var members:Array<FlxObject> = [];

  	private var flameX:Float = 917;
  	private var flameY:Float = 103;
  	private var flameSpreadX:Float = 29;
  	private var flameSpreadY:Float = 6;

  	public var flameCount:Int = 0;
	
  	private var flameTimer:Float = 0.25;

  	public function new(x:Float, y:Float)
  	{
    	super(x, y);

    	for (i in 0...5)
    	{
    	  	var flame:FlxSprite = new FlxSprite(flameX + (flameSpreadX * i), flameY + (flameSpreadY * i));
    	  	flame.frames = Paths.getSparrowAtlas("freeplay/freeplayFlame");
    	  	flame.animation.addByPrefix("flame", "fire loop full instance 1", FlxG.random.int(23, 25), false);
    	  	flame.animation.play("flame");
    	  	flame.visible = false;
    	  	flameCount = 0;

    	  	// sets the loop... maybe better way to do this lol!
    	  	flame.animation.finishCallback = function(_)
			{
    	  	  	flame.animation.play("flame", true, false, 2);
    	  	};
    	  	add(flame);
    	}
  	}

  	private var properPositions:Bool = false;

  	public function update(elapsed:Float):Void
  	{
  	  	super.update(elapsed);
  	  	// doesn't work in create()/new() for some reason
  	  	// so putting it here bwah!
  	  	if (!properPositions)
  	  	{
  	  	  	setFlamePositions();
  	  	  	properPositions = true;
  	  	}
  	}

  	private var timers:Array<FlxTimer> = [];

  	private function set_flameCount(value:Int):Int
  	{
    	// Stop all existing timers.
    	// This fixes a bug where quickly switching difficulties would show flames.
    	for (timer in timers)
    	{
    	  	timer.active = false;
    	  	timer.destroy();
    	  	timers.remove(timer);
    	}

    	this.flameCount = value;
    	var visibleCount:Int = 0;
    	for (i in 0...5)
    	{
    	  	if (members[i] == null) continue;
    	  	var flame:FlxSprite = members[i];
    	  	if (i < flameCount)
    	  	{
    	  	  	if (!flame.visible)
    	  	  	{
    	  	  	  	var nextTimer:FlxTimer = new FlxTimer().start(flameTimer * visibleCount, function(currentTimer:FlxTimer)
					{
    	  	  	  	  	if (i >= this.flameCount)
    	  	  	  	  	{
    	  	  	  	  	  	trace('EARLY EXIT');
    	  	  	  	  	  	return;
    	  	  	  	  	}
    	  	  	  	  	timers.remove(currentTimer);
    	  	  	  	  	flame.animation.play("flame", true);
    	  	  	  	  	flame.visible = true;
    	  	  	  	});
    	  	  	  	timers.push(nextTimer);
				  
    	  	  	  	visibleCount++;
    	  	  	}
    	  	}
    	  	else
    	  	{
    	  	  	flame.visible = false;
    	  	}
    	}
    	return this.flameCount;
  	}

  	private function setFlamePositions()
  	{
  	  	for (i in 0...5)
  	  	{
  	  	  	var flame:FlxSprite = members[i];
  	  	  	flame.x = flameX + (flameSpreadX * i);
  	  	  	flame.y = flameY + (flameSpreadY * i);
  	  	}
  	}

  	private function set_flameX(value:Float):Float
  	{
  	  	this.flameX = value;
  	  	setFlamePositions();
  	  	return this.flameX;
  	}

  	private function set_flameY(value:Float):Float
  	{
  	  	this.flameY = value;
  	  	setFlamePositions();
  	  	return this.flameY;
  	}

  	private function set_flameSpreadX(value:Float):Float
  	{
  	  	this.flameSpreadX = value;
  	  	setFlamePositions();
  	  	return this.flameSpreadX;
  	}

  	private function set_flameSpreadY(value:Float):Float
  	{
  	  	this.flameSpreadY = value;
  	  	setFlamePositions();
  	  	return this.flameSpreadY;
  	}

	private function add(a)
	{
		members.push(a);
	}
    private function remove(a)
	{
		members.remove(a);
	}
}