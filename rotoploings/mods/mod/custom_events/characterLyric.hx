import flixel.math.FlxBasePoint;
import flixel.text.FlxTextBorderStyle;

var charData = [
    "mia200" => {offset: FlxBasePoint.get(520, 200), poseMap: [
        "singLEFT" => {offset: FlxBasePoint.get(-300, 200), angle: -25, velocity: FlxBasePoint.get(-200, -200)},
        "singDOWN" => {offset: FlxBasePoint.get(-300, 600), angle: -10, velocity: FlxBasePoint.get(0, -400)},
        "singUP" => {offset: FlxBasePoint.get(0, 0), angle: 10, velocity: FlxBasePoint.get(0, -400)},
        "singRIGHT" => {offset: FlxBasePoint.get(220, 200), angle:25, velocity: FlxBasePoint.get(400, -200)}
    ]},
    "leche200" => {offset: FlxBasePoint.get(400, 200), poseMap: [
        "singLEFT" => {offset: FlxBasePoint.get(-250, 250), angle: -25, velocity: FlxBasePoint.get(-200, -400)},
        "singDOWN" => {offset: FlxBasePoint.get(100, 500), angle: -10, velocity: FlxBasePoint.get(0, -400)},
        "singUP" => {offset: FlxBasePoint.get(0, -100), angle: 0, velocity: FlxBasePoint.get(0, -400)},
        "singRIGHT" => {offset: FlxBasePoint.get(480, 300), angle:25, velocity: FlxBasePoint.get(400, -200)}
    ]}
];

var lastLyric = "";
function onEvent(e, v1, v2, strumTime)
{
    if(e == "characterLyric")
    {
        if(lastLyric == v2)
            return;

        var char = (v1 == "dad") ? game.dad : game.boyfriend;

        new FlxTimer().start(0.05, function(){
            if(char.animation.curAnim.name == "idle")
                return;

            var lyric = new FlxText(char.x, char.y, null, v2, 40);
            lyric.color = FlxColor.fromRGB(char.healthColorArray[0], char.healthColorArray[1], char.healthColorArray[2]);
            lyric.borderSize = 3;
            lyric.borderColor = FlxColor.BLACK;
            lyric.borderStyle = FlxTextBorderStyle.OUTLINE;
            lyric.antialiasing = true;
            add(lyric);

            var data = charData.get(char.curCharacter);
            var offset = data.offset;
            lyric.x += offset.x;
            lyric.y += offset.y;

            var poseData = data.poseMap.get(char.animation.curAnim.name);
            var poseOffsets = poseData.offset;
            lyric.x += poseOffsets.x;
            lyric.y += poseOffsets.y;

            lyric.angle = poseData.angle;

            lyric.moves = true;
            lyric.velocity.set(poseData.velocity.x, poseData.velocity.y);
            lyric.acceleration.y = 1200;

            FlxTween.tween(lyric, {alpha: 0}, 0.2, {
                startDelay: (Conductor.stepCrochet / 1000) * 4,
                onComplete: function(tween:FlxTween) {
                    lyric.kill();
                }
            });
        });
    }
}