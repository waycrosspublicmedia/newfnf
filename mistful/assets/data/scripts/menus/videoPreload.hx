//the purpose of this Script is to prevent the first time a video plays in any song (after opening) to be delayed, zoomed in or other issues
// Web port: removed hxvlc.openfl.Video / hxvlc.flixel.FlxVideo imports (only FlxVideoSprite exists on the web)
import hxvlc.flixel.FlxVideoSprite;
function postCreate() {
    prevideo = new FlxVideoSprite();
    prevideo.load(Assets.getPath(Paths.video('darkma')));
    prevideo.play();
    prevideo.alpha = 0.001;
    add(prevideo);
}
function destroy() prevideo.kill();