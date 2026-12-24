var bords:FlxSprite;
public var vhsShader = new CustomShader("vhs");

function postCreate() {
    bg.loadGraphic(Paths.image("menu/EEP_BG"));
    bg.setGraphicSize(FlxG.width, FlxG.height);
    bg.screenCenter();
    bg.antialiasing = Options.antialiasing;

    FlxG.camera.addShader(vhsShader);
}