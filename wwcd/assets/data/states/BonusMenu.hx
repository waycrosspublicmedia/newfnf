import funkin.backend.utils.CoolUtil;
import funkin.savedata.FunkinSave;
import openfl.display.BitmapData;
import flixel.math.FlxRect;
import openfl.geom.Rectangle;
import flixel.addons.display.FlxBackdrop;

var songNames:Array<String> = [
    "To You",
    null, null,
    null, null, null,
    null, null, null, null
];

var buttonFags:FlxTypedGroup<FlxSprite>;
var songTitleText:FlxText;
var highscoreText:FlxText;
var selectionMade:Bool = false;

var lastMouseX:Float = -1;
var lastMouseY:Float = -1;

var unlockedColumns:Array<Bool> = [false, false, false, false];

var columnThings:Array<Array<Int>> = [
    [0],
    [1, 2],
    [3, 4, 5],
    [6, 7, 8, 9]
];

var curColumn:Int = 0;
var curItemInColumn:Int = 0;
var curSelectedActually:Int = 0;

//is there an easier way to do this or what
var whereButtongsGoeBro:Array<{up:Null<Int>, down:Null<Int>, left:Null<Int>, right:Null<Int>}> = [
    // redd
    {up: null, down: null, left: 7, right: 1},
    // gren
    {up: null, down: 2,    left: 0,    right: 3},
    {up: 1,    down: null, left: 0,    right: 5},
    // blueeee
    {up: null, down: 5,    left: 1,    right: 4},
    {up: null, down: 5,    left: 3,    right: 6},
    {up: 3,    down: null, left: 2,    right: 8},
    // purple
    {up: null, down: 8,    left: 4,    right: 7},
    {up: null, down: 9,    left: 6,    right: 0},
    {up: 6,    down: null, left: 5,    right: 9},
    {up: 7,    down: null, left: 8,    right: 0}
];


function create() {
	CoolUtil.playMenuSong(true);

    if (getEnding('OLB_BadEnd') || getEnding('OLB_GoodEnd')){
        unlockedColumns[0] = true;
    }

	var panelWidth:Int = Std.int(FlxG.width / 4);
	var panelHeight:Int = FlxG.height - 140;

	var red_top = 0xFF2C1013, red_bottom = 0xFF6D0A32;
	var green_top = 0xFF192D1A, green_bottom = 0xFF336114;
	var blue_top = 0xFF1B1B35, blue_bottom = 0xFF0D4C56;
	var purple_top = 0xFF1F1126, purple_bottom = 0xFF511354;

	var bg_red:FlxSprite = makeDatGradieBoi(panelWidth, panelHeight, red_top, red_bottom);
	bg_red.x = 0;
	bg_red.y = 140;

	var bg_green:FlxSprite = makeDatGradieBoi(panelWidth, panelHeight, green_top, green_bottom);
	bg_green.x = panelWidth * 1;
	bg_green.y = 140;

	var bg_blue:FlxSprite = makeDatGradieBoi(panelWidth, panelHeight, blue_top, blue_bottom);
	bg_blue.x = panelWidth * 2;
	bg_blue.y = 140;

	var bg_purple:FlxSprite = makeDatGradieBoi(panelWidth, panelHeight, purple_top, purple_bottom);
	bg_purple.x = panelWidth * 3;
	bg_purple.y = 140;

	add(bg_red);
	add(bg_green);
	add(bg_blue);
	add(bg_purple);

	var bgTile:FlxBackdrop;
	bgTile = new FlxBackdrop(Paths.image("menu/menuPattern"));
	bgTile.color = FlxColor.BLACK;
	bgTile.scale.set(2, 2);
	bgTile.velocity.set(30, 20);
	bgTile.alpha = 0.15;
	bgTile.antialiasing = true;
	add(bgTile);

	buttonFags = new FlxTypedGroup<FlxSprite>();
	add(buttonFags);

	for (i in 0...songNames.length) {
		var columnDih = -1;
		var itemIdx = -1;
		var itemsInCol = 0;

		for (c in 0...columnThings.length) {
			var idkLmao = columnThings[c].indexOf(i);
			if (idkLmao != -1) {
				columnDih = c;
				itemIdx = idkLmao;
				itemsInCol = columnThings[c].length;
				break;
			}
		}

		var isUnlocked = (columnDih != -1 && unlockedColumns[columnDih]);
		var button = new FunkinSprite().loadGraphic(Paths.image('menu/bonus/' + (isUnlocked && songNames[i] != null ? songNames[i] : 'null')));
		button.antialiasing = true;
		button.scale.set(0.47, 0.47);
		button.alpha = 0.6;
		button.ID = i;
		buttonFags.add(button);
		button.updateHitbox();

		if (columnDih != -1) {
			var panelCenterX = (panelWidth * columnDih) + (panelWidth / 2);
			var panelCenterY = 440;

			// the blue TRIFLETUMBS!
			if (columnDih == 2) {
				var xOffset:Float = 75;
				var yOffset:Float = 80;

				if (itemIdx == 0) {
					button.x = panelCenterX - xOffset - (button.width / 2);
					button.y = panelCenterY - yOffset - (button.height / 2);
				} else if (itemIdx == 1) {
					button.x = panelCenterX + xOffset - (button.width / 2);
					button.y = panelCenterY - yOffset - (button.height / 2);
				} else {
					button.x = panelCenterX - (button.width / 2);
					button.y = panelCenterY + yOffset - (button.height / 2);
				}
			}
			// purple ahh bluddies
			else if (columnDih == 3) {
				var xOffset:Float = 75;
				var yOffset:Float = 80;

				if (itemIdx == 0) {
					button.x = panelCenterX - xOffset - (button.width / 2);
					button.y = panelCenterY - yOffset - (button.height / 2);
				} else if (itemIdx == 1) {
					button.x = panelCenterX + xOffset - (button.width / 2);
					button.y = panelCenterY - yOffset - (button.height / 2);
				} else if (itemIdx == 2) {
					button.x = panelCenterX - xOffset - (button.width / 2);
					button.y = panelCenterY + yOffset - (button.height / 2);
				} else {
					button.x = panelCenterX + xOffset - (button.width / 2);
					button.y = panelCenterY + yOffset - (button.height / 2);
				}
			}
			// those other bludsauces
			else {
				var vertSpacing:Float = 170;
				var totalColumnHeight:Float = (itemsInCol - 1) * vertSpacing;
				var startY:Float = panelCenterY - (totalColumnHeight / 2) - (button.height / 2);

				button.x = panelCenterX - (button.width / 2);
				button.y = startY + (itemIdx * vertSpacing);
			}
		}
	}

	var topBar = new FlxSprite().makeGraphic(FlxG.width, 140, 0xFF000000);
	add(topBar);

	songTitleText = new FunkinText(0, 20, FlxG.width, "???");
	songTitleText.setFormat(Paths.font("MDP.ttf"), 64, FlxColor.WHITE, "center");
	songTitleText.antialiasing = true;
	add(songTitleText);

	highscoreText = new FunkinText(0, songTitleText.y + 70, FlxG.width, "HIGH SCORE: 0");
	highscoreText.setFormat(Paths.font("MDP.ttf"), 32, FlxColor.WHITE, "center");
	highscoreText.antialiasing = true;
	add(highscoreText);

    changeSelection(0, "left");
	changeSelection(0, "right");
}



function update(elapsed:Float) {
	var mouseMoved:Bool = (FlxG.mouse.x != lastMouseX || FlxG.mouse.y != lastMouseY);

	if (mouseMoved) {
		var hoveredButtonID:Int = -1;
		for (button in buttonFags.members) {
			if (FlxG.mouse.overlaps(button)) {
				hoveredButtonID = button.ID;
			}
		}

		if (hoveredButtonID != -1 && hoveredButtonID != curSelectedActually) {
			changeSelection(hoveredButtonID, "mouse");
		}
	}

	lastMouseX = FlxG.mouse.x;
	lastMouseY = FlxG.mouse.y;

	if (controls.RIGHT_P)
		changeSelection(0, "right");
	if (controls.LEFT_P)
		changeSelection(0, "left");
	if (controls.DOWN_P)
		changeSelection(0, "down");
	if (controls.UP_P)
		changeSelection(0, "up");

	if (controls.ACCEPT || FlxG.mouse.justPressed) {
		selectOption();
	}
	if (controls.BACK || FlxG.mouse.justPressedRight) {
		FlxG.switchState(new MainMenuState());
	}
}

function changeSelection(newID:Int, direction:String) {
	if (selectionMade)
		return;

	var oldSelected = curSelectedActually;

	if (direction == "mouse") {
		curSelectedActually = newID;
	} else
	{
		var destination:Null<Int> = null;
		switch (direction) {
			case "up":
				destination = whereButtongsGoeBro[curSelectedActually].up;
			case "down":
				destination = whereButtongsGoeBro[curSelectedActually].down;
			case "left":
				destination = whereButtongsGoeBro[curSelectedActually].left;
			case "right":
				destination = whereButtongsGoeBro[curSelectedActually].right;
		}

		if (destination != null) {
			curSelectedActually = destination;
		}
	}

	for (button in buttonFags.members) {
		FlxTween.cancelTweensOf(button.scale);
		if (button.ID == curSelectedActually) {
			button.alpha = 1.0;
			FlxTween.tween(button.scale, {x: 0.47, y: 0.47}, 0.2, {ease: FlxEase.circOut});
		} else {
			button.alpha = 0.6;
			FlxTween.tween(button.scale, {x: 0.4, y: 0.4}, 0.2, {ease: FlxEase.circOut});
		}
	}

	if (oldSelected == curSelectedActually)
		return;

	var sound = FlxG.sound.play(Paths.sound("menu/scroll"));
	sound.pitch = FlxG.random.float(0.8, 1.2);
	sound.volume = 0.7;

	for (c in 0...columnThings.length) {
		var indexInColumn = columnThings[c].indexOf(curSelectedActually);
		if (indexInColumn != -1) {
			curColumn = c;
			curItemInColumn = indexInColumn;
			break;
		}
	}

	if (songNames[curSelectedActually] != null) {
		var score:Int = FunkinSave.getSongHighscore(songNames[curSelectedActually], 'hard').score;
		if (score != 0) {
			songTitleText.text = songNames[curSelectedActually];
		} else {
			songTitleText.text = "???";
		}
		
		highscoreText.text = 'HIGH SCORE: ' + formatScore(score);

		if (unlockedColumns[curColumn] == false) {
			songTitleText.text = "???";
			highscoreText.text = "Song is locked!";
		}
	} else {
		songTitleText.text = "Coming Soon!";
		highscoreText.text = "...probably";
	}
}

function selectOption() {
	if (!selectionMade && songNames[curSelectedActually] != null && unlockedColumns[curColumn] == true) {
		selectionMade = true;
		PlayState.loadSong(songNames[curSelectedActually], 'hard');
		FlxG.sound.play(Paths.sound('menu/confirm'));
		FlxG.camera.fade(FlxColor.BLACK, 0.5, false, () -> {
			FlxG.switchState(new PlayState());
		});
		FlxG.sound.music.fadeOut(0.5);
	} else {
		FlxG.sound.play(Paths.sound('menu/buzzer'));
	}
}

function makeDatGradieBoi(width:Int, height:Int, colorTop:FlxColor, colorBottom:FlxColor):FlxSprite {
	var bimapHaha = new BitmapData(width, height, true, 0x00000000);

	for (y in 0...height) {
		bimapHaha.fillRect(new Rectangle(0, y, width, 1), FlxColor.interpolate(colorTop, colorBottom, y / (height - 1)));
	}

	var sprite = new FlxSprite();
	sprite.loadGraphic(bimapHaha);
	return sprite;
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