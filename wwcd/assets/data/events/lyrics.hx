var lyricsText:FlxText;
import flixel.text.FlxTextBorderStyle;

function postCreate(){


	lyricsText = new FlxText(0, 0, FlxG.width, " ", 140);
    lyricsText.screenCenter();
    lyricsText.y = 630;
    lyricsText.scale.set(0.85,0.85);
    lyricsText.setFormat(Paths.font("MDP.ttf"), 50, 0xFFF7F1DF, "center");
    lyricsText.borderStyle = FlxTextBorderStyle.OUTLINE;
    lyricsText.borderColor = FlxColor.BLACK; 
    lyricsText.borderSize = 1.7;
    lyricsText.antialiasing = true;
    lyricsText.cameras = [camBorder];
    
    if (FlxG.save.data.lyricSubs == true){
        add(lyricsText);
    }



}

function onEvent(event) {
	switch (event.event.name) {
		case 'lyrics':
			lyricsText.text = event.event.params[0];
	}
}