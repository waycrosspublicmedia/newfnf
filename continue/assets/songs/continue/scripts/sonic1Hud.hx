import flixel.util.FlxStringUtil;
import flixel.text.FlxTextAlign;
import lime.graphics.Image;

public var pixelSplashes = true;
public var enablePixelUI = true;

static var daPixelZoom = 6;

public var hudSprite:FlxSpriteGroup;
public var hudSprite2:FlxSpriteGroup;

function new() {
 window.active=true;
 FlxG.resizeGame(960,720);
 FlxG.scaleMode.width=FlxG.camera.width=960;
 FlxG.scaleMode.height=FlxG.camera.height=720;
}
function create() {
 allowGitaroo=false;
 window.active=true;window.width=960;window.height=720;window.x=450;window.y=200;
}

function onNoteCreation(event) {
   event.cancel();

	var note = event.note;
	if (event.note.isSustainNote) {
		if (FlxG.save.data.noteQuantization)
			note.loadGraphic(Paths.image('game/notes/pendriveQuantEnds'), true, 5, 5);
		else
			note.loadGraphic(Paths.image('game/notes/pendriveEnds'), true, 5, 5);

		note.animation.add("hold", [event.strumID]);
		note.animation.add("holdend", [4 + event.strumID]);
	} else {
		if (FlxG.save.data.noteQuantization)
			note.loadGraphic(Paths.image('game/notes/pendriveQuant'), true, 17, 17);
		else
			note.loadGraphic(Paths.image('game/notes/pendrive'), true, 17, 17);

		note.animation.add("scroll", [4 + event.strumID]);
	}
	note.scale.set(daPixelZoom, daPixelZoom);
	note.updateHitbox();
}

function onPostNoteCreation(event) {
	var splashes = event.note;
	if (pixelSplashes)
		splashes.splash = "splashes";
}

function onStrumCreation(event) {
	event.cancel();

	var strum = event.strum;

	if (FlxG.save.data.noteQuantization)
		strum.loadGraphic(Paths.image('game/notes/pendriveQuant'), true, 17, 17);
	else
		strum.loadGraphic(Paths.image('game/notes/pendrive'), true, 17, 17);
	
	strum.animation.add("static", [event.strumID]);
	strum.animation.add("pressed", [4 + event.strumID, 8 + event.strumID], 12, false);
	strum.animation.add("confirm", [12 + event.strumID, 16 + event.strumID], 24, false);

	strum.scale.set(daPixelZoom, daPixelZoom);
	strum.updateHitbox();
}

function onPlayerHit(event:NoteHitEvent) {
	event.ratingPrefix = "stages/school/ui/";
	event.ratingScale = daPixelZoom * 0.7;
	event.ratingAntialiasing = false;

	event.numScale = daPixelZoom;
	event.numAntialiasing = false;
}

function destroy() {
 window.reset();FlxG.resizeGame(1280,720);
 FlxG.scaleMode.width=FlxG.camera.width=1280;
 FlxG.scaleMode.height=FlxG.camera.height=720;
}

function postCreate() { // i love "borrowing" code from vs sonic exe
	hudSprite = new FlxSpriteGroup();
	hudSprite2 = new FlxSpriteGroup();

	scoreLabel = new FlxSprite(15, 10).loadGraphic(Paths.image("hud/sonic1/score-pendrive"));
	scoreLabel.cameras = [camHUD];
	scoreLabel.scale.set(1.9, 2);
	scoreLabel.updateHitbox();
	scoreLabel.antialiasing = false;
	scoreLabel.scrollFactor.set();
	hudSprite.add(scoreLabel);

	missLabel = new FlxSprite(15, 75).loadGraphic(Paths.image("hud/sonic1/misses-pendrive"));
	missLabel.cameras = [camHUD];
	missLabel.scale.set(1.9, 2);
	missLabel.updateHitbox();
	missLabel.antialiasing = false;
	missLabel.scrollFactor.set();
	hudSprite.add(missLabel);

	scoreShadow = new FlxText(-144, 0, 400, "");
	scoreShadow.cameras = [camHUD];
   scoreShadow.setFormat(Paths.font("sonic-1-hud-font.otf"), 48, FlxColor.BLACK, "right");
   scoreShadow.y = scoreLabel.y - 6;
	scoreShadow.scale.set(1, 1.25);
   scoreShadow.updateHitbox();
	hudSprite.add(scoreShadow);
	score = new FlxText(-147, 0, 400, "");
	score.cameras = [camHUD];
   score.setFormat(Paths.font("sonic-1-hud-font.otf"), 48, FlxColor.WHITE, "right");
   score.y = scoreLabel.y - 13;
	score.scale.set(1, 1.25);
   score.updateHitbox();
	hudSprite.add(score);

	missShadow = new FlxText(-144, 0, 400, "");
	missShadow.cameras = [camHUD];
   missShadow.setFormat(Paths.font("sonic-1-hud-font.otf"), 48, FlxColor.BLACK, "right");
   missShadow.y = missLabel.y - 11;
	missShadow.scale.set(1, 1.25);
   missShadow.updateHitbox();
	hudSprite.add(missShadow);
	miss = new FlxText(-147, 0, 400, "");
	miss.cameras = [camHUD];
   miss.setFormat(Paths.font("sonic-1-hud-font.otf"), 48, FlxColor.WHITE, "right");
   miss.y = missLabel.y - 18;
	miss.scale.set(1, 1.25);
   miss.updateHitbox();
	hudSprite.add(miss);

	for (e in [accuracyTxt, missesTxt, scoreTxt])
      remove(e);

	for (e in [healthBar, healthBarBG]) {
		//e.scale.x = 0.75;
		e.x += 200;
	}

	healthBarBG.setGraphicSize(501, 17);
	healthBarBG.updateHitbox();
	healthBar.setGraphicSize(493, 9);
   healthBar.updateHitbox();

	iconP1.scale.set(0.6, 0.6);
	iconP2.alpha = 0;

	bfLabel = new FlxSprite(105, 610).loadGraphic(Paths.image("hud/sonic1/bf-pendrive"));
	bfLabel.cameras = [camHUD];
	bfLabel.scale.set(1.9, 2);
	bfLabel.updateHitbox();
	bfLabel.antialiasing = false;
	bfLabel.scrollFactor.set();
	hudSprite2.add(bfLabel);

	lifeCounter = new FlxSprite(115, 669).loadGraphic(Paths.image("hud/sonic1/lifeCounter"));
	lifeCounter.cameras = [camHUD];
	lifeCounter.scale.set(2.5, 2.5);
	lifeCounter.updateHitbox();
	lifeCounter.antialiasing = false;
	lifeCounter.scrollFactor.set();
	hudSprite2.add(lifeCounter);

	lives = new FlxSprite(165, 660).loadGraphic(Paths.image("hud/sonic1/lives"));
	lives.cameras = [camHUD];
	lives.scale.set(12, 3.5);
	lives.updateHitbox();
	lives.antialiasing = false;
	lives.scrollFactor.set();
	hudSprite2.add(lives);

	if (downscroll) {
		scoreLabel.y = 650;
		scoreShadow.y = scoreLabel.y - 11;
		score.y = scoreLabel.y - 14;

		missLabel.y = scoreLabel.y - 55;
		missShadow.y = missLabel.y - 11;
		miss.y = missLabel.y - 14;

		bfLabel.y -= 545;
		lifeCounter.y -= 635;
		lives.y -= 627;
	}

	hudSprite.scrollFactor.set();
	hudSprite.cameras = [camHUD];

	hudSprite2.scrollFactor.set();
	hudSprite2.cameras = [camHUD];

	insert(members.indexOf(strumLines), hudSprite);
	insert(members.indexOf(strumLines), hudSprite2);
}

function postUpdate() {
	score.text = Std.string(songScore);
	scoreShadow.text = Std.string(songScore);
	if (scoreShadow.color != FlxColor.BLACK)
		scoreShadow.color = FlxColor.BLACK;
	
	miss.text = Std.string(misses);
	missShadow.text = Std.string(misses);
	if (missShadow.color != FlxColor.BLACK)
		missShadow.color = FlxColor.BLACK;


}

function stepHit(curStep) {
	switch (curStep) {
		case 3584:
			for (e in [scoreLabel, missLabel, bfLabel])
				e.scale.set(3.8, 4);

			for (e in [scoreShadow, score, missShadow, miss]) {
				e.scale.set(2, 2.5);
				e.x -= 44;
			}

			lifeCounter.scale.set(5, 5);
			lives.scale.set(24, 7);

			bfLabel.x += 32;
			bfLabel.y -= 40;

			lives.x += 110;

			for (e in [missLabel, missShadow, miss])
				e.y += 65;
	}
}