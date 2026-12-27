public var sunday:Character; public var darnell:Character; public var nene:Character;

var duetIcon:HealthIcon;
var isDuet:Bool = false;

function postCreate() {
	sunday = strumLines.members[2].characters[0];
	darnell = strumLines.members[3].characters[0];
	nene = strumLines.members[4].characters[0];
}

var lastChar1:String = 'pico';
public function setDuet(char1:Character, ?char2:Character) {
	isDuet = char2 != null;
	if (isDuet) {
		remove(iconP2);
		iconP2 = new HealthIcon(char1.getIcon(), true);
		iconP2.y = iconP1.y;
		iconP2.cameras = [camHUD];
		add(iconP2);

		remove(duetIcon);
		duetIcon = new HealthIcon(char2.getIcon(), true);
		duetIcon.y = iconP2.y + (downscroll ? -7 : 7);
		duetIcon.scale.set(0.75, 0.75);
		duetIcon.cameras = [camHUD];
		add(duetIcon);
		duetIcon.alpha = 0.001;
		FlxTween.tween(duetIcon, {alpha: 1}, 0.5, {ease: FlxEase.cubeOut});
	} else {
		FlxTween.tween(duetIcon, {alpha: 0.001}, 0.5, {ease: FlxEase.cubeIn, onComplete: () -> {remove(duetIcon);}});
		
		if (lastChar1 != char1.getIcon()) {
			remove(iconP2);
			iconP2 = new HealthIcon(char1.getIcon(), true);
			iconP2.y = iconP1.y;
			iconP2.cameras = [camHUD];
			add(iconP2);
			lastChar1 = char1.getIcon();
		}
	}
	
	healthBar.createFilledBar(char1.iconColor, 0xFF75BAE7);
	healthBar.updateBar();
}

function beatHit()
	if (isDuet)
		duetIcon.scale.set(0.9, 0.9);

function postUpdate(elapsed:Float)
	if (isDuet) {
		duetIcon.x = healthBar.x + (healthBar.width * (FlxMath.remapToRange(healthBar.percent, 0, 100, 0, 1)) + 48);
		duetIcon.scale.set(lerp(duetIcon.scale.x, 0.75, 0.33), lerp(duetIcon.scale.y, 0.75, 0.33));
		duetIcon.updateHitbox();

		duetIcon.health = 1 - (healthBar.percent / 100);
	}

function onDadHit()
	if (health > 0.1)
		health -= 0.01;

var lastCharacter:String = 'pico';
function onEvent(_)
	if (_.event.name == 'Camera Movement' && !isDuet) {
		var curChar:Character = strumLines.members[_.event.params[0]].characters[0];
		if (lastCharacter != curChar.getIcon() && curChar.curCharacter != 'wb-bf') {
			lastCharacter = curChar.getIcon();
			remove(iconP2);
			iconP2 = new HealthIcon(curChar.getIcon(), true);
			iconP2.y = iconP1.y;
			iconP2.cameras = [camHUD];
			add(iconP2);
	
			healthBar.createFilledBar(curChar.iconColor, 0xFF75BAE7);
			healthBar.updateBar();
		}
	}