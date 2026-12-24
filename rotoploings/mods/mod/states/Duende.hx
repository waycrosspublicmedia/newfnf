import backend.StateManager;
import lime.app.Application;

var text0:FlxText;
var text1:FlxText;

var duende0:FlxSprite;
var duende1:FlxSprite;
var duende2:FlxSprite;

function create(state) {
    FlxG.sound.playMusic(Paths.music('dejala'), 1);
    duende0 = new FlxSprite().loadGraphic(Paths.image("1/0"));
    duende0.scale.set(0.8,0.8);
    duende0.updateHitbox();
    add(duende0);
    
    duende1 = new FlxSprite().loadGraphic(Paths.image("1/2"));
    duende1.visible = false;
    duende1.scale.set(0.8,0.8);
    duende1.updateHitbox();
    add(duende1);

    duende2 = new FlxSprite().loadGraphic(Paths.image("1/3"));
    duende2.visible = false;
    duende2.scale.set(0.8,0.8);
    duende2.updateHitbox();
    add(duende2);

    text0 = new FlxText(400, 250, 0, "AGUS TU SABES", 15);
    text0.color = FlxColor.BLACK;
    add(text0);

    text1 = new FlxText(FlxG.width - 270, 220, 0, "", 15);
    text1.color = FlxColor.BLACK;
    add(text1);
}

var timepass:Float = 0;

function update(elapsed) {

    if (FlxG.keys.justPressed.BACKSPACE) {
        StateManager.switchState('MainMenuState');
        FlxG.sound.music.stop();
    }

    trace("timepassed: "+timepass);
    timepass += 1;
    Application.current.window.title = text0.text + "/" + text1.text;

    switch (timepass){
        case 248:
            text0.text = "QUE LA AAAAA \n AMOOOOO";
        case 613:
            text0.text = "";
            text1.text = "pero si yo \n la quiero \n tambien";
            duende2.visible = true;
            text1.y = text1.y - 20;
        case 705:
            duende2.visible = false;
            duende1.visible = true;
            text1.y = text1.y + 20;
            text0.x = text0.x + 50;
            text0.text = "ES CEDRIC";
            text1.text = "Y AGUS";
        case 809:
            text0.x = text0.x - 50;
            duende2.visible = false;
            duende1.visible = false;
            text1.text = "";
            text0.text = "SOY EL AIRE QUE ELLA RESPIRA \n AL DESPERTAAAR";
            text0.size = 10;
        case 1080:
            text0.text = "EL AGUA QUE LE DA VIDAAAAAA";
        case 1270:
            text0.text = "LAS LETRAS QUE LA \n CONSUELAAAN \n AGUS LA AMO";
        case 1549:
            duende2.visible = true;
            text0.text = "";
            text1.text = "SI ERES TODO ESO PUES\n YO SOY EL HOMBRE\n DE SU VIDAAAA";
            text1.size = 10;
        case 1818:
            text1.text = "MEJOR DICHO SU OTRA MITAAAAD";
            text1.size = 10;
        case 2005:
            text1.text = "EL PRINCIPE QUE ELLA ESPERABAAAA";
            text1.size = 10;
        case 2200:
            text1.text = "OH NONONO";
            text1.size = 15;
        case 2300:
            StateManager.switchState('MainMenuState');
            FlxG.sound.music.stop();
    }
}