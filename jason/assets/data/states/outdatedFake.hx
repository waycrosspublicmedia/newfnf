import flixel.text.FlxText;
import flixel.text.FlxTextBorderStyle;
import flixel.util.FlxColor;
import funkin.menus.MainMenuState;

var URL = "https://github.com/KadeArchive/Kade-Engine/releases/tag/1.8";

var bg;
var logo;
var t = 0;
var leaving = false;

function create() {
    FlxG.camera.bgColor = 0xFF000000;

    bg = new FlxSprite().loadGraphic(Paths.image("menus/mainmenu/week54prototype"));
    bg.setGraphicSize(0, FlxG.height);
    bg.updateHitbox();
    bg.screenCenter();
    bg.alpha = 0.4;
    add(bg);

    logo = new FlxSprite().loadGraphic(Paths.image("menus/mainmenu/KadeEngineLogo"));
    logo.setGraphicSize(250, 0);
    logo.updateHitbox();
    logo.x = FlxG.width - logo.width + 20;
    logo.y = 5;
    add(logo);

    var message = "Your Kade Engine is outdated!\n" //took an entire hour to figure this out ok? ok
        + "You are on 1.5.4\n"
        + "while the most recent version is 1.8.\n\n"
        + "What's new:\n\n"
        + "- New options menu\n"
        + "- New animation debug screen\n"
        + "- Middle scroll\n"
        + "- Lane transparency\n"
        + "- Added noteskin support + new circle skin\n"
        + "- Fixed input on rates\n"
        + "- Fixed rates on longer maps so they are more stable\n"
        + "& more changes and bugfixes in the full changelog\n\n"
        + "Press Space to view the full changelog and update\n"
        + "or ESCAPE to ignore this";

    var txt = new FlxText(0, 0, FlxG.width, message, 32);
    txt.setFormat(Paths.font("vcr.ttf"), 32, 0xFFFFFFFF, "center", FlxTextBorderStyle.OUTLINE, 0xFF000000);
    txt.borderSize = 2;
    txt.alpha = 0.70;
    txt.screenCenter();
    add(txt);

    var warning = new FlxText(0, 0, FlxG.width, "WARNING: This mod contains flashing lights and depictions of blood.\nPlayer discretion is advised.", 24);
    warning.setFormat(Paths.font("vcr.ttf"), 24, 0xFFFFD84A, "center", FlxTextBorderStyle.OUTLINE, 0xFF000000);
    warning.borderSize = 2;
    warning.y = FlxG.height - warning.height - 20;
    warning.alpha = 0.4;

    add(warning);
}

function update(elapsed) {
    t += elapsed;

    var c = 0.5 - 0.5 * Math.cos(t * Math.PI * 2 / 17); // tint tim
    var tint = FlxColor.interpolate(0xFFFF0000, 0xFF0000FF, c);
    bg.color = FlxColor.interpolate(0xFFFFFFFF, tint, 0.6);

    var phase = t * Math.PI / 2;
    logo.angle = Math.sin(phase) * 10;
    logo.alpha = 0.25 + (1 - 0.25) * Math.abs(Math.cos(phase));

    if (leaving) return;

    if (FlxG.keys.justPressed.SPACE) {
        FlxG.openURL(URL); // idk why this is so delayed but it works
    } else if (FlxG.keys.justPressed.ESCAPE) {
        leaving = true;
         FlxG.switchState(new TitleState());
    }
}
