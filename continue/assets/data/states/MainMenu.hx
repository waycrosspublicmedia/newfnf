import openfl.system.System;
import web.GameplayModifiersMenu;

import funkin.options.OptionsMenu;
import funkin.menus.credits.CreditsMain;

import flixel.effects.FlxFlicker;
import flixel.addons.display.FlxBackdrop;
import flixel.text.FlxTextBorderStyle;
import lime.graphics.Image;
import funkin.backend.utils.DiscordUtil;

var options:Array<String> = ["START GAME", "OPTIONS", "CREDITS"];

var curSelected:Int = 0;

var canAccessDebugMenus:Bool = false; // if you are lurking in the code you can switch this to "true" to enable the editors, just press 7 in the main menu to access them

function create() {
	DiscordUtil.changePresenceAdvanced({
		state: "MENU",
		details: "",
		largeImageText: "continue.",
		largeImageKey: "menu"
	});

	FlxG.save.data.menuReset = false;

	window.title = 'Continue V2 Fan-Playable';

	if (FlxG.save.data.continueBeat == true)
		FlxG.sound.playMusic(Paths.music('menuEvil'), 0.7, true);
	else
		FlxG.sound.playMusic(Paths.music('menu'), 0.7, true);

	FlxG.sound.music.persist = true;

	menuItems = new FlxTypedGroup();

	verTxt = new FlxText(1050, 0, 0, 'Ported by Diesmos Games - Build 13 - 2026-12-23 17:01', 24, false);
	verTxt.setFormat(Paths.font("sonic-1-hud-font.otf"), 16, FlxColor.GRAY, "right");
	verTxt.scrollFactor.set();

	title = new FlxSprite(50, 25).loadGraphic(Paths.image('menus/mainmenu/Title'));
   title.antialiasing = false;

	if (FlxG.save.data.continueBeat == true) {
		clouds = new FlxBackdrop(Paths.image('stages/continue/clouds'));
		clouds.x = -200;
		clouds.y = 200;
		clouds.scale.set(4, 4);
		clouds.antialiasing = false;
		clouds.velocity.x = -300;
		add(clouds);

		moutains = new FlxSprite(-200, 100).loadGraphic(Paths.image('stages/continue/moutains'));
		moutains.scale.set(4, 4);
		moutains.antialiasing = false;
		add(moutains);

		ground = new FlxSprite(-200, 100).loadGraphic(Paths.image('stages/continue/ground'));
		ground.scale.set(4, 4);
		ground.antialiasing = false;
		add(ground);

		tree = new FlxSprite(-200, 100).loadGraphic(Paths.image('stages/continue/tree'));
		tree.scale.set(4, 4);
		tree.antialiasing = false;
		add(tree);

		sonic = new FlxSprite(198, 402).loadGraphic(Paths.image('menus/mainmenu/sonic'));
		sonic.scale.set(0.75, 0.75);
		sonic.antialiasing = false;
	}
	else {
		sonic = new FlxSprite(275, 400);
		sonic.frames = Paths.getSparrowAtlas("menus/mainmenu/sonicwait");
		sonic.animation.addByPrefix('idle', 'idle', 6, true);
		sonic.animation.play('idle');
		sonic.scale.set(4, 4);
		sonic.antialiasing = false;
	}
  
	if (FlxG.save.data.continueBeat == true) {
		bg = new FlxSprite(850, 250).loadGraphic(Paths.image('menus/mainmenu/bgScary'));
		bg.color = FlxColor.RED;
	}
	else {
		bg = new FlxSprite(850, 250).loadGraphic(Paths.image('menus/mainmenu/bg'));
		bg.color = FlxColor.GRAY;
	}
		

	bg.antialiasing = false;
	bg.scale.set(3.5, 3.5);
	add(bg);

	line = new FlxSprite(595).makeGraphic(10, 725, FlxColor.GRAY);
	add(line);

	for (i in 0...options.length) {
		if (i == 0) {
			optionTxt = new FlxText(725, 200, 0, options[i]);
			optionTxt.scrollFactor.set();
			optionTxt.ID = i;
			optionTxt.setFormat(Paths.font("sonic-1-title-card.ttf"), 48, FlxColor.WHITE, "left", FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
			optionTxt.borderSize = 2;

			bar = new FlxSprite(optionTxt.x + 225, optionTxt.y + 50).loadGraphic(Paths.image('menus/mainmenu/underbar'));
  			bar.antialiasing = false;
			bar.scale.set(3, 3);
			add(bar);

			menuItems.add(optionTxt);
		}
		else if (i == 4) {
			optionTxt = new FlxText(775, 620, 0, options[i]);
			optionTxt.scrollFactor.set();
			optionTxt.ID = i;
			optionTxt.setFormat(Paths.font("sonic-1-title-card.ttf"), 28, FlxColor.WHITE, "left", FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
			optionTxt.borderSize = 2;

			bar = new FlxSprite(optionTxt.x + 225, optionTxt.y + 30).loadGraphic(Paths.image('menus/mainmenu/underbar'));
  			bar.antialiasing = false;
			bar.scale.set(3, 3);
			add(bar);

			menuItems.add(optionTxt);
		}
		else {
			optionTxt = new FlxText(775, 340 + (i * 60), 0, options[i]);
			optionTxt.scrollFactor.set();
			optionTxt.ID = i;
			optionTxt.setFormat(Paths.font("sonic-1-title-card.ttf"), 28, FlxColor.WHITE, "left", FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
			optionTxt.borderSize = 2;
			
			bar = new FlxSprite(optionTxt.x + 225, optionTxt.y + 30).loadGraphic(Paths.image('menus/mainmenu/underbar'));
  			bar.antialiasing = false;
			bar.scale.set(3, 3);
			add(bar);

			menuItems.add(optionTxt);
		}
	}

	for (menuOpt in [verTxt, title, sonic]) {
		add(menuOpt);
	}
	add(menuItems);

	redvg = new FlxSprite().loadGraphic(Paths.image('menus/redvg'));
	redvg.screenCenter();
	redvg.alpha = 0;
	add(redvg);

	black = new FlxSprite(600).makeGraphic(150, 150, FlxColor.BLACK);
	black.alpha = 0;
	black.scale.set(10, 10);
	add(black);

    var ctrlHint=new FlxText(650,675,600,"PRESS CTRL - GAMEPLAY MODIFIERS",18);
    ctrlHint.setFormat(Paths.font("sonic-1-hud-font.otf"),18,FlxColor.WHITE,"center");
    ctrlHint.scrollFactor.set();add(ctrlHint);
	changeItem();
}

var selectedSomethin:Bool = false;

var webBackToTitle:Bool = false;
function update(elapsed){
	// Web port: Back (Esc or the V-Slice back button) returns to the title screen, like the base main menu.
	if (controls.BACK && !webBackToTitle) { webBackToTitle = true; FlxG.switchState(new funkin.menus.TitleState()); return; }
 if (!selectedSomethin && FlxG.keys.justPressed.CONTROL) {openSubState(new GameplayModifiersMenu());return;}
 if (subState!=null)return;

	if (!selectedSomethin) {

		var daChoice:String = options[curSelected];

		if (controls.UP_P)
			changeItem(-1);
		if (controls.DOWN_P)
			changeItem(1);

		if (controls.ACCEPT) {
			selectedSomethin = true;
			FlxG.sound.play(Paths.sound('confirm'));

			var daChoice:String = options[curSelected];

			switch (daChoice) {
				case 'START GAME': 
					if (FlxG.save.data.continueBeat == true) {
						FlxFlicker.flicker(menuItems.members[curSelected], 2, Options.flashingMenu ? 0.06 : 0.15, false, false, function(flick:FlxFlicker) {
							PlayState.isStoryMode=false;
                            PlayState.loadSong('continue', 'Hard');
							FlxG.switchState(new PlayState());
						});
					}
					else {
						FlxFlicker.flicker(menuItems.members[curSelected], 5, Options.flashingMenu ? 0.06 : 0.15, false, false, function(flick:FlxFlicker) {
							PlayState.isStoryMode=false;
                            PlayState.loadSong('continue', 'Hard');
							FlxG.switchState(new PlayState());
						});
						FlxTween.tween(redvg, {alpha: 1}, 3, {onComplete: function() {
								black.alpha = 1;
						}});
						FlxTween.num(0.7, 0, 3, {}, (i:Float) -> {FlxG.sound.music.volume = i;});
					}

				case 'OPTIONS': 
					FlxFlicker.flicker(menuItems.members[curSelected], 1, Options.flashingMenu ? 0.06 : 0.15, false, false, function(flick:FlxFlicker) {
						FlxG.switchState(new OptionsMenu());
					});

				case 'CREDITS': 
					FlxFlicker.flicker(menuItems.members[curSelected], 1, Options.flashingMenu ? 0.06 : 0.15, false, false, function(flick:FlxFlicker) {
						FlxG.switchState(new CreditsMain());
					});
			}
		}
	}
}

function changeItem(change:Int = 0) {
	curSelected = FlxMath.wrap(curSelected + change, 0, options.length - 1);
	
	FlxG.sound.play(Paths.sound('scroll'), 0.7);

	for (item in menuItems.members) {
		item.color = FlxColor.WHITE;
		if (item.ID == curSelected) {
			item.color = FlxColor.YELLOW;
		}
	}
}