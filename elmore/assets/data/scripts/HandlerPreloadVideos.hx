import hxvlc.flixel.FlxVideoSprite;
import hxvlc.util.Handle;

var stupidMapSongVideosPreload = [
    "Guilt" => [false, "GUILTINTRONOAUDIO", "Ending","Static-Death"],
];

var videoCache:Map<String, FlxVideoSprite> = [];

function new() Handle.initAsync([]);

function preStateSwitch()
{
    if (PlayState.SONG != null)
    {
        var curSong:String = PlayState.SONG.meta.name.toLowerCase();

        if (stupidMapSongVideosPreload.exists(curSong))
        {
            var videos = stupidMapSongVideosPreload.get(curSong);

            if (videos != null && !videos[0])
            {
                stupidMapSongVideosPreload[curSong][0] = true;

                for (i => preload in videos)
                {
                    if (i == 0) continue;
                    preLoadVideo(preload);
                }
            }
        }
    }
}

function preLoadVideo(path:String)
{
    if (videoCache.exists(path)) return;

    var video = new FlxVideoSprite();
    video.load(Paths.video(path));

    video.play();
    new FlxTimer().start(0.001, function(_){video.pause();});
    

    videoCache.set(path, video);
}

public static function getVideo(path:String):FlxVideoSprite
{
    var video = videoCache.get(path);

    if (video == null)
    {
        video = new FlxVideoSprite();
        video.load(Paths.video(path));
        video.pause();

        videoCache.set(path, video);
        return video;
    }

    if (video.bitmap == null)
    {
        video = new FlxVideoSprite();
        video.load(Paths.video(path));
        video.pause();

        videoCache.set(path, video);
    }

    return video;
}