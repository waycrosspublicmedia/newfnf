function onSongEnd() {
    switch(PlayState.SONG.meta.displayName.toLowerCase()) {
        case 'aethos': if (FlxG.save.data.aethosComplete == false) FlxG.save.data.aethosComplete = true;
    }
}