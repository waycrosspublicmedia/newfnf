var sky:FlxSprite;
var clouds:FlxSprite;
var bghouses:FlxSprite;
var front:FlxSprite;
function postCreate(){
    sky = new FlxSprite(-1500, -700).loadGraphic(Paths.image('bgs/eddsworld/sky'));
    sky.scrollFactor.set(0.3, 0.3);
    insert(members.indexOf(gf)-1,sky);

    clouds = new FlxSprite(-1500, -700).loadGraphic(Paths.image('bgs/eddsworld/clouds'));
    clouds.scrollFactor.set(0.5, 0.5);
    insert(members.indexOf(sky)+1,clouds);

    bghouses = new FlxSprite(-1800, -700).loadGraphic(Paths.image('bgs/eddsworld/bghouses'));
    bghouses.scrollFactor.set(0.7, 0.7);
    insert(members.indexOf(clouds)+1,bghouses);
    
    front = new FlxSprite(-1800, -700).loadGraphic(Paths.image('bgs/eddsworld/front'));
    insert(members.indexOf(bghouses)+1,front);

    strumLines.members[3].characters[0].scrollFactor.set(1, 1);

    remove(strumLines.members[2].characters[0]);
    insert(5, strumLines.members[2].characters[0]);
    strumLines.members[2].characters[0].x += 250;
    strumLines.members[2].characters[0].y -= 80;
    strumLines.members[2].characters[0].scrollFactor.set(1, 1);

    remove(strumLines.members[4].characters[0]);
    insert(5, strumLines.members[4].characters[0]);
    strumLines.members[4].characters[0].x += 700;
    strumLines.members[4].characters[0].y -= 130;
    strumLines.members[4].characters[0].scrollFactor.set(1, 1);
    strumLines.members[4].characters[0].scale.set(0.95, 0.95);
    strumLines.members[4].characters[0].animation.finishCallback = (a)->{
		if (a == 'animidle') {
			strumLines.members[4].characters[0].animation.play('idle');
		}
	}
}

var blinkbool:Int = null;
var look:Int = null;
function beatHit(curBeat){
    if (curBeat % 2 == 0){
        if (strumLines.members[2].characters[0].getAnimName() == 'idle'){
            blinkbool = FlxG.random.int(1, 3);
            if (blinkbool == 1){
                strumLines.members[2].characters[0].playAnim('blink', false);
            }
        }
    }
    if (curBeat % 4 == 0){
        if (strumLines.members[4].characters[0].getAnimName() == 'idle'){
            look = FlxG.random.int(1, 8);
            if (look == 1){
                strumLines.members[4].characters[0].playAnim('animidle', false);
            }
        }
    }
}
