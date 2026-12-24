import lime.app.Application;
import openfl.display.BlendMode;
import flixel.addons.effects.FlxTrail;
import flixel.util.FlxGradient;

var redbackShader:CustomShader;
var redshadowShader:CustomShader;
var shaderTime:Float = 0;

var SHOW_STEP:Int = 432;
var HIDE_STEP:Array<Int> =[-1, 704];
var HIDE_BACK_TOO:Bool = true;

var TRUE_COLOR_BLEND:Bool = true;
var FALLBACK_BLEND:String = "overlay";
var OVERLAY_ALPHA:Float = 1;

var LIQUID_AMP:Float = 0.04; //this is just the same as the other stage for the faux song test thingy
var LIQUID_FREQ:Float = 4.0;
var LIQUID_SPEED:Float = 1.8;
var LIQUID_SCROLL_X:Float = 0.35;
var LIQUID_SCROLL_Y:Float = 0.2;
var LIQUID_PAN_X:Float = 0.7;
var LIQUID_PAN_Y:Float = 0;
var LIQUID_BLUR:Float = 15;

var back:FlxSprite = null; 
var overlay:FlxSprite = null;
var strumBg:FlxSprite = null;
var backScale:Float = 1;
var overlayScale:Float = 1;
var overlayShaders:Array<Dynamic> = [];
var backShader:CustomShader = null;
var shown:Bool = false;
var trail:FlxTrail;

var camShader:CustomShader = null;

var redback = stage.getSprite("back");
var redshadows = stage.getSprite("shadows");

function setOverlayTexture(shader, bmp) {
	try {
		shader.data.overlayTex.input = bmp;
		return true;
	} catch (e:Dynamic) {}
	try {
		shader.overlayTex = bmp;
		return true;
	} catch (e:Dynamic) {}
	return false;
}

function makeScreenSprite(path:String) {
	var spr = new FlxSprite();
	spr.loadGraphic(Paths.image(path));
	spr.scrollFactor.set(0, 0);
	spr.x = (FlxG.width - spr.frameWidth) / 2;
	spr.y = (FlxG.height - spr.frameHeight) / 2;
	spr.cameras = [camGame];
	return spr;
}

function coverScale(spr):Float {
	return Math.max(FlxG.width / spr.frameWidth, FlxG.height / spr.frameHeight);
}

function fitToView(spr, base:Float) {
	var z:Float = camGame.zoom;
	if (z <= 0) z = 1;
	spr.scale.set(base / z, base / z);
}

function applyColorShader(bmp) {
	var cams = [camGame];
	for (c in [dad, boyfriend, gf]) {
		if (c == null) continue;
		for (cam in c.cameras) {
			if (cam != camHUD && cams.indexOf(cam) == -1) cams.push(cam);
		}
	}

	var list = [];
	for (cam in cams) {
		var shader = new CustomShader("startOverlay");
		shader.uOpacity = 0;
		shader.uBlue = 0;
		if (!setOverlayTexture(shader, bmp)) break;
		cam.addShader(shader);
		list.push(shader);
	}
	return list;
}

function addOverlaySprite() {
	overlay = makeScreenSprite("stages/evil/start_overlay");
	overlayScale = coverScale(overlay);
	fitToView(overlay, overlayScale);
	overlay.alpha = OVERLAY_ALPHA;
	overlay.visible = false;
	try {
		overlay.blend = FALLBACK_BLEND;
	} catch (e:Dynamic) {
		trace("start_overlay: blend mode failed: " + FALLBACK_BLEND);
	}
	add(overlay);
}

function applyBlueOverlay() {
	for (s in overlayShaders) s.uBlue = 1;
}

function applyVisibility(on:Bool) {
	if (HIDE_BACK_TOO) back.visible = on;
	for (s in overlayShaders) s.uOpacity = on ? OVERLAY_ALPHA : 0;
	if (overlay != null) overlay.visible = on;
}

function startCamcorder() {
	back.loadGraphic(Paths.image("stages/evil/red_meadows"));
	back.x = (FlxG.width - back.frameWidth) / 2;
	back.y = (FlxG.height - back.frameHeight) / 2;
	backScale = coverScale(back);
	fitToView(back, backScale);

	if (backShader != null) backShader.uBlue = 0;
	for (s in overlayShaders) s.uBlue = 0;

	camGame.addShader(camShader);
}

function create() {
	trail = new FlxTrail(dad,null,10,15,0.8,0.1);
    trail.color = 0xFF2f0a04;
    trail.scrollFactor.set(1.2,1.2);
	trail.visible = false;
    insert(members.indexOf(dad)-1, trail);

	kadeimage = new FlxSprite(0, 0, Paths.image("stages/evil/KADE"));
	kadeimage.cameras = [camHUD];
	kadeimage.scrollFactor.set(0, 0);
	kadeimage.scale.set(0.6, 0.6);
	kadeimage.visible = false;
	kadeimage.x = (FlxG.width - kadeimage.frameWidth) / 2;
	kadeimage.y = (FlxG.height - kadeimage.frameHeight) / 2;
	insert(0, kadeimage);

	if (redback != null) {
		redbackShader = new CustomShader("ScrollLiquid");
		redbackShader.uTime = 4;
		redbackShader.uAmp = 0.045;
		redbackShader.uFreq = 8.0;
		redbackShader.uSpeed = 1.8;
		redbackShader.uScrollX = 5;
		redbackShader.uScrollY = 0.2;
		redbackShader.uPanX = 0.8;
		redbackShader.uPanY = 0.8;
		redbackShader.uBlur = 0;
		redback.shader = redbackShader;
	}

	if (redshadows != null) {
		redshadowShader = new CustomShader("Shadow");
		redshadowShader.uTime = 0;
		redshadowShader.uAmp = 0.012;
		redshadowShader.uFreq = 14.0;
		redshadowShader.uSpeed = 4;
		redshadowShader.uSpots = 3.0;
		redshadows.shader = redshadowShader;
	}

	redback.scale.set(2, 2.5);

	redback.visible = false;
	redshadows.visible = false;
}

function postCreate() {
	var firstArrow = strumLines.members[1].members[0];
    strumBg = new FlxSprite(0, 0).makeGraphic(400, 720, 0xFF000000);
    strumBg.x = firstArrow.x - 10;
    strumBg.y = 0;
    strumBg.scrollFactor.set(0, 0);
    strumBg.alpha = 0.75;
    strumBg.cameras = [camHUD];
    insert(0, strumBg);
    	strumBg.blend = BlendMode.MULTIPLY;

	back = makeScreenSprite("stages/evil/start_back");
	backScale = coverScale(back);
	fitToView(back, backScale);

	backShader = new CustomShader("ScrollLiquid");
	backShader.uTime = 0;
	backShader.uBlue = 0;
	backShader.uAmp = LIQUID_AMP;
	backShader.uFreq = LIQUID_FREQ;
	backShader.uSpeed = LIQUID_SPEED;
	backShader.uScrollX = LIQUID_SCROLL_X;
	backShader.uScrollY = LIQUID_SCROLL_Y;
	backShader.uPanX = LIQUID_PAN_X;
	backShader.uPanY = LIQUID_PAN_Y;
	backShader.uBlur = LIQUID_BLUR;
	back.shader = backShader;

	var index:Int = members.length;
	for (c in [dad, boyfriend, gf]) {
		if (c == null) continue;
		var i:Int = members.indexOf(c);
		if (i >= 0 && i < index) index = i;
	}
	insert(index, back);

	camShader = new CustomShader("camcorder");
	camShader.uTime = 0;

	var useSprite:Bool = !TRUE_COLOR_BLEND;

	if (TRUE_COLOR_BLEND) {
		var bmp = FlxG.bitmap.add(Paths.image("stages/evil/start_overlay")).bitmap;
		overlayShaders = applyColorShader(bmp);
		trace("start_overlay: color blend shader on " + overlayShaders.length + " camera(s)");
		if (overlayShaders.length == 0) useSprite = true;
	}

	if (useSprite) addOverlaySprite();

	applyVisibility(false);
}

function stepHit(step:Int) {
    switch(step) {
		case 4:
			if (strumBg != null) strumBg.alpha = 0;
        case 704:
            redback.visible = true;
            redshadows.visible = true;
            if (strumBg != null) strumBg.alpha = 0.75;
        case 976:
            redback.visible = false;
            redshadows.visible = false;
            if (strumBg != null) strumBg.alpha = 0;
            if (backShader != null) backShader.uBlue = 1;
            applyBlueOverlay();
			trail.visible = true;
            shown = true;
            applyVisibility(true);
		case 1232:
			shown = false;
			trail.visible = false;
			applyVisibility(false);
		case 1240:
			kadeimage.visible = true;
		case 1248:
			kadeimage.visible = false;
			shown = true;
			trail.visible = true;
			applyVisibility(true);
			startCamcorder();
    }

    var passedShow:Bool = step >= SHOW_STEP;
    var hitHideStep:Bool = HIDE_STEP.indexOf(step) != -1;
    
    if (hitHideStep) {
        shown = false;
        applyVisibility(false);
    } else if (passedShow && !shown) {
        var isAfterAnyHide:Bool = false;
        for (h in HIDE_STEP) {
            if (h >= 0 && step >= h) {
                isAfterAnyHide = true;
                break;
            }
        }
        if (!isAfterAnyHide) {
            shown = true;
            applyVisibility(true);
        }
    }
}

function update(elapsed:Float) {
	shaderTime += elapsed;
	if (backShader != null) backShader.uTime = shaderTime;
	if (back != null) fitToView(back, backScale);
	if (overlay != null) fitToView(overlay, overlayScale);

	if (redbackShader != null) redbackShader.uTime = shaderTime;
	if (redshadowShader != null) redshadowShader.uTime = shaderTime;

	if (camShader != null) camShader.uTime = shaderTime;
}
