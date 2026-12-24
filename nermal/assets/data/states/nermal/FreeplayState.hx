import flixel.text.FlxTextBorderStyle;
import funkin.backend.chart.Chart;
import funkin.backend.scripting.events.menu.MenuChangeEvent;
import funkin.backend.system.Conductor;
import funkin.backend.shaders.CustomShader;
import funkin.game.HealthIcon;
import funkin.savedata.FunkinSave;
import funkin.menus.FreeplayState.FreeplaySonglist;
import flixel.FlxCamera;
import flixel.math.FlxMath;
import flixel.tweens.FlxTween;
import flixel.tweens.FlxEase;
import openfl.display.BlendMode;
import hxvlc.flixel.FlxVideoSprite;
import funkin.game.HealthIcon;

using StringTools;

importScript("data/scripts/HandyDandy");
// sprite stuff
var bg:FunkinSprite;
var tv:FunkinSprite;
var lamp:FunkinSprite;
var eyes:FunkinSprite;
var nerm:FunkinSprite;
var arm:FunkinSprite;
var bottom:FunkinSprite;

// data stuff
var songText:FlxText;

// var changeChannelTxt:FlxText;
var scoreText:FlxText;
var scoreFlickers:Bool = false;
var songs:Array<ChartMetaData> = [];
var songOrder:Array<String> = ['nermal', 'xd', 'abuse']; // temp until new songs, I guess
var cmdMap:Map<String, ChartMetaData> = [];
var songList:FreeplaySonglist;
var curNermected:Int;

// video stuff
var video:FlxVideoSprite;
var canPress:Bool = false;
var tvInitialized:Bool=false;

// cam stuff
var mainCam:FlxCamera;
var camBG:FlxCamera;
var baseCamX:Float = 0;
var baseCamY:Float = 0;
var baseEyesX:Float;
var baseEyesY:Float;
var vcr:CustomShader;
var glitch:FlxRuntimeShader;
public static var videosPreloaded:Array<String> = [];
var nose:FlxSprite;
var arrowText:FlxText;
public static var arrowTextShown:Bool = false;
var playerIcon:HealthIcon;

function create() {
	FlxG.mouse.visible = true;
	mainCam = new FlxCamera(0, 0);
	FlxG.cameras.reset(mainCam);
	FlxG.cameras.setDefaultDrawTarget(mainCam, true);
	mainCam.bgColor = FlxColor.TRANSPARENT;

	camBG = new FlxCamera(0, 0);
	FlxG.cameras.remove(mainCam, false);
	FlxG.cameras.add(camBG, false);
	FlxG.cameras.add(mainCam, false);
	camBG.bgColor = FlxColor.BLACK;
	camBG.zoom = 1.05;

	CoolUtil.playMenuSong(true);

	songList = FreeplaySonglist.get(); // songs in data folder

	songs = songList.songs;
	curNermected = 0;
	for (song in songs) // re-orders the songs (TODO: add save data functionality for freeplay songs)
		if (!cmdMap.exists(song.displayName.toLowerCase()))
			cmdMap.set(song.displayName.toLowerCase(), song);
	var newArr:Array<ChartMetaData> = [];
	for (song in songOrder)
		newArr.push(cmdMap[song]);
	songs = newArr;

	vcr = new CustomShader('vcr');
	vcr.iTime = 1.005;

	var tvstatic:FlxSprite = new FlxSprite(835, 267.5);
	tvstatic.makeGraphic(300, 200, 0xFF000000);
	add(tvstatic);
	tvstatic.cameras = [camBG];

	glitch = new CustomShader('glitch');
	glitch.iResolution = [tvstatic.width, tvstatic.height, 1];
	tvstatic.shader = glitch;

	video = new FlxVideoSprite(845, 277.5);
	var vidPath:String = Paths.video('tv/' + (FlxG.save.data.lowresTV ? "lowres/" : "") + songs[curNermected].displayName.toLowerCase());
	video.load(vidPath, [':input-repeat=65535',':no-audio']); // very very weird fix
	video.play();
	add(video);

	songText = new FlxText(720, 380, 0, "");
	songText.setFormat(Paths.font('vcr.ttf'), 24, FlxColor.WHITE, "center");
	songText.setBorderStyle(FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
	songText.borderSize = 2;
	songText.cameras = [camBG];
	add(songText);
	songText.angle = 1.15;
	songText.shader = vcr;

	scoreText = new FlxText(860, 285, 210, "");
	var high = FunkinSave.getSongHighscore(songs[curNermected].displayName.toLowerCase(), 'hard');
	scoreText.text = 'High Score: ' + high.score;
	scoreText.setFormat(Paths.font('vcr.ttf'), 16, FlxColor.WHITE, "left");
	scoreText.setBorderStyle(FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
	add(scoreText);
	scoreText.shader = vcr;
	scoreText.cameras = [camBG];

	playerIcon = new HealthIcon('bf', true);
	add(playerIcon);
	playerIcon.cameras = [camBG];
	playerIcon.setPosition(1005, 365);
	playerIcon.scrollFactor.set(1, 1);
	fixIconScl();
	playerIcon.shader = vcr;

	bg = new FunkinSprite(0, 0).loadGraphic(Paths.image('menus/freeplay/bg'));
	bg.screenCenter();
	bg.cameras = [camBG];
	add(bg);

	nerm = new FunkinSprite(-90, 100);
	nerm.frames = Paths.getSparrowAtlas('menus/freeplay/nermalfreeplay');
	nerm.animation.addByPrefix('idle', 'idle', 24, true);
	nerm.animation.addByPrefix('click', 'click', 24, false);
	nerm.scrollFactor.set(0.9, 0.9);
	nerm.scale.set(0.85, 0.85);
	nerm.cameras = [camBG];
	add(nerm);

	nose = new FlxSprite(475, 115);
	nose.makeGraphic(40, 35, 0xFFFF0000);
	nose.cameras = [camBG];
	add(nose);
	nose.visible = false;

	if (!arrowTextShown) {
		arrowTextShown = true;
		arrowText = new FlxText(680, 680, 0, "LEFT and RIGHT keys to change the channel");
		arrowText.setFormat(Paths.font('vcr.ttf'), 24, FlxColor.WHITE, "center");
		arrowText.setBorderStyle(FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		arrowText.borderSize = 2;
		add(arrowText);
		FlxTween.tween(arrowText, {alpha: 0}, 4, {ease: FlxEase.linear});
	}

	scoreFlickers = false;
	playerIcon.visible = false;
	scoreText.text = 'ON'; // thought it'd look cool
	var soundPlayed:Bool = false;
	video.bitmap.onFormatSetup.add(function() {
		video.bitmap.volume = 0;
		video.setGraphicSize(239,135);
		video.updateHitbox();
		video.cameras = [camBG];
		video.angle = 1.15;
		video.shader = vcr;
		canPress = true;
        refreshChannelLabels();
		if (!soundPlayed) { // so the static sound doesnt blast you like crazy lol (also so it does it once)
			soundPlayed = true;
			FlxG.sound.play(Paths.sound('tvstatic'));
			FlxG.sound.play(Paths.sound('click'));
		}
        if(!tvInitialized){
            tvInitialized=true;scoreFlickers=true;
            songText.visible=video.visible=playerIcon.visible=true;
            nerm.animation.play('idle');
        }
	});
}

var glitchRuntime:Float = 0;
var scoreT:Float = 0;

function update(elapsed:Float) {
	if (glitch != null) {
		glitchRuntime += elapsed;
		glitch.iTime = glitchRuntime;
	}

	playerIcon.updateBump();

	if (FlxG.mouse.overlaps(nose) && FlxG.mouse.justPressed)
		FlxG.sound.play(Paths.sound('freddy'));

	if (canPress) {
		if (controls.LEFT_P)
			changeChannel(-1, true);
		else if (controls.RIGHT_P)
			changeChannel(1, true);
		else if (controls.LEFT_P && controls.RIGHT_P)
			changeChannel(0, false);

		if (controls.ACCEPT) {
			PlayState.loadSong(songs[curNermected].displayName.toLowerCase(), "hard", false, false, false);
			FlxG.switchState(new PlayState());
		}
	}

	if (controls.BACK)
		FlxG.switchState(new MainMenuState());

	var mouseX = FlxG.mouse.screenX;
	var mouseY = FlxG.mouse.screenY;

	var targetX = (mouseX - FlxG.width / 2) * 0.05;
	var targetY = (mouseY - FlxG.height / 2) * 0.02;

	camBG.scroll.x = FlxMath.lerp(camBG.scroll.x, targetX, 0.1);
	camBG.scroll.y = FlxMath.lerp(camBG.scroll.y, targetY, 0.1);

	var mx = (FlxG.mouse.screenX - FlxG.width / 3);
	var my = (FlxG.mouse.screenY - FlxG.height / 3);
}

function changeChannel(channel:Int, videosLoaded:Bool) {
	var pre:Int = curNermected;
	curNermected += channel;
	if (curNermected >= songs.length)
		curNermected = 0;
	if (curNermected < 0)
		curNermected = songs.length - 1;
	scoreText.visible = true;
	if (videosLoaded) {
		FlxG.sound.play(Paths.sound('click'));
		scoreText.text = 'CH' + (channel == -1 ? '<<' : '>>');
	}
	nerm.animation.play('click');
	canPress = false;
	scoreFlickers = false;
	new FlxTimer().start(0.1, function(tmr:FlxTimer) {
		for (i in [video, songText, playerIcon])
			i.visible = false;
		video.stop();
		if (videosLoaded)
			FlxG.sound.play(Paths.sound('tvstatic'));
		new FlxTimer().start(0.75, function(tmr:FlxTimer) {
			assetsLol();
			canPress = true;
			scoreFlickers = true;
			for (i in [songText, video, playerIcon])
				i.visible = true;
		});
	});
}

function assetsLol() {
	var vidPath:String = Paths.video('tv/' + (FlxG.save.data.lowresTV ? "lowres/" : "") + songs[curNermected].displayName.toLowerCase());
	video.load(vidPath, [':input-repeat=65535',':no-audio']); // very very weird fix
	video.play();
    refreshChannelLabels();
}

function refreshChannelLabels(){
    var high=FunkinSave.getSongHighscore(songs[curNermected].displayName.toLowerCase(),'hard');
    scoreText.text='High Score: '+high.score;
    songText.text=songs[curNermected].displayName;
    songText.x=video.x+(video.width-songText.width)/2;
    playerIcon.setIcon(songs[curNermected].customValues?.playerFP!=null?songs[curNermected].customValues.playerFP:'bf');
    fixIconScl();playerIcon.x=songText.x+songText.width;
    playerIcon.y=365-(playerIcon.x>=1025?songText.height:0);
}

function fixIconScl() {
	var iconSC:Float = 0.3;
	playerIcon.scale.set(iconSC, iconSC);
	playerIcon.updateHitbox();
	playerIcon.defaultScale = iconSC;
}

function beatHit(curBeat:Int) {
	if (canPress)
		nerm.animation.play('idle');

	if (scoreFlickers) {
		scoreText.visible = !scoreText.visible;
		playerIcon.bump();
	}
}
/**
 * A NOTE:
 * Hello. If you're reading this, you found my special thanks note!!!
 * My name is slithy, I was one of the original developers of Nermal (V1). I programmed and scripted V1. Essentially a "founding father" if you will.
 * What a crazy 4 years it has been. From Abuse being the poster boy of FNF for a couple weeks, to silvagunner ripping the song, to being projected on a billboard in times square.
 * This mod has had a crazy impact on my life. 
 * From the bottom of my heart, thank you all.
 * Thank you for the overwhelming support for this mod and its legacy.
 * Thank you for the countless fan-mods, remixes, and songs.
 * Thank you for turning my ridiculous ideas that I had for this mod into something grandeous.
 * It is very odd for someone like me to say but. This mod kinda changed my life.
 * Never in my life did I have an experience quite like this one. 
 * One full of joy, good memories, learning experience, and outreach for ideas as crazy as this. 
 * I had the original idea for Abuse. During the earliest days of development, I had the idea that if the mod were to be a full week, that Garfield would be some antagonistic type of figure.
 * It was a ridiculous idea that ended up becoming a thing. Every time I look back on the song and what impact it had on the FNF scene, it brings me joy.
 * This is hopefully not the end of Nermal. We (the devs) are still cooking up more songs for you guys to gobble up like a freshly-baked lasagna. 
 * I love you guys. I cannot thank you all enough for even checking this mod out.
 * Sayanora,
 * 	Will "slithythereal" R.
 * 
 * PS: As of right now, I am working on a separate project of mine that is closely related to Nermal (it is a youtube video about the times square thing). Stay tuned lol.
 */
