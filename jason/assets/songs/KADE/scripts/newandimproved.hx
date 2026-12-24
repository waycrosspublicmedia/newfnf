var STIFFNESS = 350;
var DAMPING = 2 * Math.sqrt(STIFFNESS); // credit to whatever mod I got this from it was some dave and bambi one idek
var KICK = 1200;
var BLUR_SCALE = 0.08;
var MAX_BLUR = 40.0;
var BREATH_PERIOD = 3.5;
var BREATH_Y = 0.09;
var BREATH_X = 0.09;
var DIRS = [[-1.0, 0.0], [0.0, 1.0], [0.0, -1.0], [1.0, 0.0]];

var jiggle:CustomShader;
var posX:Float = 0;
var posY:Float = 0;
var velX:Float = 0;
var velY:Float = 0;
var time:Float = 0;
var baseScaleX:Float = 1;
var baseScaleY:Float = 1;
var shiftX:Float = 0;
var shiftY:Float = 0;

function postCreate() {
	baseScaleX = dad.scale.x;
	baseScaleY = dad.scale.y;

	jiggle = new CustomShader("jiggle");
	jiggle.uBlur = [0.0, 0.0];
	jiggle.uFrame = [0.0, 0.0, 0.0, 0.0];
	dad.shader = jiggle;
}

function onDadHit(event) {
	if (event.note.isSustainNote) return;
	var d = DIRS[event.direction % 4];
	velX += d[0] * KICK;
	velY += d[1] * KICK;
}

function update(elapsed:Float) {
	var dt = Math.min(elapsed, 1 / 30);
	time += dt;

	velX += (-STIFFNESS * posX - DAMPING * velX) * dt;
	velY += (-STIFFNESS * posY - DAMPING * velY) * dt;
	posX += velX * dt;
	posY += velY * dt;

	var blurX = velX * BLUR_SCALE;
	var blurY = velY * BLUR_SCALE;
	var blurLen = Math.sqrt(blurX * blurX + blurY * blurY);
	if (blurLen > MAX_BLUR) {
		blurX *= MAX_BLUR / blurLen;
		blurY *= MAX_BLUR / blurLen;
	}

	var breath = (Math.sin(time * 2 * Math.PI / BREATH_PERIOD) + 1) * 0.5;
	var sx = baseScaleX * (1 + BREATH_X * breath);
	var sy = baseScaleY * (1 + BREATH_Y * breath);
	dad.scale.set(sx, sy);

	var wantX = -(dad.frameWidth * 0.5 - dad.origin.x) * (sx - baseScaleX) + posX * sx;
	var wantY = -(dad.frameHeight - dad.origin.y) * (sy - baseScaleY) + posY * sy;
	dad.x += wantX - shiftX;
	dad.y += wantY - shiftY;
	shiftX = wantX;
	shiftY = wantY;

	if (dad.frame != null) {
		var f = dad.frame.frame;
		jiggle.uFrame = [f.x, f.y, f.x + f.width, f.y + f.height];
	}
	jiggle.uBlur = [blurX, blurY];
}
