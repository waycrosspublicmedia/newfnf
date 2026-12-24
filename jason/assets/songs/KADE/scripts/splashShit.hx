import flixel.FlxSprite;
import flixel.tweens.FlxTween;
import flixel.tweens.FlxEase;
import flixel.graphics.FlxGraphic;
import openfl.display.BitmapData;
import openfl.display.BlendMode;

var GLOW_RGB = 0xC80000;

var glowGraphic:FlxGraphic;
var ringGraphic:FlxGraphic;

function create() {
    glowGraphic = buildGraphic(160, false);
    glowGraphic.destroyOnNoUse = false;
    
    ringGraphic = buildGraphic(160, true);
    ringGraphic.destroyOnNoUse = false;
}

function buildGraphic(size:Int, ring:Bool):FlxGraphic {
    var bmp = new BitmapData(size, size, true, 0x00000000);
    var c = size / 2;
    for (px in 0...size) {
        for (py in 0...size) {
            var d = Math.sqrt((px - c) * (px - c) + (py - c) * (py - c)) / c;
            var a = 0.0;
            if (ring) {
                a = 1 - Math.abs(d - 0.82) / 0.07;
                if (a <= 0) continue;
                a = a * a;
            } else {
                if (d >= 1) continue;
                a = Math.pow(1 - d, 2.6);
            }
            bmp.setPixel32(px, py, (Std.int(a * 255) << 24) | GLOW_RGB);
        }
    }
    return FlxGraphic.fromBitmapData(bmp, true);
}

function onPlayerHit(event) {
    if (!event.showSplash) return;
    event.showSplash = false;

    var strum = event.note.strumLine.members[event.direction];
    spawnSplash(strum.x + strum.width / 2, strum.y + strum.height / 2);
}

function spawnSplash(x:Float, y:Float) {
    var glow = new FlxSprite().loadGraphic(glowGraphic);
    glow.antialiasing = true;
    glow.blend = BlendMode.ADD;
    glow.cameras = [camHUD];
    glow.scrollFactor.set();
    glow.setPosition(x - glow.width / 2, y - glow.height / 2);
    glow.scale.set(0.4, 0.55);
    glow.alpha = 0.8;
    add(glow);
    FlxTween.tween(glow, {alpha: 0, "scale.x": 1.0, "scale.y": 1.5}, 0.7, {
        ease: FlxEase.quadOut,
        onComplete: function(_) { remove(glow); glow.destroy(); }
    });

    var ring = new FlxSprite().loadGraphic(ringGraphic);
    ring.antialiasing = true;
    ring.blend = BlendMode.ADD;
    ring.cameras = [camHUD];
    ring.scrollFactor.set();
    ring.setPosition(x - ring.width / 2, y - ring.height / 2);
    ring.scale.set(0.4, 0.4);
    ring.alpha = 0.6;
    add(ring);
    FlxTween.tween(ring, {alpha: 0, "scale.x": 1.0, "scale.y": 1.0}, 0.6, {
        ease: FlxEase.expoOut,
        onComplete: function(_) { remove(ring); ring.destroy(); }
    });
}