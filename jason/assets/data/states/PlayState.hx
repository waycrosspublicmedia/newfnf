import funkin.backend.utils.DiscordUtil;

var detailsText = "";
var iconRPC = "";
var lastText = "";
var timer = 0;

function postCreate() {
    detailsText = PlayState.isStoryMode ? "Story Mode" : "Freeplay";

    iconRPC = dad.getIcon();
    if (iconRPC == "senpai-angry") iconRPC = "senpai-pixel";
    else if (iconRPC == "monster-christmas") iconRPC = "monster";
    else if (iconRPC == "mom-car") iconRPC = "mom";

    refresh(true);
}

function songInfo() {
    var meta = PlayState.SONG.meta;
    var name = meta.displayName != null ? meta.displayName : meta.name;
    var diff = PlayState.difficulty;
    diff = diff.charAt(0).toUpperCase() + diff.substr(1);
    return name + " (" + diff + ") " + getRank();
}

function getRank() {
    if (accuracy < 0) return "N/A";
    var acc = accuracy * 100;
    var letters = [
        [100, "AAA"], [95, "AA:"], [90, "A."], [80, "B"], // same shit as the other kade script thing
        [70, "C"], [60, "D"], [0, "F"]
    ];
    var rank = "F";
    for (l in letters) {
        if (acc >= l[0]) { rank = l[1]; break; }
    }
    return (misses == 0 ? "(FC) " : "") + rank;
}

function refresh(force) {
    var acc = accuracy < 0 ? 0 : Math.round(accuracy * 10000) / 100;
    var details = detailsText + " " + songInfo();
    var state = "Acc: " + acc + "% | Score: " + songScore + " | Misses: " + misses;

    if (!force && (details + state) == lastText) return;
    lastText = details + state;

    DiscordUtil.changeSongPresence(details, state, inst, iconRPC);
}

function update(elapsed) {
    timer += elapsed;
    if (timer < 1) return;
    timer = 0;
    refresh(false);
}

function onGamePause(e) {
    if (e.cancelled) return;
    DiscordUtil.changePresence("PAUSED on " + songInfo(), "Acc: " + Math.round(Math.max(accuracy, 0) * 10000) / 100 + "%", iconRPC);
    lastText = "";
}