function onUpdatePost()
{
    if(Conductor.songPosition >= inst.length)
        game.finishSong();
}