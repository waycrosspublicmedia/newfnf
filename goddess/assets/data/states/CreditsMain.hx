import funkin.menus.ui.Alphabet;
import flixel.addons.util.FlxSimplex;
import openfl.display.BitmapData;
import openfl.display3D.Context3DWrapMode;

var links = [];
var iTime:Array<Float> = [0.0];
var time:Float = 0;

function postCreate() {
    for (label in [titleLabel, descLabel, bgLabel]) label.visible = false;

    var title = creditText("Goddess Reflux Funkin", 1);
    title.screenCenter(FlxAxes.X);
    title.y = 12;
    title.scrollFactor.set();
    add(title);

    var menu = tree[0];
    menu.group.clear();
    menu.updateItem = function(row, height, centerY, ratio) {
        var distance = centerY - FlxG.height * 0.5;
        var targetY = centerY + 36 + distance * 56 / height - height * 0.5;
        row.x = (FlxG.width - row.width) * 0.5;
        row.y = CoolUtil.fpsLerp(row.y, targetY, ratio);
        row.alpha = (distance == 0 ? 1 : 0.6) * FlxMath.bound((row.y - 86) / 44, 0, 1);
    };
    var config = Xml.parse(Assets.getText(Paths.xml("config/credits"))).firstElement();
    for (credit in config.elementsNamed("credit")) {
        var row = new FlxSpriteGroup();
        var txt = creditText(credit.get("name") + "\n" + credit.get("desc"), 0.9);
        var icon = new FlxSprite().loadGraphic(Paths.image("credits/" + credit.get("icon")));
        var size = Std.parseInt(credit.get("size"));
        var factor = size / Math.max(icon.width, icon.height);
        icon.scale.set(factor, factor);
        icon.updateHitbox();
        icon.antialiasing = true;
        if (credit.get("portrait") != "false") icon.shader = new CustomShader("engine/circleProfilePicture");
        icon.x = (txt.width - icon.width) * 0.5;
        txt.y = icon.height + 12;
        row.add(icon);
        row.add(txt);
        menu.add(row);
        links.push(credit.get("url"));
    }

    if (Options.gameplayShaders){
        boilShader = new CustomShader("lineboil");
        boilShader.data.scale.value = [1.0, 1.0];
        boilShader.data.strength.value = [0.2];
        boilShader.data.fps.value = [6.0];
        boilShader.data.time.value = iTime;
        boilNoise = new BitmapData(256, 256, false, 0xFFFFFFFF);
        boilNoise.perlinNoise(24, 24, 4, 1337, false, true, 1, true);
        boilShader.data.noise.input = boilNoise;
        boilShader.data.noise.wrap = Context3DWrapMode.REPEAT;
        FlxG.game.addShader(boilShader);
    }

    darkenShader = new CustomShader('darkenbutlights');
    darkenShader.tint = [0.042, 0.032, 0.15, 0.9];
    darkenShader.threshold = 0.105;
    darkenShader.gradientY = 0.5;
    darkenShader.gradientHeight = 0.125;
    darkenShader.strength = 0.4;
    FlxG.game.addShader(darkenShader);
}

function creditText(value:String, size:Float) {
    var txt = new Alphabet(0, 0, value, "bold");
    txt.alignment = 1; 
    //AlphabetAlignment.CENTER
    var factor = Math.min(size, (FlxG.width - 64) / txt.width);
    txt.scale.set(factor, factor);
    txt.updateHitbox();
    return txt;
}

// Web port: taps
var webTapX:Float = 0; var webTapY:Float = 0;
function webTapped():Bool {
	if (FlxG.mouse.justPressed) { webTapX = FlxG.mouse.screenX; webTapY = FlxG.mouse.screenY; }
	return FlxG.mouse.justReleased && Math.abs(FlxG.mouse.screenX - webTapX) < 12 && Math.abs(FlxG.mouse.screenY - webTapY) < 12;
}

var webLast:Int = 0;
function update(elapsed:Float) {
    if (tree.length == 0) return;
    var menu = tree[0];
    var webPick = false;
    if (webTapped()) webPick = menu.curSelected == webLast && FlxG.mouse.overlaps(menu.members[menu.curSelected]); // tapping the chosen person opens their page
    if (!FlxG.mouse.pressed) webLast = menu.curSelected;
    if ((controls.ACCEPT || webPick) && links[menu.curSelected] != "")
        CoolUtil.openURL(links[menu.curSelected]);

    var motionTime = Conductor.songPosition / 3000;
    var motionLerp = 1 - Math.pow(0.95, elapsed * 60);
    FlxG.camera.scroll.x = FlxMath.lerp(FlxG.camera.scroll.x, FlxSimplex.simplex(motionTime, 0) * 4, motionLerp);
    FlxG.camera.scroll.y = FlxMath.lerp(FlxG.camera.scroll.y, FlxSimplex.simplex(motionTime, 1) * 4, motionLerp);

    if (Options.gameplayShaders){
        iTime[0] = time += elapsed;
    }
}

function destroy() {
    FlxG.camera.scroll.set();
}