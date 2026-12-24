import funkin.game.cutscenes.VideoCutscene;

function postCreate(){
    PlayState.seenCutscene = false;
}

function onSongEnd(event:CancellableEvent){
    if (!PlayState.seenCutscene){
        event.cancel();
        PlayState.seenCutscene = true;
        var video:VideoCutscene = new VideoCutscene(Paths.video("el_jason"), endSong);
        openSubState(video);
    }
}

