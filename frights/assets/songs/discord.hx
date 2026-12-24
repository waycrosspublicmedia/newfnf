import funkin.backend.utils.DiscordUtil;
import StringTools;
var accuracyStuff:String = "N/A";

function create() {
    updateDiscordPresence = function() {
        DiscordUtil.changePresenceAdvanced({
            state: "Misses: " + misses + " | Accuracy: " + accuracyStuff,
            details: (paused) ? SONG.meta.displayName + " - Paused" : SONG.meta.displayName,
            largeImageText: SONG.meta.displayName,
            largeImageKey: StringTools.replace(curSong.toLowerCase(), " ", "_")
        });
    }
    trace(StringTools.replace(curSong.toLowerCase(), " ", "_"));
    updateDiscordPresence();

    new FlxTimer().start(1, updateDiscordPresence, 0);
}

function postUpdate(elapsed) {
    if (accuracy >= 0) accuracyStuff = FlxMath.roundDecimal(accuracy * 100, 2) + "%";
    else accuracyStuff = 'N/A';
}

function destroy() {
    DiscordUtil.changePresenceAdvanced({
        state: null,
        details: null,
        largeImageText: null,
        largeImageKey: "icon"
    });
}