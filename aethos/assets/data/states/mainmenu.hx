
import funkin.editors.EditorPicker;

import funkin.options.OptionsMenu;
import web.TouchControls;
import funkin.menus.credits.CreditsMain;

import flixel.FlxObject;
import flixel.tweens.FlxTweenType;

import funkin.backend.utils.DiscordUtil;

import funkin.backend.FunkinText;
import flixel.text.FlxTextBorderStyle;

var camFollow:FlxObject = new FlxObject(0, 0, 1, 1);

var defaultCamZoom:Float = 1.0;
var camGameZoomLerp:Float = Flags.DEFAULT_CAM_ZOOM_LERP;

var orbGroup:Array<FunkinSprite> = [];

var lockedSFX:FlxSound;

function create() {
    DiscordUtil.call("onMenuLoaded", ["Main Menu"]);

    FlxG.autoPause = Options.autoPause;
    FlxG.mouse.visible = true;

    FlxG.cameras.add(camMenu = new FlxCamera(), false).bgColor = 0;
    camMenu.zoom = FlxG.camera.zoom;

    add(camFollow);
    camMenu.follow(camFollow, null, 0.06);

    lockedSFX = FlxG.sound.load(Paths.sound('locked'));
    lockedSFX.persist = true;

    var curOrb:String = 'moon';
    if (isDay) curOrb = 'sun';

    sky = new FunkinSprite(0, 0, Paths.image('menus/mainmenu/sky'));
    sky.scrollFactor.set(0.3, 0.3);

    orb = new FunkinSprite(0, 0, Paths.image('menus/mainmenu/orb/${curOrb}'));
    orb.scrollFactor.set(0.6, 0.6);

    ground = new FunkinSprite(0, 0, Paths.image('menus/mainmenu/ground'));
    
    oldHouse = new FunkinSprite(0, 0, Paths.image('menus/mainmenu/oldhouse'));
    newHouse = new FunkinSprite(0, 0, Paths.image('menus/mainmenu/newhouse'));

    if (curOrb == 'moon') {
        playMenuMusic('mainmenunight');

        FlxTween.tween(sky.colorTransform, {redOffset: -125, greenOffset: -170, blueOffset: -125}, 0.01);
        FlxTween.tween(ground.colorTransform, {redOffset: -100, greenOffset: -135, blueOffset: -100}, 0.01);
        
        FlxTween.tween(oldHouse.colorTransform, {redOffset: -60, greenOffset: -90, blueOffset: -60}, 0.01);
        FlxTween.tween(newHouse.colorTransform, {redOffset: -50, greenOffset: -80, blueOffset: -50}, 0.01);
    } else playMenuMusic('mainmenu');

    for (menuItems in [sky, orb, ground, oldHouse, newHouse]) {
        menuItems.setGraphicSize(Std.int(menuItems.width * 0.3));
        menuItems.screenCenter();

        menuItems.antialiasing = Options.antialiasing;
        menuItems.camera = camMenu;
        add(menuItems);
    }

    orb.setPosition(orb.x + 30, orb.y - 260);
    orbGroup.push(orb);

    ground.y += 143;

    oldHouse.setPosition(oldHouse.x + 380, oldHouse.y - 5);
    newHouse.setPosition(newHouse.x - 283, newHouse.y + 45);

    oldHouse.x += 250;
    newHouse.x -= 250;

    FlxTween.tween(oldHouse, {x: -7}, 1, {ease: FlxEase.quartOut});
    FlxTween.tween(newHouse, {x: -1012.5}, 0.75, {ease: FlxEase.quartOut});

    makeButtons();

    for (orbItems in orbGroup) {
        orbItems.y += 300;
        FlxTween.tween(orbItems, {y: orbItems.y - 300}, 0.8, {ease: FlxEase.sineOut});
    }

    FlxG.cameras.add(camUnlock = new FlxCamera(), false).bgColor = 0;
}

var menuButtonGroup:Array<FunkinSprite> = [];

function makeButtons() {
    for (i => button in ["play", "options", "credits"]) {
        curButton = new FunkinSprite(0, 0, Paths.image('menus/mainmenu/buttons/${button}'));
        curButton.scrollFactor.set(0.6, 0.6);

        curButton.setGraphicSize(Std.int(curButton.width * 0.3));
        curButton.updateHitbox();

        curButton.screenCenter(0x01);
        curButton.setPosition(curButton.x + 28, curButton.y + 94);

        curButton.y += (curButton.height * (i * 1.2));

        curButton.antialiasing = Options.antialiasing;
        curButton.ID = i;
        curButton.camera = camMenu;

        switch(button) {
            case 'play':
                curButton.origin.set(curButton.width * 1.7, curButton.height * -1.5);
            case 'options':
                curButton.origin.set(curButton.width * 1.7, curButton.height * -0.85);
            case 'credits':
                curButton.origin.set(curButton.width * 1.7, curButton.height * -0.75);
                curButton.y += 7;
        }
        insert(members.indexOf(orb) + 1, curButton);

        setButtonBrightness(curButton,0.4);

        menuButtonGroup.push(curButton);
        orbGroup.push(curButton);
    }
}

var curSelected:Int = -1;
var curButtonSelected:Int = -1;
var transitioning:Bool = false;

var isControllingMouse:Bool = true;
var stupidCamDebounce:Bool = false;

var mouseTimer:Float = 0;

var webBackToTitle:Bool = false;
function update(elapsed:Float) {
	// Web port: Back (Esc or the V-Slice back button) returns to the title screen, like the base main menu.
	if (controls.BACK && !webBackToTitle) { webBackToTitle = true; FlxG.sound.play(Paths.sound("menu/cancel")); FlxG.switchState(new funkin.menus.TitleState()); return; }
    camMenu.zoom = lerp(camMenu.zoom, defaultCamZoom, camGameZoomLerp);
    if (transitioning) return;
    var touchTap = TouchControls.takeTap(FlxG.state);
    if (FlxG.mouse.justMoved || FlxG.mouse.justPressed || touchTap != null) {
        isControllingMouse = FlxG.mouse.visible = true;
        stupidCamDebounce = false;
        defaultCamZoom = 1.0;
    }

    if (controls.ACCEPT && !isControllingMouse) goToItem(curSelected);

    if (mouseTimer < 3.5) mouseTimer += elapsed;
    else {
        isControllingMouse = false;
        
        if (curSelected < 0) curSelected = 0;
        selectItem(curSelected);
    }

    if (controls.UP_P || controls.DOWN_P || controls.LEFT_P || controls.RIGHT_P) {
        mouseTimer += 3;
    }

    if (controls.UP_P && !isControllingMouse) {
        if (curSelected > 0) curSelected--;
        else curSelected = menuButtonGroup.length - 1;
        selectItem(curSelected);
    } else if (controls.DOWN_P && !isControllingMouse) {
        if (curSelected < menuButtonGroup.length - 1) curSelected++;
        else curSelected = 0;
        selectItem(curSelected);
    }

    if (FlxG.mouse.justMoved || FlxG.mouse.justPressed || touchTap != null) {
        if (mouseTimer != 0) mouseTimer = 0;
    }

    if (!isControllingMouse) {
        if (!stupidCamDebounce) {
            stupidCamDebounce = true;

            FlxG.mouse.visible = false;
            camFollow.setPosition(orb.x + 530, orb.y + 300);
            defaultCamZoom = 1.4;
        }
        
        if (FlxG.mouse.justMoved || FlxG.mouse.justPressed) {
            isControllingMouse = FlxG.mouse.visible = true;
            stupidCamDebounce = false;
            defaultCamZoom = 1.0;
        }
        return;
    }

    if (touchTap == null) mouseLook();
    
    for (i => button in menuButtonGroup) {
        if (buttonHit(button, touchTap)) {
            selectItem(i);

            if (FlxG.mouse.justPressed || touchTap != null) {
                goToItem(i);
            }
        } else {
            if (curButtonSelected != button.ID) continue;
            setButtonBrightness(button,0.4);

            curButtonSelected = -1;
        }
    }
}

function buttonHit(button, touchTap = null) {
    var bounds = button.getScreenBounds(null, camMenu);
    var point = FlxG.mouse.getViewPosition(camMenu);
    if (touchTap != null) point.set((touchTap.x-camMenu.x)/camMenu.zoom+camMenu.viewMarginX, (touchTap.y-camMenu.y)/camMenu.zoom+camMenu.viewMarginY);
    var hit = bounds.containsPoint(point);
    bounds.put(); point.put();
    return hit;
}

var camFollowPos:Array<Float> = [0, 0];

function mouseLook() {
	final mouseX:Float = (FlxG.mouse.screenX - 640) / 10;
	final mouseY:Float = (FlxG.mouse.screenY - 320) / 2;

	camFollowPos[0] = (camFollowPos[0] + ((mouseX - camFollowPos[0]) * 0.8));
	camFollowPos[1] = (camFollowPos[1] + ((mouseY - camFollowPos[1]) * 0.8));

    camFollow.x = 640 + (camFollowPos[0] - (camFollowPos[0] * 0.5));
    camFollow.y = 325 + (camFollowPos[1] - (camFollowPos[1] * 0.5));
}

function selectItem(curItem:Int) {
    if (curButtonSelected == curItem) return;
    curSelected = curItem;

    for (item in menuButtonGroup) {
        if (item.ID == curItem) {
            setButtonBrightness(item,-0.4);
            CoolUtil.playMenuSFX(0).persist = true;
        } else setButtonBrightness(item,0.4);
    }

    curButtonSelected = curItem;
}

function goToItem(curPressed:Int) {
    if (transitioning) return;

    if (FlxG.save.data.seenAethosCredits == false && curPressed == 2) {
        creditsLock();
        return;
    }

    transitioning = true;
    CoolUtil.playMenuSFX(1).persist = true;

    switch(curPressed) {
        case 0: FlxG.switchState(new FreeplayState());
        case 1: FlxG.switchState(new OptionsMenu());
        case 2: FlxG.switchState(new CreditsMain());
    }
}

var lockedTxt:FunkinText;

function creditsLock() {
    lockedSFX.play(true);

    if (lockedTxt != null) {
        FlxTween.cancelTweensOf(lockedTxt);
        lockedTxt.destroy();
    }

    lockedTxt = new FunkinText(0, FlxG.height, FlxG.width, 'Finish "Aethos" to unlock the Credits.');
    lockedTxt.setFormat(Paths.font("arial_black.ttf"), 32, FlxColor.WHITE, "center", FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
    lockedTxt.borderSize = 3.5;
    lockedTxt.camera = camUnlock;
    add(lockedTxt);

    FlxTween.tween(lockedTxt, {y: FlxG.height - 100}, 1, { ease: FlxEase.elasticOut, onComplete: function(_) {
        FlxTween.tween(lockedTxt, {y: FlxG.height}, 1, {ease: FlxEase.quadIn, startDelay: 1, onComplete: function(_) {
            lockedTxt.destroy();
        }});
    }});
}
// The menu only changes brightness; use the equivalent native color transform.
function setButtonBrightness(button,value){
    var offset=value*255;
    button.colorTransform.redOffset=offset;
    button.colorTransform.greenOffset=offset;
    button.colorTransform.blueOffset=offset;
}
