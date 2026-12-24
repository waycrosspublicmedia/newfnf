import flixel.text.FlxText.FlxTextBorderStyle;

var negro:FlxSprite;
var texto:FlxText;
var t:FlxTween;

function onCreate()
{
    negro = new FlxSprite(-1049, -1520).makeGraphic(3500, 3500, FlxColor.BLACK);
    negro.alpha = 0;
    addBehindGF(negro);

    texto = new FlxText(65, -80, FlxG.width + 250, "", 335);
    texto.alignment = "center";
	texto.setFormat(Paths.font("SpecialElite.ttf"), 335, FlxColor.WHITE, "center", FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
    texto.borderSize = 4.5;
    texto.angle = -5;
    addBehindDad(texto);

    t = FlxTween.tween(texto, {angle: 0}, 0.45);
}

var a = 0;
var b = 0;

function onEvent(name:String, value1:String, value2:String, strumTime:Float)
{
    if (name == "lyricsmia"){
        if (value1 == "true"){
            if (negro.alpha == 0) FlxTween.tween(negro, {alpha: 0.85}, 0.7);
            if (a == 0) a = 1; else a = 0;

            if (a == 0) texto.angle = -1;
            if (a == 1) texto.angle = 1;

            b += 1;
            trace(b);

            if (texto.angle != 0 && t.active) t.cancel();
            if (b < 19) t = FlxTween.tween(texto, {angle: 0}, 0.45);
            texto.text = value2;
        }else{ FlxTween.tween(negro, {alpha: 0}, 0.7); texto.text = ""; }
    }
}