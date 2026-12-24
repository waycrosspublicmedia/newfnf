import lime.app.Application;
import lime.graphics.Image;
import hxvlc.flixel.FlxVideoSprite;

var dadGroup = strumLines.members[0].characters;
var bfGroup = strumLines.members[1].characters;
var arrowBar:FlxSprite;

function setWindowIcon(path:String) {
    // Browser branding is set by the page; no synchronous native image load.
}

function createArrowBar() {
    var idx = members.indexOf(strumLines);
    if (idx < 0) idx = 0;

    arrowBar = new FlxSprite();
    arrowBar.loadGraphic(Paths.image("game/notes/arrow_bar"));
    arrowBar.antialiasing = true;
    arrowBar.cameras = [camHUD];
    arrowBar.scrollFactor.set();

    trace("arrow_bar loaded: " + (arrowBar.graphic != null) + " size: " + arrowBar.frameWidth + "x" + arrowBar.frameHeight); // for testing yadayada

    insert(idx, arrowBar);
    positionArrowBar();
}

function positionArrowBar() {
    if (arrowBar == null) return;

    var sl = strumLines.members[1];
    var first = sl.members[0];
    var last = sl.members[sl.members.length - 1];

    var padding = first.width * 0.3;
    var barWidth = (last.x + last.width) - first.x + padding * 2;
    var barHeight = first.height * 0.6;

    arrowBar.setGraphicSize(Std.int(barWidth), Std.int(barHeight));
    arrowBar.updateHitbox();
    arrowBar.x = first.x - padding;
    arrowBar.y = first.y + (first.height - barHeight) / 2;
    arrowBar.visible = first.visible;
    arrowBar.alpha = first.alpha;
}

function postCreate() {

    //canPause = false; // ENABLE ON RELEASE!

    setWindowIcon("icon");

    startSong();
    healthBar.visible = false;
    healthBarBG.visible = false;
    iconP1.visible = false;
    iconP2.visible = false;
    if (scoreTxt != null) scoreTxt.visible = false;
	if (accuracyTxt != null) accuracyTxt.visible = false;
    if (missesTxt != null) missesTxt.visible = false;
    if (boyfriend != null) boyfriend.visible = false;
	if (comboGroup != null) comboGroup.visible = false;
    if (gf != null) gf.visible = false;

    defaultDisplayCombo = false;

    for (i in dadGroup)i.visible = false;
    for (i in bfGroup) i.visible = false;
    dadGroup[0].visible = true;

    createArrowBar();
}

function onCountdown(event) {
    event.cancel();
}

function onNoteCreation(note)
{
    note.noteSprite = "game/notes/scaryNOTES";
}

function onStrumCreation(note)
{
    note.sprite = "game/notes/scaryNOTES";
}

function onPlayerMiss(_){
    _.animCancelled = true;
}

function stepHit(_){
    switch(_){

        case 704:
            dadGroup[0].visible = false;
            dadGroup[1].visible = true;
            bfGroup[0].visible = true;

            bfGroup[0].scale.set(1.5, 1.5);

        case 976:
            dadGroup[0].visible = true;
            dadGroup[1].visible = false;
            bfGroup[0].visible = false;
        case 1232:
            dadGroup[0].visible = false;
        case 1248:
            dadGroup[0].visible = true;
    }
}

function update(elapsed:Float) {
    //canPause = false; // ENABLE ON RELEASE!
    positionArrowBar();
}

function onSongEnd(){
    if (FlxG.save.data.unlockJason == null || !FlxG.save.data.unlockJason){
        FlxG.save.data.unlockJason = true;
        FlxG.save.flush();
    }
}