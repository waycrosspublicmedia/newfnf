import haxe.io.Path;
import funkin.backend.utils.DiscordUtil;
import funkin.backend.MusicBeatState;

var chars:Array<String> = ['bf', 'pico', 'locked'];
var hovering:Bool = false;
var shown:Int = -1; // web: a finger jumps from button to button, so remember which character is on screen
var selecting:Bool = false;

var ogVol:Float = FlxG.sound.music?.volume ?? 1;
var selectGroup:FlxTypedGroup<FunkinSprite>;
var buttonGroup:FlxTypedGroup<FunkinSprite>;
var mosaicShader:CustomShader = new CustomShader('mosaic');

for (file in Paths.getFolderContent('images/menus/avatar/names'))
    if (Path.extension(file) == 'png') graphicCache.cache(Paths.image('menus/avatar/names/' + Path.withoutExtension(file)));

function create() {
    importScript('data/scripts/menuBar');
    add(bg = new FunkinSprite(-616, -328, Paths.image('menus/avatar/background')));
    bg.scale.set(0.67,0.67);

    add(hud = new FunkinSprite(0, 0, Paths.image('menus/avatar/hud'))).scale.set(0.67,0.67);
    hud.screenCenter().scrollFactor.set();

    add(selectGroup = new FlxTypedGroup(chars.length));
    add(buttonGroup = new FlxTypedGroup(chars.length));
    add(charGroup = new FlxTypedGroup(chars.length));
    for (a => b in chars) {
        charGroup.add(char = new FunkinSprite([110, 612, 120][a], [210, 310, 200][a], Paths.image('menus/avatar/characters/' + b))).scale.set(0.67,0.67);
        char.addAnim('edance', 'idle instance', 24, true);
        char.playAnim('edance');
        char.updateHitbox();
        if (b != FlxG.save.data.lastChar) char.visible = false;

        selectGroup.add(select = new FunkinSprite([757, 665, 1003][a], [273, 465, 465][a], Paths.image('menus/avatar/buttons/' + b + 'Select'))).scrollFactor.set();
        select.alpha = 0;
        select.ID = a;

        buttonGroup.add(button = new FunkinSprite([775, 687, 1015][a], [282, 475, 475][a], Paths.image('menus/avatar/buttons/' + b + (FlxG.save.data.unlockedChars.contains(b) ? '' : 'Locked')))).scrollFactor.set();
        if (b != FlxG.save.data.lastChar) button.color = 0xFFAAAAAA;
        char.antialiasing = select.antialiasing = button.antialiasing = Options.antialiasing;
    }

    add(nameTag = new FunkinSprite([120, 160, 160][chars.indexOf(FlxG.save.data.lastChar)], [100, 90, 70][chars.indexOf(FlxG.save.data.lastChar)], Paths.image('menus/avatar/names/' + FlxG.save.data.lastChar))).scale.set(0.75, 0.75);
    nameTag.updateHitbox();

    insert(members.indexOf(nameTag), spotlight = new FunkinSprite(-83, -150, Paths.image('menus/avatar/spotlight'))).blend = 0;
    spotlight.scale.set(0.67,0.67);
    spotlight.alpha = 0.7;

    for (spr in [bg, spotlight, nameTag]) spr.antialiasing = Options.antialiasing;
    DiscordUtil.changePresence("Changing Their Avatar", null);
}

function postUpdate() {
    spotlight.visible = FlxG.random.bool(97);
    for (char in charGroup) {
        char.alpha = lerp(char.alpha, 1, 0.3);
        char.x = lerp(char.x, [110, 612, 120][charGroup.members.indexOf(char)], 0.3);
    }
    
    camera.scroll.x = lerp(camera.scroll.x, (FlxG.mouse.x / FlxG.width) * 30 - 10, 0.045);
    camera.scroll.y = lerp(camera.scroll.y, (FlxG.mouse.y / FlxG.height) * 30 - 10, 0.045);
    FlxG.sound.music.volume = lerp(FlxG.sound.music.volume, selecting ? 0 : ogVol, 0.03);

    if (controls.BACK) {
        MusicBeatState.skipTransIn = MusicBeatState.skipTransOut = true;
        FlxG.switchState(new MainMenuState());
    }

    if (selecting) return;
    
    if (FlxG.mouse.overlaps(buttonGroup) != hovering) changeMouse((hovering = !hovering) ? click : cursor);

    for (s in selectGroup) {
        s.alpha = lerp(s.alpha, hovering && FlxG.mouse.overlaps(s) ? 1 : 0, 0.36);
        s.scale.set(lerp(s.scale.x, FlxG.mouse.overlaps(s) ? 1 : 0.95, 0.33), lerp(s.scale.y, FlxG.mouse.overlaps(s) ? 1 : 0.95, 0.36));
        
        if (hovering && FlxG.mouse.overlaps(s)) {
            if (shown != s.ID) changeSelect(shown = s.ID);
            if (FlxG.mouse.justPressed) selectChar(s.ID);
        }
    }
}


function changeSelect(id:Int) { 
    for (char in charGroup) char.visible = false;
    charGroup.members[id].visible = true;
    charGroup.members[id].alpha = 0;
    charGroup.members[id].x += 70;
    
    nameTag.loadGraphic(Paths.image('menus/avatar/names/' + (FlxG.save.data.unlockedChars.contains(chars[id]) ? chars[id] : 'locked')));
    nameTag.updateHitbox();
    nameTag.setPosition([120, 160, 190][id], [100, 90, 90][id]);
    nameTag.shader = mosaicShader;

    shaderEffect(true);
}

function selectChar(id:Int) {
    if (!FlxG.save.data.unlockedChars.contains(chars[id])) {
        FlxG.sound.play(Paths.sound('CS_locked'), 0.7);
        FlxG.camera.shake(0.0025, 0.35);
        return;
    }
    
    selecting = true;
    FlxG.camera.flash();
    FlxG.sound.play(Paths.sound('CS_confirm'), 0.7).onComplete = () -> selecting = false;
    for (i in 0...buttonGroup.length) buttonGroup.members[i].color = i == id ? 0xFFFFFFFF : 0xFFAAAAAA;

    FlxG.save.data.lastChar = chars[id];
    FlxG.save.flush();
}

function shaderEffect(fadeOut:Bool = false) { //taken from source Lol!
    setBlockTimer(0, fadeOut ? 1 : nameTag.width / 10, fadeOut ? 1 : nameTag.height / 10);
    setBlockTimer(1, fadeOut ? nameTag.width / 27 : nameTag.width / 73, fadeOut ? nameTag.height / 26 : nameTag.height / 6);
    setBlockTimer(2, nameTag.width / 10, nameTag.height / 10);
    if (fadeOut) setBlockTimer(3, 1, 1);
}

function setBlockTimer(frame:Int, ?forceX:Float, ?forceY:Float)
    new FlxTimer().start(frame / 30, _ -> mosaicShader.data.uBlocksize.value = [forceX ?? 10 * FlxG.random.int(1, 4), forceY ?? 10 * FlxG.random.int(1, 4)]);

function destroy() FlxG.sound.music.volume = ogVol;