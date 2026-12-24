import backend.StateManager;
import backend.ClientPrefs;

function isInitialState() {
    return true;
}
var texto:FlxText;
function create(state) {
    var fondo:FlxSprite = new FlxSprite().makeGraphic(FlxG.width,FlxG.height,FlxColor.BLACK);
    add(fondo);

    texto = new FlxText(0,-10,0,"
    CUIDADO / WARNING:
    Este mod contiene luces parpadeantes\nlas cuales pueden afectar a personas que poseen epilepsia,\nsi tienes esta condición, ten cuidado!
    This mod contains flashing lights\nthat may affect people with epilepsy.\nIf you have this condition, please be careful!
    Press Enter to continue / Backspace to disable it\nPresiona Enter para continuar / Backspace para desactivarlo", 45);
    texto.alignment = "center";
    texto.font = "Arial";
    texto.screenCenter(0x01);
    add(texto);
}

function update(){
    if (FlxG.keys.justPressed.R) StateManager.switchState('Warning');
    if (controls.ACCEPT) {texto.kill(); StateManager.switchState('MainMenuState');}
    if (controls.BACK) {texto.kill(); StateManager.switchState('MainMenuState'); ClientPrefs.data.flashing = false;}
}