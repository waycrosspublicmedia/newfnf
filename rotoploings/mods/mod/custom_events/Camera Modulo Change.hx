var numBeats = 0;
var intensity = 1;

function onEvent(e, v1, v2)
{
    if(e == "Camera Modulo Change")
    {
        numBeats = Std.int(v1);
        intensity = Std.int(v2);
    }
}

function onBeatHit()
{
    if(!camZooming)
        return;

    if (curBeat % numBeats == 0)
    {
        game.triggerEvent("Add Camera Zoom", (0.015 * intensity), (0.03 * intensity));
    }
}