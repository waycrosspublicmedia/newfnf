importScript('data/scripts/dropshadow-effect');

var ppl:Array<String> = [
    //char, brightness, hue, contrast, sat, canScroll
    ['emma', -55, -25, -40, 25, false],
    ['bf', -60, -20, -20, -10, true],
    ['sojawooz', -63, -20, -10, -35, true],
    ['kobalt', -45, 5, -35, -25, true]
];
var pplGrp:FlxTypedGroup<FlxSprite>;
public static var it:FunkinSprite;

function create(){
    ADD.blend = 0;

    for (a in [boyfriend, gf, dad]){
        var dropShadow = getDropShadow(a);

	    dropShadow.setAdjustColor(-40, -35, 5, -20); // brightness, hue, contrast, saturation
	    dropShadow.color = 0xFF30396E; // the color for your drop shadow
	    dropShadow.angle = 90; // the angle for your drop shadow
	    dropShadow.distance = 15; // the distance for your drop shadow
	    dropShadow.set_strength(1.1);
        a.scale.x *= 0.7;
        a.scale.y *= 0.7;
        a.updateHitbox();
    }

    add(it = new FunkinSprite(0, 1260, Paths.image('stages/helperbot-pico/chars/it'))).scale.set(1.64, 1.64);
	it.addAnim('idle', 'Emma', 24, true);
	it.playAnim('idle', true);

    add(pplGrp = new FlxTypedGroup(ppl.length));
    for (a in 0...ppl.length){
        pplGrp.add(person = new FunkinSprite(0, 1290, Paths.image('stages/helperbot-pico/chars/' + ppl[a][0]))).scale.set(1.64, 1.64);
		person.addAnim('idle', ppl[a][0] + 'Run', 24, true);
		person.playAnim('idle', true);
        person.antialiasing = Options.antialiasing;

        var adjustColor = new CustomShader('adjustColor');
        adjustColor.brightness = ppl[a][1];
        adjustColor.hue = ppl[a][2];
        adjustColor.contrast = ppl[a][3];
        adjustColor.saturation = ppl[a][4];
        person.shader = adjustColor;

        if (ppl[a][0] == 'kobalt') person.y -= 200;

        var isRight = FlxG.random.bool(50);
        person.flipX = isRight;
        person.x = (isRight) ? -1200 : 4400;

        if (ppl[a][0] == 'emma') it.setPosition(person.x + 115, 755);
    }
}

public var canGo = true;
function beatHit(curBeat:Int) {
	if (FlxG.random.bool(4) && canGo){
        var isRight = pplGrp.members[0].x == -1200;
        var char = [for (a in 1...ppl.length) if (ppl[a][5] && pplGrp.members[a].x == (isRight ? -1200 : 4400)) a][0];
        canGo = false;

        pplGrp.members[0].flipX = isRight;
        it.setPosition(pplGrp.members[0].x + (isRight ? 110 : 155), pplGrp.members[0].y - 500);
        
        if (char != null && playerRemaining > 3) {
            FlxTween.tween(pplGrp.members[char], {x: isRight ? 4400 : -1200}, 12, {onComplete: () -> {
                remove(pplGrp.members[char].destroy(), true);
                ppl[char][5] = false;
                new FlxTimer().start(FlxG.random.float(4, 6), _ -> remaining(1));
            }});
        }

        FlxTween.tween(pplGrp.members[0], {x: isRight ? 4400 : -1200}, 12, {startDelay: 3, onComplete: () -> canGo = true});
        FlxTween.tween(it, {x: isRight ? 4400 + 110 : -1200 + 155}, 12, {startDelay: 3});
    }
}