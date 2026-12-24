import flixel.util.FlxAxes;
import flixel.text.FlxTextBorderStyle;
import funkin.menus.credits.CreditsMain;
import funkin.options.OptionsMenu;
import lime.system.System;
import funkin.backend.utils.CoolUtil;
import funkin.backend.utils.DiscordUtil;

var camMenu:FlxCamera = new FlxCamera();
var camOptions:FlxCamera = new FlxCamera();
var grpGroupOptions:FlxSpriteGroup;
var bg:FlxSprite;
var bg_3:FlxSprite;
var bg_4:FlxSprite;
var logo:FlxSprite;
var tadTxt:FunkinText;
var creditsTxt:FunkinText;
var hxandCNE:FlxSprite;
public var vhsShader = new CustomShader("vhs");
public var optionsArray:Array<String> = [
    "Play",
    "Options",
    "Credits",
    "Exit"
];

var canAccessDebugMenus:Bool = true;
static var isStarted:Bool = false;
static var curSelected:Int = 0;
var beats:Bool = true;
var canInteract:Bool = false;
var logoBop:Bool = false;

function create()
{
    DiscordUtil.call("onMenuLoaded", ["Main Menu"]);

    FlxG.mouse.visible = true;
    CoolUtil.playMenuSong(true);

    camMenu.bgColor = 0x0;
    FlxG.cameras.add(camMenu, false);

    camOptions.bgColor = 0x0;
    FlxG.cameras.add(camOptions, false);

    camMenu.addShader(vhsShader);
    camOptions.addShader(vhsShader);

    bg = new FlxSprite(-70, 0).loadGraphic(Paths.image("menu/menu_concept_4"));
    bg.camera = camMenu;
    bg.scale.set(1, 1);
    bg.scrollFactor.set(1, 1);
    add(bg);

    bg_3 = new FlxSprite(-70, 0).loadGraphic(Paths.image("menu/menu_concept_2"));
    bg_3.camera = camMenu;
    bg_3.scale.set(1, 1);
    bg_3.scrollFactor.set(0.7, 0.7);
    add(bg_3);

    bg_4 = new FlxSprite(-70, 0).loadGraphic(Paths.image("menu/menu_concept_1"));
    bg_4.camera = camMenu;
    bg_4.scale.set(1, 1);
    bg_4.scrollFactor.set(1, 1);
    add(bg_4);

    logo = new FlxSprite(0, -370).loadGraphic(Paths.image("menu/LogoMOD"));
    logo.scale.set(0.35, 0.35);
    logo.camera = camOptions;
    logo.screenCenter(FlxAxes.X);
    add(logo);

    tadTxt = new FunkinText(0, 200, 0, "Made with:", 40);
    tadTxt.setFormat(Paths.font("Adult-Swim-Font.ttf"), 40, FlxColor.WHITE);
    tadTxt.screenCenter(FlxAxes.X);
    tadTxt.alpha = 0;
    tadTxt.antialiasing = Options.antialiasing;
    add(tadTxt);

    creditsTxt = new FunkinText(
        500, 50, 0,
        "girl director:\n" +
        "Lily - art, animation, conceptual art\n\n" +
        "Composer:\n" +
        "Cinder - Guilt composer\n\n" +
        "Artists:\n" +
        "ElbenjaG - art, 3D modeling, animation\n" +
        "Saint_Damien - art, conceptual art and help\n" +
        "Jesús Viloria - logo\n" +
        "Unkooldude - small help\n" +
        "THE COFFE ARTS - cover art\n" +
        "Solaria - art\n\n" +
        "Programming:\n" +
        "Zoulin! - code\n" +
        "bennydoodles.fla - Guilt chart\n\n" +
        "Special thanks:\n" +
        "tjghostly - menu theme\n" +
        "Strawberrycode - small coding help\n" +
        "'The grieving' belongs to GlobaLuna/xxZeroZonexx",
        32
    );

    creditsTxt.setFormat(Paths.font("Adult-Swim-Font.ttf"), 32, FlxColor.WHITE);
    creditsTxt.alignment = "center";
    creditsTxt.camera = camOptions;
    creditsTxt.alpha = 0;
    creditsTxt.antialiasing = Options.antialiasing;
    add(creditsTxt);

    hxandCNE = new FlxSprite(0, -370).loadGraphic(Paths.image("menu/CNE AND HX"));
    hxandCNE.scale.set(0.5, 0.5);
    hxandCNE.camera = camOptions;
    hxandCNE.alpha = 0;
    hxandCNE.screenCenter(FlxAxes.XY);
    add(hxandCNE);

    grpGroupOptions = new FlxSpriteGroup();
    grpGroupOptions.camera = camOptions;
    add(grpGroupOptions);

    for (i in 0...optionsArray.length)
    {
        var option = new FunkinText(150, 350 + (i * 90), 0, optionsArray[i], 80);
        option.setFormat(Paths.font("Adult-Swim-Font.ttf"), 80, FlxColor.WHITE, FlxTextBorderStyle.SHADOW, FlxColor.BLACK);
        option.borderSize = 3.5;
        option.antialiasing = Options.antialiasing;
        option.ID = i;
        grpGroupOptions.add(option);
    }

    changeSelection(0);

    if (isStarted)
    {
        bg.alpha = bg_3.alpha = bg_4.alpha = 1;
        logo.alpha = 1;
        grpGroupOptions.alpha = 1;
        tadTxt.visible = false;
        hxandCNE.visible = false;
        canInteract = true;
        logoBop = true;
    }
    else
    {
        introEEP();
    }
}
function introEEP()
{
    if (isStarted)
        return;

    for (asset in [grpGroupOptions, bg, bg_3, bg_4, logo])
        asset.alpha = 0;

    FlxTween.tween(tadTxt,{alpha: 1},0.1,{startDelay: 1});
    FlxTween.tween(hxandCNE,{alpha: 1},1,{startDelay: 2});
    FlxTween.tween(hxandCNE,{"scale.x": 0.6,"scale.y": 0.6},4,{startDelay: 2});
    new FlxTimer().start(4,
        function(tmr:FlxTimer)
        {
            tadTxt.visible = false;
            hxandCNE.visible = false;
        }
    );
    logo.y = -100;
    logo.scale.set(0.55, 0.55);


    FlxTween.tween(logo,{"scale.x": 0.6,"scale.y": 0.6},1,{ease: FlxEase.quadInOut,startDelay: 5});
    FlxTween.tween(logo,{alpha: 1},1,{ease: FlxEase.quadInOut,startDelay: 5,onComplete: _ ->
        {
            
        for (asset in [bg, logo, bg_3, bg_4]) FlxTween.tween(asset,{alpha: 1},1.5,{startDelay: 0.5});
        FlxTween.tween(logo,{"scale.x": 0.35,"scale.y": 0.35},2,{ease: FlxEase.quadInOut,startDelay: 0.5});
      FlxTween.tween(logo,{y: -370},2,{
    ease: FlxEase.quadInOut,
    startDelay: 0.5,
    onComplete: _ ->
    {
        FlxTween.tween(grpGroupOptions,{alpha: 1},1,{startDelay: 1});
        beats = false;
        logoBop = true;
        canInteract = true;
        isStarted = true;
    }
});
        }
        }
    );
}

function showCreditsEEP()
{
    FlxTween.cancelTweensOf(logo);
    FlxTween.cancelTweensOf(creditsTxt);

    FlxTween.tween(
        logo,
        {alpha: 0},
        1
    );

    FlxTween.tween(
        creditsTxt,
        {alpha: 1},
        1
    );
}


function fadeCreditsEEP()
{
    FlxTween.cancelTweensOf(logo);
    FlxTween.cancelTweensOf(creditsTxt);
    FlxTween.tween(logo,{alpha: 1},1);
    FlxTween.tween(creditsTxt,{alpha: 0},1);
}


function beatHit()
{
    if (curBeat % 2 == 0 && logoBop)
    {
        logo.scale.set(0.38, 0.38);
    }
}

function update(elapsed:Float)
{
    if (logoBop)logo.scale.set(lerp(logo.scale.x, 0.35, 0.2),lerp(logo.scale.y, 0.35, 0.2));
    updateMenuControls();
    updateCamera(elapsed);

    if (!canAccessDebugMenus)
        return;
}


function updateMenuControls()
{
    if (!canInteract)
        return;


    if (controls.ACCEPT)
    {
        optionSelected();
        return;
    }


    if (controls.UP_P)
    {
        changeSelection(-1, true);
    }
    else if (controls.DOWN_P)
    {
        changeSelection(1, true);
    }


    if (controls.BACK)
    {
        fadeCreditsEEP();
    }
}

function updateCamera(elapsed:Float)
{
    var moving = FlxMath.bound(elapsed * 2.2,0.5,2);
    camMenu.scroll.x = FlxMath.lerp(FlxG.camera.scroll.x,(FlxG.mouse.screenX - (FlxG.width / 3)) * 0.028,moving);
    camMenu.scroll.y = FlxMath.lerp(FlxG.camera.scroll.y,(FlxG.mouse.screenY - (FlxG.height / 3)) * 0.028,moving);
}


function changeSelection(change:Int = 0)
{
    curSelected = FlxMath.wrap(curSelected + change,0,optionsArray.length - 1);
    curOption = grpGroupOptions.members[curSelected];
    updateSelectionPositions();
}

function updateSelectionPositions()
{
    for (item in grpGroupOptions.members)
    {
        FlxTween.cancelTweensOf(item);
        FlxTween.tween(item,{x: item.ID == curSelected? 180: 160},0.2,{ease: FlxEase.cubeOut});
    }
}

function optionSelected()
{
    switch (optionsArray[curSelected])
    {
        case "Play":
            PlayState.loadSong("Guilt","hard");
            FlxG.switchState(new PlayState());

        case "Options":
            FlxG.switchState(new OptionsMenu());
        case "Credits":
            showCreditsEEP();
        case "Exit":
            // Web port: a browser tab cannot exit.
    }
}