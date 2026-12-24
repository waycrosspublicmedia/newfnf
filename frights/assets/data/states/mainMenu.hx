import flixel.util.FlxStringUtil;

import funkin.editors.EditorPicker;
import funkin.savedata.FunkinSave;

var people:Array<String> = [
    ['bf', 'Bee_Eff0702'],
    ['gf', 'XxGrlFrndxX'],
    ['pico', 'PeaCock0430'],
    ['nene', 'seal_clubber99'],
    ['noob', 'NubIzHere589']
];
var friends = [for (p in people) if (p[0] != FlxG.save.data.lastChar && ['bf'=>'nene','pico'=>'gf'][FlxG.save.data.lastChar] != p[0]) p];
var songGroup:FlxTypedGroup<FunkinSprite>;

var dir:String = 'menus/main/';
var ads = Paths.getFolderContent('images/' + dir + 'ads');
var scale:Float = 0.665;
var username:String;

var songs = FlxG.save.data.lastChar == 'bf' ? FlxG.save.data.lastPlayedHalloween : FlxG.save.data.lastPlayedHalloween.filter(function(s) {
    if (!Assets.exists(Paths.file('songs/' + s + '/meta.json'))) return false; // web: 'data/../songs' does not resolve in a browser
    return (Json.parse(Assets.getText(Paths.file('songs/' + s + '/meta.json'))).variants ?? []).contains(FlxG.save.data.lastChar);
});
function postCreate() {
    CoolUtil.playMenuSong();
    FlxG.camera.bgColor = 0xFFE3E3E3;
    importScript('data/scripts/menuBar');
    curState = 0;

    for (a in 0...2) {
        add(ad = new FunkinSprite((a * 1095) + 20, 0, Paths.file('images/' + dir + 'ads/' + ads.splice(FlxG.random.int(0, ads.length - 1), 1)[0]))).setGraphicSize(146, 632);
        ad.updateHitbox();
        ad.screenCenter(FlxAxes.Y).y += 25;
    }

    for (p in people) if (p[0] == FlxG.save.data.lastChar) username = p[1];

    add(user = new FunkinSprite(190, 75, Paths.image(dir + FlxG.save.data.lastChar))).scale.set(scale, scale);
    user.updateHitbox();

    add(userText = new FlxText(405, 141, 0, 'Hello, ' + username + '!')).setFormat(Paths.font('newRobloxSemibold.ttf'), 35.665, FlxColor.BLACK);
    add(buildersClub = new FunkinSprite(398, 181, Paths.image(dir + 'buildersclub'))).scale.set(scale, scale);

    add(friendBox = new FunkinSprite(189, 320).makeSolid(910, 130, FlxColor.WHITE));
    add(friendText = new FlxText(188, 273, 0, 'Friends (' + friends.length + ')')).setFormat(Paths.font('newRobloxLight.ttf'), 30, FlxColor.BLACK);

    for (a => b in friends) {
        add(person = new FunkinSprite((a * 115) + 210, 330, Paths.image(dir + b[0])));
        person.setGraphicSize(95, 95);
        person.updateHitbox();

        add(friendText = new FlxText(person.x - 27.5, 423, 150, b[1])).setFormat(Paths.font('newRobloxLight.ttf'), 16.655, FlxColor.BLACK, 'center');
    }
    add(banner = new FunkinSprite(40, 365, Paths.image('menus/main/banner'))).scale.set(0.63, 0.63);
    banner.screenCenter(FlxAxes.X);

    add(contText = new FlxText(188, 733, 0, 'Continue Playing')).setFormat(Paths.font('newRobloxSemibold.ttf'), 24, FlxColor.BLACK);

    add(songGroup = new FlxTypedGroup(songs.length));
    for (a => b in songs) {
        songGroup.add(songBox = new FunkinSprite(189 + (a % 5) * 187.5, 774 + Math.floor(a / 5) * 230).makeSolid(160, 160, FlxG.random.color()));
        if (Assets.exists(Paths.image('menus/main/cover/' + b))) songBox.loadGraphic(Paths.image('menus/main/cover/' + b));
        songBox.setGraphicSize(160, 160);
        songBox.updateHitbox();
        songBox.antialiasing = Options.antialiasing;
        songBox.ID = a;

        add(whiteBox = new FunkinSprite(songBox.x, (songBox.y + songBox.height) + 5).makeSolid(160, 45, FlxColor.WHITE));
        add(name = new FlxText(songBox.x + 5, (songBox.y + songBox.height) + 6, 150, FlxStringUtil.toTitleCase(b))).setFormat(Paths.font('newRobloxLight.ttf'), 23, FlxColor.BLACK);
    }
    FlxG.state.forEachOfType(FlxSprite, sprite -> sprite.antialiasing = !Options.antialasing);
}

var scrollY:Float = 0;
var hovering:Bool = false;
var loadingSong:Bool = false;
// Web port: drag (finger or mouse) scrolls the page and keeps gliding; a press that does not move opens the song
var pressing:Bool = false;
var dragging:Bool = false;
var pressY:Float = 0;
var pressScroll:Float = 0;
var lastY:Float = 0;
var speed:Float = 0;
function postUpdate(elapsed:Float) {
    if (loadingSong) return;
    if (controls.DOWN_P) scrollY += 140;
    if (controls.UP_P) scrollY -= 140;
    if (controls.SWITCHMOD || FlxG.keys.justPressed.SEVEN) {
        persistentUpdate = false; 
        persistentDraw = true;

        if (!controls.SWITCHMOD) openSubState(new EditorPicker());
    }

    FlxG.camera.scroll.y = lerp(FlxG.camera.scroll.y, (scrollY = FlxMath.bound(FlxG.mouse.wheel != 0 ? scrollY - FlxG.mouse.wheel * 40 : scrollY, 0, 520)), 0.2);
    if (FlxG.mouse.overlaps(songGroup) != hovering) changeMouse((hovering = FlxG.mouse.overlaps(songGroup)) ? click : cursor);
    if (FlxG.mouse.justPressed) {
        pressing = FlxG.mouse.screenY > 55; // not on the top bar
        dragging = false;
        pressY = lastY = FlxG.mouse.screenY;
        pressScroll = scrollY = FlxG.camera.scroll.y;
        speed = 0;
    }
    else if (pressing && FlxG.mouse.pressed) {
        if (Math.abs(FlxG.mouse.screenY - pressY) > 14) dragging = true;
        if (dragging) {
            scrollY = FlxG.camera.scroll.y = FlxMath.bound(pressScroll + pressY - FlxG.mouse.screenY, 0, 520);
            speed = lerp(speed, lastY - FlxG.mouse.screenY, 0.5);
        }
        lastY = FlxG.mouse.screenY;
    }
    if (pressing && FlxG.mouse.justReleased) {
        pressing = false;
        if (dragging) scrollY = FlxMath.bound(scrollY + speed * 14, 0, 520);
        else for (s in songGroup) if (FlxG.mouse.overlaps(s)) { loadSong(songs[s.ID]); break; }
    }
}

function loadSong(song:String){
    if (loadingSong) return;
    loadingSong = true;
    FlxG.save.data.lastPlayedHalloween.remove(song);
    FlxG.save.data.lastPlayedHalloween.unshift(song);

    PlayState.loadSong(song, FlxG.save.data.lastChar == 'bf' ? 'hard' : FlxG.save.data.lastChar, FlxG.save.data.lastChar != 'bf' ? FlxG.save.data.lastChar : null);
    FlxG.switchState(new PlayState());
}

function destroy() {
    changeMouse(cursor);
    FlxG.camera.bgColor = 0;
}