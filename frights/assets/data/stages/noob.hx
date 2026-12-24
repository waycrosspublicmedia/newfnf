import openfl.display.BlendMode;
import flixel.addons.display.FlxBackdrop;

var twilly:FunkinSprite;

function create(){
	SunAdd.blend = ThingAdd.blend = BlendMode.ADD;
	dfng.blend = BlendMode.MULTIPLY;
}

var daPeople:Array<String> = [
    ['sketch1', true],
	['vechett', true],
	['oodles', true],
    ['kuro', true],
    ['aiden', true]
];
var peopleGroup:FlxTypedGroup<FlxSprite>;

function postCreate() {
    var clouds = new FlxBackdrop(Paths.image('stages/noob/cloudsnoob'), FlxAxes.X);
    clouds.y = -400;
    clouds.velocity.set(20, 0);
    clouds.scrollFactor.set(0.55, 0.55);
    insert(3, clouds);

	insert(members.indexOf(foregroundnoob), peopleGroup = new FlxTypedGroup(daPeople.length));
    for (a in 0...daPeople.length){
        var daPerson = daPeople[a][0];
        var person = new FunkinSprite(0, 530, Paths.image('stages/noob/chars/' + daPerson));
		person.addAnim('idle', daPerson, 24, true);
		person.playAnim('idle', true);
        switch(daPerson){
            case 'aiden':
                person.scale.set(1.7, 1.7);
                person.y -= 250;
            case 'kuro':
                person.scale.set(1.7, 1.7);
                person.y -= 400;
        }
		person.scale.set(1.3, 1.3);
        var isRight = FlxG.random.bool(50);
		person.x = (isRight) ? -2000 : 2400;
		person.flipX = !isRight;
        peopleGroup.add(person);
    }
}

var canGo:Bool = true;
function beatHit(curBeat:Int) {
	if (FlxG.random.bool(7) && canGo){
        var fart = FlxG.random.int(0, daPeople.length-1);
        if (daPeople[fart][1]){
            canGo = false;
            new FlxTimer().start((Conductor.crochet / 1000) * 16, function(){
                canGo = true;
            });
            var daPerson = peopleGroup.members[fart];
            FlxTween.tween(daPerson, {x: (daPerson.x == -2000) ? 2400 : -2000}, FlxG.random.float(12, 17), {onComplete: function(){
                remove(daPerson, true);
                daPerson.destroy();
            }});
            daPeople[fart][1] = false;
        }
    }
}