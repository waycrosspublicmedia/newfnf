import funkin.menus.credits.CreditsMain;

function create() {
    CoolUtil.playMenuSong();
    FlxG.switchState(new CreditsMain());
}