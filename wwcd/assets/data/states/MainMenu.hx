import funkin.options.OptionsMenu;
// Web port: removed `import funkin.menus.ModSwitchMenu;` (not in the web build)
import funkin.menus.StoryMenuState;
import funkin.menus.FreeplayState;
import funkin.menus.credits.CreditsMain;
import funkin.backend.utils.DiscordUtil;
// Web port: removed `import funkin.editors.EditorPicker;` (not in the web build)
import flixel.addons.display.FlxBackdrop;
import funkin.backend.system.framerate.Framerate;
import funkin.savedata.FunkinSave;
import funkin.backend.scripting.Script;

public static var eyeIntroSeen = false;
var hashtagNostalgiaWarning = false;

var bg:FlxSprite;
var bgTile:FlxBackdrop;
var chainsaw:FlxSprite;
var menuCharacter:FlxSprite;
var menuCharacterEYE:FlxSprite;
var bubby:FlxSprite;
var blackScreen:FlxSprite;
var crumbs:FlxSprite;
var menuItems:FlxTypedGroup<FlxSprite>;

var buttonNames:Array<String> = ["story", "bonus", "settings", "credits"];
var curSelected = 0;

var canDoStuffs:Bool = true;
var typeThingLolz:String = "";
var retroMode:Bool = false;

var lastMouseX:Float = -1;
var lastMouseY:Float = -1;

function create() {
    Script.create(Paths.script("data/global")).load();
	    FlxG.mouse.visible = true;
        Framerate.instance.visible = false;
        Framerate.debugMode = 0;

        CoolUtil.playMenuSong(true);

        bg = new FlxSprite(0,0,Paths.image("menu/main/menuBackground"));
        bg.scale.set(FlxG.width/bg.width, FlxG.width/bg.width);
        bg.screenCenter();
        bg.antialiasing = true;
        bg.scrollFactor.set(0.2, 0.2);
        add(bg);

        bgTile = new FlxBackdrop(Paths.image("menu/menuPattern"));
        bgTile.velocity.set(30,20);
        bgTile.alpha = 0.1;
        bgTile.scale.set(2,2);
        bgTile.color = 0xFF9e0000;
        bgTile.antialiasing = true;
        bgTile.scrollFactor.set(0.3, 0.3);
        add(bgTile);
        
        chainsaw = new FlxSprite(0,0,Paths.image("menu/main/menuChainsaw"));
        chainsaw.scale.set(FlxG.height/chainsaw.height, FlxG.height/chainsaw.height);
        chainsaw.screenCenter();
        chainsaw.scale.set(1.6,1.2);
        chainsaw.x = 190;
        chainsaw.antialiasing = true;
        add(chainsaw);

        crumbs = new FlxSprite(40,37,Paths.image("menu/main/menuCrumbs"));
        crumbs.scale.set(0.92,0.92);
        crumbs.antialiasing = true;
        add(crumbs);

        if (getEnding('OLB_BadEnd') || getEnding('OLB_GoodEnd')) {
            //trace('diddybluid');
            menuCharacter = new FlxSprite(0,0,Paths.image("menu/main/TrueGayFuck"));
        }
        else {
            //trace('normal ahh');
            menuCharacter = new FlxSprite(0,0,Paths.image("menu/main/GayFuck"));
        }

        menuCharacter.scale.set(0.51,0.51);
        menuCharacter.screenCenter();
        menuCharacter.antialiasing = true;
        menuCharacter.scrollFactor.set(0.7, 0.7);
        add(menuCharacter);

        menuItems = new FlxTypedGroup<FlxSprite>();
        add(menuItems);

        for (i in 0...buttonNames.length) {
            var menuItem = new FlxSprite(9, 40 + (i * 150));
            menuItem.frames = Paths.getSparrowAtlas('menu/main/menuNugs');
            menuItem.antialiasing = true;

            menuItem.updateHitbox();
            menuItem.origin.set(menuItem.width / 5, menuItem.height / 2);

            if (i == 1 || i == 3) { menuItem.x = menuItem.x+180; }
            if (i == 1) { menuItem.y = menuItem.y+10; }
            if (i == 2) { menuItem.y = menuItem.y+18; }
            if (i == 0){ menuItem.x = menuItem.x+20;}
            if (i == 3) { menuItem.y = menuItem.y-40; menuItem.x = menuItem.x+50; }

            var buttonName = buttonNames[i];
            menuItem.animation.addByPrefix(buttonName + '1', buttonName + '1', 24, false); // idle animation
            menuItem.animation.addByPrefix(buttonName + '2', buttonName + '2', 24, false); // hover animation
            menuItem.animation.addByPrefix(buttonName + '3', buttonName + '3', 24, false); // click animation

            menuItem.animation.play(buttonName + '1');
            menuItem.updateHitbox();
            menuItem.ID = i;
            menuItems.add(menuItem);
        }

        blackScreen = new FlxSprite(0, 0).makeGraphic(FlxG.width, FlxG.height, FlxColor.BLACK);
        blackScreen.alpha = 1;
        blackScreen.scrollFactor.set(0, 0);
        add(blackScreen);
        

        if (getEnding('OLB_BadEnd') || getEnding('OLB_GoodEnd')) {
            menuCharacterEYE = new FlxSprite(0,0,Paths.image("menu/main/Diddyblud"));
        }
        else {
            menuCharacterEYE = new FlxSprite(0,0,Paths.image("menu/main/Skibbyblud"));
        }

        menuCharacterEYE.scale.set(0.51,0.51);
        menuCharacterEYE.alpha = 0;
        menuCharacterEYE.screenCenter();
        menuCharacterEYE.antialiasing = true;
        menuCharacterEYE.scrollFactor.set(0.7, 0.7);
        add(menuCharacterEYE);
        
        bubby = new FlxSprite(-600, 250 ,Paths.image("menu/main/bubby"));
        bubby.scale.set(0.2,0.2);
        bubby.antialiasing = true;
        add(bubby);


        changeSelection(0);

        FlxG.stage.window.onTextInput.add(onType);
    }


function postCreate(){
    if (eyeIntroSeen == false){
        canDoStuffs = false;

        new FlxTimer().start(0.5, function(tmr:FlxTimer){
            FlxTween.tween(menuCharacterEYE, {alpha: 1}, 1, {ease:FlxEase.quadInOut});
        });
        new FlxTimer().start(10, function(tmr:FlxTimer){
            FlxTween.tween(blackScreen, {alpha: 0}, 1, {ease:FlxEase.quadInOut});
            eyeIntroSeen = true;
            canDoStuffs = true;
        });
    } else {
        blackScreen.alpha = 0;
    }
}

function postUpdate() {
    
    if (canDoStuffs){

        var hoveredButtonID:Int = -1;
        for (daButton in menuItems.members) {
            if (FlxG.mouse.overlaps(daButton)) {
                hoveredButtonID = daButton.ID;
            }
        }

        var mouseMoved:Bool = (FlxG.mouse.x != lastMouseX || FlxG.mouse.y != lastMouseY);
        
        if (mouseMoved) {
            if (hoveredButtonID != -1 && hoveredButtonID != curSelected) {
                curSelected = hoveredButtonID;
                changeSelection(0);
            }
        }

        lastMouseX = FlxG.mouse.x;
        lastMouseY = FlxG.mouse.y;

        if (hoveredButtonID != -1 && FlxG.mouse.justPressed) {
			selectOption();
		}

        if (controls.UP_P) changeSelection(-1);
        if (controls.DOWN_P) changeSelection(1);

        if (FlxG.mouse.wheel > 0) changeSelection(-1);
        if (FlxG.mouse.wheel < 0) changeSelection(1);

		if (controls.ACCEPT) {
			selectOption();
		}
        } 
        else {
            if (eyeIntroSeen == false){
                if (FlxG.keys.justPressed.ANY) {
                    FlxTween.tween(blackScreen, {alpha: 0}, 1, {ease:FlxEase.quadInOut});
                    eyeIntroSeen = true;
                    canDoStuffs = true;
                }
            }
        }


    // Web port: the 7 (editors) and Tab (mod switcher) shortcuts were removed; neither exists in the web build.
}


function selectOption() {
    FlxG.sound.play(Paths.sound("menu/confirm"));
    var chompsound = FlxG.sound.play(Paths.sound("menu/chomp"));
    chompsound.volume = 0.1;
    var daButton:FlxSprite = menuItems.members[curSelected];
    daButton.animation.play(buttonNames[curSelected] + '3');

    FlxTween.tween(daButton.scale, {x: 1.05, y: 0.9}, 0.15, {ease: FlxEase.circOut, type: FlxTween.BACKWARD});

    

        if (buttonNames[curSelected] == "story") {
            canDoStuffs = false;
            new FlxTimer().start(0.7, function(tmr:FlxTimer) {
                FlxG.switchState(new StoryMenuState());
            });
        }
        if (buttonNames[curSelected] == "bonus") {
            canDoStuffs = false;
            new FlxTimer().start(0.7, function(tmr:FlxTimer) {
                FlxG.switchState(new FreeplayState());
            });
        }
        if (buttonNames[curSelected] == "settings") {
            canDoStuffs = false;
            new FlxTimer().start(0.7, function(tmr:FlxTimer) {
                FlxG.switchState(new OptionsMenu());
            });
        }
        if (buttonNames[curSelected] == "credits") {
            new FlxTimer().start(0.2, function(tmr:FlxTimer) {
            //FlxG.switchState(new CreditsMain());
            CoolUtil.openURL('https://docs.google.com/document/d/1gyHwi1ziJ9a2A7vX39XaZMBOcokJKWuAMGM1MZ8v1r4/');
            });
        }
}

function changeSelection(change:Int = 0) {
    var sound = FlxG.sound.play(Paths.sound("menu/scroll"));
    sound.pitch = FlxG.random.float(0.8, 1.2);
    sound.volume = 0.7;
    curSelected += change;

    if (curSelected < 0)
        curSelected = buttonNames.length - 1;
    if (curSelected >= buttonNames.length)
        curSelected = 0;

    for (daButton in menuItems.members) {
        FlxTween.cancelTweensOf(daButton.scale);

        if (daButton.ID == curSelected) {
            daButton.animation.play(buttonNames[daButton.ID] + '2');
            FlxTween.tween(daButton.scale, {x: 0.95, y: 0.95}, 0.2, {ease: FlxEase.expoOut});
        } else {
            daButton.animation.play(buttonNames[daButton.ID] + '1');
            FlxTween.tween(daButton.scale, {x: 0.9, y: 0.9}, 0.2, {ease: FlxEase.expoOut});
        }
    }
}

var webSecretTaps:Int = 0; // Web port
function update(elapsed:Float) {
	if (canDoStuffs && FlxG.mouse.justPressed && menuCharacter != null && FlxG.mouse.overlaps(menuCharacter)) {
		var onButton = false;
		for (b in menuItems.members) if (FlxG.mouse.overlaps(b)) onButton = true;
		if (!onButton && ++webSecretTaps >= 5) { webSecretTaps = 0; onType("soccer"); } // Web port: 5 taps = typing "soccer"
	}
	FlxG.camera.scroll.x = FlxMath.lerp(FlxG.camera.scroll.x, (FlxG.mouse.screenX - (FlxG.width / 2)) * 0.01, (1 / 30) * 240 * elapsed);
	FlxG.camera.scroll.y = FlxMath.lerp(FlxG.camera.scroll.y, (FlxG.mouse.screenY - 6 - (FlxG.height / 2)) * 0.01, (1 / 30) * 240 * elapsed);
}

function destroy() {
    FlxG.stage.window.onTextInput.remove(onType);

    if (retroMode == true) {
    if (FlxG.sound.music != null) FlxG.sound.music.stop();
    FlxG.sound.playMusic(Paths.music("freakyMenu"), 1, true);
    }
}


function onType(text:String) {
    typeThingLolz += text.toLowerCase();

    if (typeThingLolz.length > 20) {
        typeThingLolz = typeThingLolz.substring(typeThingLolz.length - 20);
    }

    if (StringTools.endsWith(typeThingLolz, "soccer")) {
        typeThingLolz = "";

        canDoStuffs = false;
        FlxG.stage.window.onTextInput.remove(onType);
        FlxG.switchState(new ModState("soccer/SoccerMenu"));
    }

    if (StringTools.endsWith(typeThingLolz, "retro")) {
        typeThingLolz = "";
        FlxG.sound.play(Paths.sound("menu/confirm"));
        
        menuCharacter.loadGraphic(Paths.image("menu/main/OldFuck"));
        menuCharacterEYE.visible = false;
        retroMode = true;
        if (FlxG.sound.music != null) FlxG.sound.music.stop();
        FlxG.sound.playMusic(Paths.music("freakyMenuOld"), 1, true);
    }

    if (StringTools.endsWith(typeThingLolz, "bubby")) {
        bubby.x = -600;
        FlxTween.tween(bubby, {x: 1100}, 0.6, {ease:FlxEase.linear});

        var sound = FlxG.sound.play(Paths.sound("soccer/chars/Bubby" + "_" + FlxG.random.int(1, 5)));
        sound.pitch = FlxG.random.float(0.85, 1.15);
        sound.volume = 1.4;
    }
}