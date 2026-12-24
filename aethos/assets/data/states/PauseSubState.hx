import funkin.menus.PauseSubState;
function postCreate(){
    deathCounter.text = ("deaths: " + PlayState.deathCounter);
    deathCounter.x = 1100;
}
