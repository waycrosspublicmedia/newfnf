import flixel.ui.FlxBar.FlxBarFillDirection;
import flixel.ui.FlxBar;  
import funkin.backend.system.framerate.Framerate;

cutscene = Paths.script("data/scripts/startLoad");
PauseSubState.script = 'data/states/pause';

var bar:FunkinSprite = new FunkinSprite().makeSolid(FlxG.width, 70, FlxColor.BLACK);
public var newHUDcam:FlxCamera;
public var nameText:FlxText;
var otherNameText:FlxText;
public var newHealthBar:FlxBar;
var things:Array<String> = [
    'rocvket',
    'Slingshot',
    'mic'
];
var backpack, chat, options;
var border:FunkinSprite;
public static var boxGroup:FlxTypedGroup<FlxSprite>; //I LOVE BOXES - jay
public static var uiGroup:FlxTypedGroup<FlxSprite>;
public static var hideInv:Bool = false;

function create() {
    playCutscenes = true;
    seenCutscenes = false;
    FlxG.cameras.add(newHUDcam = new FlxCamera(), false);
    newHUDcam.bgColor = 0x00000000;

    newHealthBar = new FlxBar(FlxG.width - 250, 55, FlxBarFillDirection.LEFT_TO_RIGHT, 230, 4, this, 'health', 0, 2);
    newHealthBar.createFilledBar(0xFFff0000, 0xFF00FF00);

    var name = switch(PlayState.difficulty){
        case 'pico': 'PeaCock0430';
        case 'hard': 'Bee_Eff0702';
    }
    nameText = new FlxText(FlxG.width - 250, 0, FlxG.width, name, 20);
}

function postCreate() {
    introSounds = ['tick', 'tick2', 'tick3', 'countdownEnd'];
    for (a in [iconP1, iconP2, healthBar, healthBarBG]) a.visible = false;

    bar.camera = newHUDcam;
    bar.alpha = 0.5;
    insert(0, bar);

    nameText.font = Paths.font('newRobloxBold.ttf');
    nameText.camera = newHUDcam;
    add(nameText);

    otherNameText = new FlxText(FlxG.width - 250, 25, FlxG.width, 'Account: 13+', 15);
    otherNameText.font = Paths.font('newRoblox.ttf');
    otherNameText.camera = newHUDcam;
    otherNameText.alpha = 0.6;
    add(otherNameText);

    newHealthBar.camera = newHUDcam;
    add(newHealthBar);

    for (a in [missesTxt, accuracyTxt, scoreTxt]){
        a.camera = newHUDcam;
        a.y = 20;
        a.font = Paths.font('newRobloxBold.ttf');
        a.size = 20;
        remove(a);
        add(a);
    }

    options = new FunkinSprite(25, 7, Paths.image('ui/options'));
    options.scale.set(0.7, 0.7);
    options.camera = newHUDcam;
    add(options);

    chat = new FunkinSprite(90, 9, Paths.image('ui/chat'));
    chat.scale.set(0.8, 0.8);
    chat.camera = newHUDcam;
    add(chat);

    backpack = new FunkinSprite(150, 5, Paths.image('ui/backpack'));
    backpack.camera = newHUDcam;
    backpack.scale.set(0.8, 0.8);
    add(backpack);

    for (a in [options, chat, backpack]){
        a.x -= 10;
        a.y += 2;
    }

    add(boxGroup = new FlxTypedGroup(3));
    add(uiGroup = new FlxTypedGroup());
    for (i in 0...things.length){
        var box = new FunkinSprite(FlxG.width / 2 - 40 + (i - 1) * 90, FlxG.height - 100).makeSolid(80, 80, FlxColor.BLACK);
        box.camera = newHUDcam;
        box.alpha = 0.5;
        boxGroup.add(box);
    
        var num = new FlxText(box.x, box.y - 5, 0, Std.string(i + 1), 20);
        num.font = Paths.font('newRobloxBold.ttf');
        num.camera = newHUDcam;
        uiGroup.add(num);

        var item = new FunkinSprite(box.x, box.y, Paths.image('ui/' + things[i]));
        switch(i){
            case 0:
                item.scale.set(0.9, 0.9);
                item.x += 4;
                item.y += 7;
            case 1:
                item.scale.set(0.6, 0.6);
                item.x += 2;
                item.y += 5;
            case 2:
                item.scale.set(0.35, 0.35);
                item.x -= 62;
                item.y -= 50;
                item.angle = 20;
        }
        item.camera = newHUDcam;
        uiGroup.add(item);

        if (i == 2){
            border = new FunkinSprite(box.x, box.y, Paths.image('ui/border'));
            border.offset.set(16, 15);
            border.camera = newHUDcam;
            border.setGraphicSize(92, 92);
            border.antialiasing = true;
            uiGroup.add(border);
        }
    }
    // web: downscroll (always on in the V-Slice touch layout) puts the item bar at the top, off the arrows
    if (camHUD.downscroll) for (group in [boxGroup, uiGroup]) for (item in group.members) { item.y -= FlxG.height - 180; item.x -= 480; }
    for (a in [boxGroup, uiGroup]) a.visible = !hideInv;

    if (PlayState.difficulty == 'pico') {
        gameOverSong = "gameOver-pico";
		retrySFX = "gameOverEnd-pico";
    }
}


public var camMoveAmount:Float = 20;
function onCameraMove(event) {
    if (event.cancelled) return;
    var strumline = strumLines.members[curCameraTarget];
    if (strumline != null && strumline.characters != null && strumline.characters[0] != null) {
        var animName = strumline.characters[0].getAnimName();
        if (animName != null) switch(animName.split('-')[0]) {
            case 'singLEFT': event.position.x -= camMoveAmount;
            case 'singDOWN': event.position.y += camMoveAmount;
            case 'singUP': event.position.y -= camMoveAmount;
            case 'singRIGHT': event.position.x += camMoveAmount;
        }
    }

}
function postUpdate(elapsed:Float) {
    if (boxGroup.visible) {
        if (FlxG.keys.justPressed.ONE) border.x = boxGroup.members[0].x;
        if (FlxG.keys.justPressed.TWO) border.x = boxGroup.members[1].x;
        if (FlxG.keys.justPressed.THREE) border.x = boxGroup.members[2].x;
    }

    if (FlxG.mouse.justPressed && chat.overlapsPoint(FlxG.mouse.getScreenPosition(newHUDcam), true, newHUDcam)) for (a in chatStuff){
        if (a == chatBox || a == typingBoxOne || a == typingBoxTwo) a.alpha = a.alpha == 0 ? 0.3 : 0;
        else a.alpha = a.alpha == 0 ? 1 : 0;
    }
    else if (FlxG.mouse.justPressed && options.overlapsPoint(FlxG.mouse.getScreenPosition(newHUDcam), true, newHUDcam)) {
        paused = true;
        persistentUpdate = false;
        openSubState(new PauseSubState());
    }
    else if (FlxG.mouse.justPressed && backpack.overlapsPoint(FlxG.mouse.getScreenPosition(newHUDcam), true, newHUDcam)) {
        for (a in [boxGroup, uiGroup]) a.visible = !a.visible;
        hideInv = !hideInv;
    }
}

function onStartCountdown() Framerate.offset.x = 190;
function onPlayerHit(e) e.showSplash = false;
function destroy() Framerate.offset.x = 0;

function onPostNoteCreation(e){
    if (e.note.strumID == 0 || e.note.strumID == 3){
        e.note.frameOffset.x = 40;
        e.note.offset.y = -7;
        if (e.note.isSustainNote) e.note.frameOffset.x = 0;
    }
}

function onCountdown(e) {
    e.spritePath = switch(e.swagCounter) {
		case 0: "game/3";
		case 1: 'game/2';
		case 2: 'game/1';
		case 3: 'game/go';
	};
}

var previousSprite;
var drumRoll:FlxSound;
function onPostCountdown(e) {
    if (e.swagCounter == 0) drumRoll = FlxG.sound.play(Paths.sound('drumRoll'));
    if (e.swagCounter == 3) drumRoll.stop();
    e.sprite?.camera = newHUDcam;
    e.spriteTween?.cancel();
    if (e.swagCounter != 4 && (previousSprite?.exists ?? false)) remove(previousSprite.destroy());
    previousSprite = e.swagCounter != 4 ? e.sprite : null;
    if (e.sprite != null) {
        var s = e.sprite;
        s.angle = 20 * ((e.swagCounter % 2 == 0) ? -1 : 1);
        s.scale.set(0.85, 1.15);
        FlxTween.tween(s, {angle: 0}, 0.15, {ease: FlxEase.quadOut});
        FlxTween.tween(s.scale, {x: 1.15, y: 0.85}, 0.15, {ease: FlxEase.quadOut});
        FlxTween.tween(s.scale, {x: 1, y: 1}, 0.15, {ease: FlxEase.sineOut, startDelay: 0.12, 
            onComplete: e.swagCounter == 3 ? function(_) {
                s.origin.set(s.width/2, s.height);
                FlxTween.tween(s, {alpha: 0, "scale.x": 0.9, "scale.y": 0.75, angle: 10, y: s.y + 80}, 0.6, {ease: FlxEase.quadIn, startDelay: 0.25});
            } : null
        });
    }
}
