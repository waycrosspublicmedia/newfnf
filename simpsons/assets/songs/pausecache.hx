function postCreate(){
    FlxG.bitmap.add(Paths.image('menus/Menu'));
    var cacheMusic = FlxG.sound.load(Paths.music('breakfast'), 0);
    cacheMusic.persist = false;

}