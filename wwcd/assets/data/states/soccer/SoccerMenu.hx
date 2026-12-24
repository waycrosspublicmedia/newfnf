import flixel.text.FlxTextBorderStyle;
import flixel.group.FlxGroup;
import flixel.util.FlxSave;

var options = ["Enter to play!", "Change skin"];
var curSelected = 0;
var menuItems = []; 

var fuckerOpened:Bool = false;
var skinPanelGroup:FlxGroup; 
var skinBox:FlxSprite; 
var skinNameText:FlxText;

var skins = [
    {name: "Jimmy", color: 0xFF47A6FF},
    {name: "Ollie", color: 0xFF00AA99},
    {name: "Duncan", color: 0xFF606060},
    {name: "TrifleJimmy", color: 0xFF00578F},
    {name: "Oxaya", color: 0xFFFFD700},
    {name: "Bubby", color: 0xFF9A3F2A}
];
var curSkin = 0;
var weirdChance = 0;

function create() {
    save = new FlxSave();
    save.bind("WwcdSave");

	FlxG.mouse.visible = false;

    if (save.data.jimmySkin == null) {
        save.data.jimmySkin = 0;
        save.flush();
    }
    curSkin = save.data.jimmySkin;

    if (FlxG.sound.music != null) FlxG.sound.music.stop();
    weirdChance = FlxG.random.int(1, 100);
    trace(weirdChance);

    if (weirdChance == 67) {
        FlxG.sound.playMusic(Paths.music("soccerWeird"), 1, true);
    } else {
        FlxG.sound.playMusic(Paths.music("soccerTime"), 1, true);
    }
    
    bg = new FlxSprite(0,0,Paths.image("soccer/menubg"));
    bg.scale.set(FlxG.width/bg.width, FlxG.width/bg.width);
    bg.screenCenter();
    add(bg);

    var logo = new FlxSprite(0,0,Paths.image("soccer/logo"));
    logo.scale.set(0.67,0.67);
    logo.screenCenter();
    logo.y = -100;
    add(logo);

    if (save.data.soccerHighScore == null) save.data.soccerHighScore = 0;
    if (save.data.soccerMostWins == null) save.data.soccerMostWins = 0;

    var highScoreTxt = new FlxText(-400, 250, FlxG.width, "High Score: " + formatScore(save.data.soccerHighScore), 32);
    highScoreTxt.setFormat(Paths.font("MDP.ttf"), 32, 0xFF00578F, "center", FlxTextBorderStyle.OUTLINE, 0xFFFFFFFF);
    add(highScoreTxt);

    var mostWinsTxt = new FlxText(-400, 290, FlxG.width, "Most Wins: " + formatScore(save.data.soccerMostWins), 32);
    mostWinsTxt.setFormat(Paths.font("MDP.ttf"), 32, 0xFFFFAE36, "center", FlxTextBorderStyle.OUTLINE, 0xFFFFFFFF);
    add(mostWinsTxt);

    for (i in 0...options.length) {
        var txt = new FlxText(0, 500 + (i * 100), FlxG.width, options[i], 32);
        txt.setFormat(Paths.font("MDP.ttf"), 48, 0xFF000000, "center");
        txt.ID = i;
        add(txt);
        menuItems.push(txt);
    }

    setupSkinPanel();
    
    changeSelection(0);
}

function setupSkinPanel() {
    skinPanelGroup = new FlxGroup();

	blackScreen = new FlxSprite(0, 0).makeGraphic(FlxG.width, FlxG.height, FlxColor.BLACK);
    blackScreen.alpha = 0.7;
    skinPanelGroup.add(blackScreen);

    var panelBg = new FlxSprite().makeGraphic(500, 300, 0xFFBBBBBB);
    panelBg.screenCenter();
    skinPanelGroup.add(panelBg);

    var title = new FlxText(0, panelBg.y + 20, FlxG.width, "SKINS", 48);
    title.setFormat(Paths.font("MDP.ttf"), 48, 0xFF000000, "center");
    skinPanelGroup.add(title);


    skinBox = new FlxSprite();
    skinBox.frames = Paths.getSparrowAtlas("soccer/icons");
    skinBox.animation.addByPrefix("Jimmy", "Jimmy", 0, false);
    skinBox.animation.addByPrefix("TrifleJimmy", "TrifleJimmy", 0, false);
    skinBox.animation.addByPrefix("Ollie", "Ollie", 0, false);
    skinBox.animation.addByPrefix("Duncan", "Duncan", 0, false);
    skinBox.animation.addByPrefix("Oxaya", "Oxaya", 0, false);
    skinBox.animation.addByPrefix("Bubby", "Bubby", 0, false);
    skinBox.screenCenter(); 
    skinPanelGroup.add(skinBox);

    skinNameText = new FlxText(0, skinBox.y + 150, FlxG.width, "", 32);
    skinNameText.setFormat(Paths.font("MDP.ttf"), 32, 0xFF000000, "center");
    skinPanelGroup.add(skinNameText);

    var leftArrow = new FlxText(skinBox.x - 50, skinBox.y + 50, 0, "<", 48);
    leftArrow.color = 0xFF000000;
    skinPanelGroup.add(leftArrow);

    var rightArrow = new FlxText(skinBox.x + 150, skinBox.y + 50, 0, ">", 48);
    rightArrow.color = 0xFF000000;
    skinPanelGroup.add(rightArrow);

    add(skinPanelGroup);
    skinPanelGroup.visible = false;
    updateSkinVisuals();
}

function update(elapsed) {
    if (fuckerOpened) {
        if (controls.LEFT_P) changeSkin(-1);
        if (controls.RIGHT_P) changeSkin(1);
        
        if (controls.BACK || (controls.ACCEPT && fuckerOpened)) {
            var sound = FlxG.sound.play(Paths.sound("soccer/select/" + skins[curSkin].name));
            closeSkinPanel();
        }
        return;
    }

    if (controls.UP_P) changeSelection(-1);
    if (controls.DOWN_P) changeSelection(1);

    if (controls.ACCEPT) {
        if (curSelected == 0) {
            FlxG.switchState(new ModState("soccer/SoccerModeSelect"));
        } else {
            openSkinPanel();
        }
    }
    
    if (controls.BACK) {
        FlxG.sound.playMusic(Paths.music("freakyMenu"));
        FlxG.switchState(new MainMenuState());
    }
}

function changeSelection(change) {
    var sound = FlxG.sound.play(Paths.sound("menu/scroll"));
    sound.pitch = FlxG.random.float(0.8, 1.2);
    sound.volume = 0.7;

    curSelected += change;
    if (curSelected < 0) curSelected = options.length - 1;
    if (curSelected >= options.length) curSelected = 0;

    for (item in menuItems) {
        if (item.ID == curSelected) {
            item.text = "- " + options[item.ID];
            item.alpha = 1;
        } else {
            item.text = options[item.ID];
            item.alpha = 0.6;
        }
    }
}

function openSkinPanel() {
    fuckerOpened = true;
    skinPanelGroup.visible = true;
    updateSkinVisuals();
}

function closeSkinPanel() {
    fuckerOpened = false;
    skinPanelGroup.visible = false;
    FlxG.sound.play(Paths.sound("confirmMenu"));
}

function changeSkin(change) {
    curSkin += change;
    if (curSkin < 0) curSkin = skins.length - 1;
    if (curSkin >= skins.length) curSkin = 0;
    
    var sound = FlxG.sound.play(Paths.sound("menu/scroll"));
    sound.pitch = FlxG.random.float(0.8, 1.2);
    sound.volume = 0.7;
    
    save.data.jimmySkin = curSkin;
    save.flush();
    
    updateSkinVisuals();
}

function updateSkinVisuals() {
    skinBox.animation.play(skins[curSkin].name);
    skinNameText.text = "Selected: " + skins[curSkin].name;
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