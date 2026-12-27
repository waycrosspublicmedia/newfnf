import flixel.math.FlxRect;

static var healthframe:FlxSprite;
static var healthfill:FlxSprite;
static var lerpedHealth:Float;
static var fillRect = new FlxRect();
var splitX:Int;

function create() {
    healthframe = new FlxSprite().loadGraphic(Paths.image("game/healthbar/healthBar"));
    healthfill = new FlxSprite().loadGraphic(Paths.image("game/healthbar/healthBarWhite"));
}

function postCreate() {
    healthBar.visible = false;
    healthBarBG.visible = false;
    lerpedHealth = health;
    iconP2.defaultScale *= 1.1;

    healthframe.screenCenter(FlxAxes.X);
    healthframe.y = healthBar.y + (healthBar.height - healthframe.height) * 0.5 - 10;
    if (Options.downscroll){
        iconP1.y -= 10;
        iconP2.y -= 5;
    }

    healthfill.onDraw = () -> {
        healthfill.color = dad.iconColor;
        healthfill.clipRect = fillRect.set(0, 0, splitX, healthfill.frameHeight);
        healthfill.draw();

        healthfill.color = boyfriend.iconColor;
        healthfill.clipRect = fillRect.set(splitX, 0, healthfill.frameWidth - splitX, healthfill.frameHeight);
        healthfill.draw();
        healthfill.clipRect = null;
    };

    for (part in [healthfill, healthframe]) {
        part.setPosition(healthframe.x, healthframe.y);
        part.scrollFactor.set();
        part.camera = camHUD;
        insert(members.indexOf(healthBar), part);
        hudElements.push(part);
    }
    updateHealthFill();
}

function postUpdate(elapsed:Float) {
    lerpedHealth = CoolUtil.fpsLerp(lerpedHealth, FlxMath.bound(health, 0, maxHealth), 1 / 4);
    updateHealthFill();
}

function updateHealthFill() {
    var percent = FlxMath.bound(lerpedHealth / maxHealth, 0, 1);
    splitX = 676 - Math.round(658 * (PlayState.opponentMode ? 1 - percent : percent));

    var center = healthfill.x + splitX;
    iconP1.x = center - Flags.ICON_OFFSET + 15;
    iconP2.x = center - iconP2.width + Flags.ICON_OFFSET - 15;
    iconP1.health = percent;
    iconP2.health = 1 - percent;
}