import flixel.tweens.FlxTween;
import flixel.tweens.FlxEase;
import flixel.text.FlxTextBorderStyle;

//var jpegify = new CustomShader("jpegify");
//jpegify.u_strength = 2;
//jpegify.u_quality = 150;
//camGame.addShader(jpegify);

var songTxt:FlxText;
var statsTxt:FlxText;

function postCreate() {
    if (scoreTxt != null) {
        scoreTxt.visible = false;
    }

    if (missesTxt != null) {
        missesTxt.visible = false;
    }

    if (accuracyTxt != null) {
        accuracyTxt.visible = false;
    }


    var diffs:Array<String> = ["Easy", "Normal", "Hard"];
    var diffName:String = "Hard";
    if (PlayState.storyDifficulty >= 0 && PlayState.storyDifficulty < diffs.length) {
        
        diffName = diffs[PlayState.storyDifficulty];
    }

    songTxt = new FlxText(10, FlxG.height - 30, 500, curSong + " - " + diffName + " | KE 1.5.4", 16);
    songTxt.scrollFactor.set();
    songTxt.alignment = 'left';
    songTxt.font = Paths.font("vcr.ttf");
    songTxt.setBorderStyle(FlxTextBorderStyle.OUTLINE, 0xFF000000, 1, 1);
    songTxt.cameras = [camHUD];
    add(songTxt);

    statsTxt = new FlxText(0, FlxG.height - 30, FlxG.width - 20, "", 16);
    statsTxt.scrollFactor.set();
    statsTxt.alignment = 'center';
    statsTxt.font = Paths.font("vcr.ttf");
    statsTxt.setBorderStyle(FlxTextBorderStyle.OUTLINE, 0xFF000000, 1, 1);
    statsTxt.cameras = [camHUD];
    add(statsTxt);

    offsetTxt = new FlxText(725,300,0,"",20);
    offsetTxt.scrollFactor.set();
    offsetTxt.setBorderStyle(FlxTextBorderStyle.OUTLINE, 0xFF000000, 1, 1);
    offsetTxt.cameras = [camHUD];
    add(offsetTxt);

    comboGroup.x = 500;

}

function update(elapsed:Float) {
    if (statsTxt != null) {
        var acc:Float = Math.floor(accuracy * 10000) / 100;
        if (acc == -100)
            acc = 0;

        var clearTag:String = "SDCB";
        if (misses == 0) {
            clearTag = (comboBreaks && ratingNum > 0) ? "GFC" : "FC";
        }

        var letterRank:String = "?";
        if (acc >= 100) letterRank = "AAA";
        else if (acc >= 95) letterRank = "AA";
        else if (acc >= 90) letterRank = "A";
        else if (acc >= 80) letterRank = "B";
        else if (acc >= 70) letterRank = "C";
        else if (acc >= 60) letterRank = "D";
        else letterRank = "F";

        statsTxt.text = "Score:" + songScore + " | Combo Breaks:" + misses + " | Accuracy:" + acc + " % | (" + clearTag + ") " + letterRank;
    }
}



function onPostNoteCreation(event) {
    if (event.note.isSustainNote) {
        event.note.alpha = 1;
    }
}

function onStrumCreation(event) //whatever the player notes dont matter just do opp for now
{
    if (event.player == 0)
        event.sprite = "game/notes/noteopp"; 
}

function onNoteCreation(event)
{
    if (event.player == 0)
        event.noteSprite = "game/notes/noteopp";
}



function onPlayerHit(event:NoteHitEvent){
    if (event.note == null) break;
    else if (event.note.sustainLength == 0)
        offsetTxtUpdate(event);
}

function offsetTxtUpdate(event:NoteHitEvent){
    offsetTxt.text = Math.round((Conductor.songPosition - event.note.strumTime) * 100)/100 + " ms";
    switch (event.rating){
        case 'shit' | 'bad':
		    offsetTxt.color = FlxColor.RED;
	    case 'good':
		    offsetTxt.color = FlxColor.GREEN;
		case 'sick':
			offsetTxt.color = FlxColor.CYAN;
    }
    FlxTween.cancelTweensOf(offsetTxt);
    offsetTxt.alpha = 1;
    FlxTween.tween(offsetTxt,{alpha:0},event.tweenDuration,{startDelay: event.startDelay});
}

var targetComboAlpha:Float = 1;

function stepHit(step:Int) {
    if (step == 115) 
        changeAlpha(0,2);
    
    else if (step == 130) 
        changeAlpha(1,6);

    else if (step == 1276)
        changeAlpha(0,2);

    else if (step == 1314)
        changeAlpha(1,6);
    
}

function changeAlpha(alpha:Float,steps:Int){
    FlxTween.num(targetComboAlpha, alpha, (Conductor.stepCrochet * steps) / 1000, {}, function(v:Float) {
            targetComboAlpha = v;
    });
}

function postUpdate(elapsed:Float) {
    comboGroup.cameras = [camHUD];
    comboGroup.forEachAlive(function(member:FlxSprite) {
        member.alpha = targetComboAlpha;
    });
    
}