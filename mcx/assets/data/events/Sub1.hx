import funkin.editors.ui.UIColorwheel;
import flixel.text.FlxTextAlign;
import flixel.text.FlxTextBorderStyle;

var txt:String;
var realTxt:FlxText;

public var camOther = new FlxCamera();

function postCreate(){
    FlxG.cameras.add(camOther, false);
    camOther.bgColor = 0;
    camOther.alpha = 1;
}

function onEvent(e:EventGameEvent){
    if (e.event.name == "Sub1"){
        txt = e.event.params[0];

        if(realTxt != null){
            remove(realTxt);
        } 

        realTxt = new FlxText(Std.int(e.event.params[2]), Std.int(e.event.params[3]), FlxG.width, txt,16);
        realTxt.setFormat(Paths.font("FridayNight.ttf"), 32, e.event.params[1], FlxTextAlign.CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
        realTxt.borderSize = 5;
        realTxt.scale.set(1.1, 1.1);
        realTxt.cameras = [camOther];
        add(realTxt);
    }
}

function postUpdate(elapsed){
    if(realTxt != null){
        realTxt.scale.x = lerp(realTxt.scale.x, 1, elapsed * 20);
        realTxt.scale.y = lerp(realTxt.scale.y, 1, elapsed * 20);
    }    
}
    