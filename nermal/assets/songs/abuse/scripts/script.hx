var funnySongs:Array<String> = [];
function onSongEnd(){
    if(PlayState.isStoryMode && PlayState.storyPlaylist[0] == funnySongs[funnySongs.length - 1] && !FlxG.save.data.pussyMode)
        FlxG.save.data.mainWeekBeaten = true;
}

function create()
{
    if(PlayState.isStoryMode)
        funnySongs = [for(e in PlayState.storyWeek.songs) e.name];
}