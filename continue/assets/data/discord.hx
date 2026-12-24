import funkin.backend.utils.DiscordUtil;

function onGameOver() {
	DiscordUtil.changePresence('DEAD', PlayState.SONG.meta.displayName);
}

function onDiscordPresenceUpdate(e) {
	var data = e.presence;

	if(data.button1Label == null)
		data.button1Label = "CHECK OUT CONTINUE V2";
	if(data.button1Url == null)
		data.button1Url = "https://youtu.be/8japVashOxU?si=PzHL6py7Mmj_2UOY";
}

// function onPlayStateUpdate() {
// 	DiscordUtil.changeSongPresence(
// 		PlayState.instance.detailsText,
// 		(PlayState.instance.paused ? "PAUSED - " : "") + PlayState.SONG.meta.displayName,
// 		PlayState.instance.inst,
// 		PlayState.instance.getIconRPC()
// 	);
// }

// function onMenuLoaded(name:String) {
// 	// Name is either "Main Menu", "Freeplay", "Title Screen", "Options Menu", "Credits Menu", "Beta Warning", "Update Available Screen", "Update Screen"
// 	DiscordUtil.changePresenceSince("MENU", null);
// }

function onEditorTreeLoaded(name:String) {
	switch(name) {
		case "Character Editor":
			DiscordUtil.changePresenceSince("Choosing a Character", null);
		case "Chart Editor":
			DiscordUtil.changePresenceSince("Choosing a Chart", null);
		case "Stage Editor":
			DiscordUtil.changePresenceSince("Choosing a Stage", null);
	}
}

function onEditorLoaded(name:String, editingThing:String) {
	switch(name) {
		case "Character Editor":
			DiscordUtil.changePresenceSince("Editing a Character", editingThing);
		case "Chart Editor":
			DiscordUtil.changePresenceSince("Editing a Chart", editingThing);
		case "Stage Editor":
			DiscordUtil.changePresenceSince("Editing a Stage", editingThing);
	}
}