import flixel.util.FlxStringUtil;
import funkin.menus.credits.CreditsMain;
import funkin.options.OptionsMenu;
import funkin.backend.MusicBeatState;
import funkin.backend.utils.DiscordUtil;

var images:Array<String> = ['lines', 'logo', 'menu', 'robux'];
var options:Array<String> = ['Home', 'Avatar', 'Options', 'Credits'];

var optionGroup:FlxTypedGroup<FunkinText>;
public static var curState:Int = 0;

function postCreate() {
    DiscordUtil.changePresence("In the Menus", null);
    FlxG.cameras.add(camBAR = new FlxCamera(), false).bgColor = FlxColor.TRANSPARENT;

    add(blueBar = new FunkinSprite().makeSolid(FlxG.width, 55, 0xFF0574BB)).scrollFactor.set();
    blueBar.camera = camBAR;
    
    for (a => b in images) {
        add(thing = new FunkinSprite((a <= 1) ? (a * 60) + 30 : (a * 70) + 950, 8, Paths.image('menus/' + b))).scrollFactor.set();
        thing.camera = camBAR;
        thing.scale.set(0.665, 0.665);
        thing.updateHitbox();
    }

    add(optionGroup = new FlxTypedGroup(options.length));
    for (a => b in options) {
        optionGroup.add(option = new FlxText((a * 120) + 200, 7, 0, FlxStringUtil.toTitleCase(b))).setFormat(Paths.font('newRobloxLight.ttf'), 28, FlxColor.WHITE).scrollFactor.set();
        option.camera = camBAR;
        option.ID = a;
    }
}

var hovering:Bool = false;
// web: the bar is fixed to the screen, so compare screen positions (page positions are off once the menu is scrolled)
function over(o) return FlxG.mouse.screenX >= o.x - 18 && FlxG.mouse.screenX <= o.x + o.width + 18 && FlxG.mouse.screenY >= camBAR.y && FlxG.mouse.screenY <= camBAR.y + 58;
function overBar() { for (o in optionGroup) if (over(o)) return true; return false; }
function postUpdate() {
    if (overBar() != hovering) changeMouse((hovering = overBar()) ? click : cursor);

    if (FlxG.mouse.justPressed) for (o in optionGroup) if (over(o) && o.ID != curState) {
        MusicBeatState.skipTransIn = MusicBeatState.skipTransOut = true;
        curState = o.ID;
        FlxG.switchState(switch(o.ID) {
            case 0: new MainMenuState();
            case 1: new ModState('avatar');
            case 2: new ModState('optionsState');
            case 3: new ModState('credits');
        });
    }

    if (curState == 1) camBAR.y = lerp(camBAR.y, (FlxG.mouse.y < 150 || Options.mobileTouchControls) ? 0 : -55, 0.1);
}

function destroy() changeMouse(cursor);