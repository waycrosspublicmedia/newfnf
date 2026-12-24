import funkin.options.OptionsMenu;
import web.LoadingState;
function create(){
 LoadingState.open(FlxG.state);
 LoadingState.report("Loading menus",1,1,0,0);
 new FlxTimer().start(0.25,()->nextState());
}
function nextState() {
    switch(_nextState_loading)
    {
        case ModState:
            FlxG.switchState(new ModState("videoState"));
        case OptionsMenu:
            FlxG.switchState(new _nextState_loading());
            _nextState_loading = MainMenuState; //fix de pacotilla pero hace su trabajo igual
        default:
            FlxG.switchState(new _nextState_loading());
    }
}