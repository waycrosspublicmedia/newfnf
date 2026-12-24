import flixel.group.FlxGroup.FlxTypedGroup;
import flixel.text.FlxText.FlxTextAlign;
import flixel.addons.display.FlxBackdrop;
import flixel.addons.display.FlxGridOverlay;
import flixel.FlxObject;
import funkin.savedata.FunkinSave;

var songs:Array<ChartMetaData> = [];
var songList:FreeplaySonglist;

var nyan:FlxSprite;
var riddled:FlxSprite;
var mlg:FlxSprite;
var cola:FlxSprite;
var ignition:FlxSprite;
var curSelected:Int = 0;

var buttonList:Array<String> = [
    'nyan',
    'riddled',
    'mlg',
    'cola',
    'ignition'
];
var buttonsGroup:FlxTypedGroup<FlxText>;

var songNames:Array<String> = [
    'Nyan',
    'Riddled',
    'MLG',
    'Cola',
    'Ignition'
];
var songNameGroup:FlxTypedGroup<FlxText>;

var uploader:Array<String> = [
    'Ezzy',
    'Ant & NerdEmoji',
    'Andrewnursh',
    'Qurk',
    'Ezzy'
];

var uploaderGroup:FlxTypedGroup<FlxText>;
var missesGroup:FlxTypedGroup<FlxText>;
var camFollow:FlxObject;
var saveData:FunkinSave;
var grid:FlxBackdrop;
var color:String;

function postCreate(){
    PlayState.isStoryMode=false;

    CoolUtil.playMenuSong();

    camFollow = new FlxObject(0, 0, 1, 1);
    add(camFollow);
    camFollow.setPosition(640, 360);

    grid = new FlxBackdrop(FlxGridOverlay.createGrid(40, 40, 80, 80, true, 0xFF677175, 0xFF5A6266));
    grid.velocity.set(20, 20);
    add(grid);

    add(buttonsGroup = new FlxTypedGroup(6));
    for (i in 0...buttonList.length) {
        var stuff = new FlxSprite(0, 0).loadGraphic(Paths.image('menus/freeplay/' + buttonList[i]));
        stuff.scale.set(0.55, 0.55);
        stuff.x = 50;
        stuff.updateHitbox();
        buttonsGroup.add(stuff);
    }
    for (i in 0...buttonList.length) buttonsGroup.members[i].y = i * 430;


    add(songNameGroup = new FlxTypedGroup(6));
    for (i in 0...songNames.length) {
        var stuff = new FlxText(32, 620, FlxG.width, songNames[i], 19, true);
        stuff.setFormat(Paths.font('Roboto-Regular.ttf'), 50, FlxColor.WHITE);
        stuff.x = 760;
        songNameGroup.add(stuff);
    }
    for (i in 0...songNames.length) songNameGroup.members[i].y = i * 430;


    add(uploaderGroup = new FlxTypedGroup(6));
    for (i in 0...uploader.length) {
        var stuff = new FlxText(32, 620, FlxG.width, uploader[i], 19, true);
        stuff.setFormat(Paths.font('Roboto-Regular.ttf'), 40, FlxColor.WHITE);
        stuff.x = 762;
        stuff.alpha = 0.8;
        uploaderGroup.add(stuff);
    }
    for (i in 0...uploader.length) uploaderGroup.members[i].y = i * 430 + 60;

    add(missesGroup = new FlxTypedGroup(6));
    for (i in 0...songNames.length) {
        saveData = FunkinSave.getSongHighscore(songNames[i], 'Hard');
        if(saveData==null)saveData={misses:0,score:0,accuracy:0};

        var stuff = new FlxText(32, 680, FlxG.width, "Score"+web.InputProfiles.scoreSuffix()+": " + saveData.score + "\nMisses: " +saveData.misses + "\nAccuracy: " + ((saveData.accuracy == 0) ? "N/A" : FlxMath.roundDecimal(saveData.accuracy * 100, 2) + "%") , 19, true);
        stuff.setFormat(Paths.font('Roboto-Regular.ttf'), 40, FlxColor.WHITE);
        stuff.x = 762;
        stuff.alpha = 0.8;
        missesGroup.add(stuff);
    }
    for (i in 0...songNames.length) missesGroup.members[i].y = i * 430 + 120;
 

    FlxG.camera.follow(camFollow, null, 0.2);

    var hint=new FlxText(0,FlxG.height-30,FlxG.width,'CTRL: GAMEPLAY MODIFIERS',18);
    hint.setFormat(Paths.font('Roboto-Regular.ttf'),18,FlxColor.WHITE,'center');hint.scrollFactor.set();add(hint);
    switchSong(0);
}

function postUpdate(elapsed){
    if (FlxG.sound.music.volume < 0.8)
        FlxG.sound.music.volume += 0.5 * elapsed;
    if(leaving)return;
    if(controls.BACK){leaving=true;FlxG.switchState(new MainMenuState());return;}
    if(FlxG.keys.justPressed.CONTROL){openSubState(new web.GameplayModifiersMenu());return;}
    var tap=web.TouchControls.takeTap(FlxG.state);
    if(tap!=null){var point=oddityTapPoint(tap);for(i in 0...buttonList.length)if(buttonsGroup.members[i].overlapsPoint(point)){if(curSelected!=i)switchSong(i-curSelected);goToSong();break;}point.put();}
    else if(FlxG.mouse.justPressed && !web.TouchControls.recentlyTouched() && !web.TouchControls.pointerOnControl())for(i in 0...buttonList.length)if(FlxG.mouse.overlaps(buttonsGroup.members[i])){if(curSelected!=i)switchSong(i-curSelected);goToSong();break;}
    if (controls.DOWN_P) switchSong(1);
    if (controls.UP_P) switchSong(-1);
    if (controls.ACCEPT || FlxG.keys.justPressed.ENTER) goToSong();
    var colorLerp = CoolUtil.lerpColor(0x00FFFFFF, color, 1, true);
    grid.color = colorLerp;
}

function switchSong(a:Int){
    curSelected += a;
    if (curSelected < 0) curSelected = 4;
    if (curSelected > 4) curSelected = 0;
    FlxG.sound.play(Paths.sound('scroll'), 1);
    camFollow.setPosition(640, curSelected * 430 + 210);
    for (i in 0...buttonList.length){
        buttonsGroup.members[i].alpha = 0.5;
    }
    buttonsGroup.members[curSelected].alpha = 1;
    grid.velocity.set(20, 20);
    switch(curSelected){
        case 0: color = 0xFFFF99FF;
        case 1: color = 0xFF37A83E;
        case 2: color = 0xFF008EFE;
                grid.velocity.set(1000, 0);
        case 3: color = 0xFF097C37;
        case 4: color = 0xFFFFCC00;
    }
}

var leaving=false;
function goToSong(){
 if(leaving)return;leaving=true;
 PlayState.loadSong(buttonList[curSelected],'hard');
 if(FlxG.sound.music!=null)FlxG.sound.music.stop();
 FlxG.switchState(new PlayState());
}
