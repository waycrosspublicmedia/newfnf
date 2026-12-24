var people:Array<String> = [
    ['saki', 'https://x.com/wiretapsaki'],
    ['kegor', 'https://x.com/kegorfegor'],
    ['vechett', 'https://x.com/vechettlol'],
    ['kuro', 'https://x.com/kur0_music'],
    ['finn', 'https://x.com/MistaFinnstaALT'],
    ['galaxy', 'https://x.com/galaxy_mp3'],
    ['chase', 'https://x.com/hoodaloo21'],
    ['jay', 'https://x.com/jayfondles_u'],
    ['doret', 'https://x.com/SrDoret'],
    ['lemz', 'https://x.com/LemonBluezYT'],
    ['oodles', 'https://x.com/Oodles_Guy'],
    ['shag', 'https://x.com/ShagsterTr59721'],
    ['balt', 'https://x.com/Kobalts19'],
    ['mya', 'https://x.com/mcglitchedyt'],
    ['rand', 'https://x.com/RandumGuy03'],
    ['blu', 'https://www.youtube.com/channel/UCIwzgBr6j74T1II9IiLeT2g'],
    ['sunny', 'https://x.com/CoolSunnyBoi_'],
    ['awlie', 'https://x.com/OLLIEE617283']
];

function postCreate() {
    FlxG.camera.bgColor = 0xFFE3E3E3;
    importScript('data/scripts/menuBar');

    add(fothLogo = new FunkinSprite(0, 60, Paths.image('menus/fothLogo')).screenCenter(FlxAxes.X));

    add(creditGrp = new FlxTypedGroup());
    for (a in 0...people.length) {
        if (a < 4) {
            creditGrp.add(cred = new FunkinSprite(15 + (a % 2) * 1008, 120 + (a < 2 ? 0 : 120), Paths.image('menus/credits/' + people[a][0]))).antialiasing = Options.antialiasing;
        } else {
            creditGrp.add(cred = new FunkinSprite(15 + ((a - 4) % 5) * 252 + (a >= 14 ? 126 : 0), 360 + Math.floor((a - 4) / 5) * 120, Paths.image('menus/credits/' + people[a][0]))).antialiasing = Options.antialiasing;
        }
        cred.setGraphicSize(237, 104);
        cred.updateHitbox();
    }
}

var hovering:Bool = false;
function update(elapsed:Float) {
    if ((FlxG.mouse.overlaps(creditGrp) || FlxG.mouse.overlaps(fothLogo)) != hovering) changeMouse((hovering = FlxG.mouse.overlaps(creditGrp) || FlxG.mouse.overlaps(fothLogo)) ? click : cursor);
    if (!FlxG.mouse.justPressed) return;

    if (FlxG.mouse.overlaps(fothLogo)) CoolUtil.openURL('https://x.com/FunkinHeights');
    for (a in 0...creditGrp.length) if (FlxG.mouse.overlaps(creditGrp.members[a])) CoolUtil.openURL(people[a][1]);
}

function destroy()
    changeMouse(cursor);