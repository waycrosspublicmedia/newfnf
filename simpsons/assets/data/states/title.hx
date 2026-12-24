import hxvlc.flixel.FlxVideoSprite;

var bg:FunkinSprite;
var underWhite:FunkinSprite;
var leftPupil:FunkinSprite;
var rightPupil:FunkinSprite;
var homer:FunkinSprite;
var logo:FunkinSprite;
var vid = new FlxVideoSprite(-300, -190);
var dir:String = 'menus/title/';
var canDoShit:Bool = false;
var introPlaying:Bool = true;
var titleArmed:Bool = false;
var titleDelay:Float = 0;
var videoReady:Bool = false;

function postCreate() {
    bg = new FunkinSprite(0, 0).loadGraphic(Paths.image(dir + 'Sky'));
    bg.scale.set(0.5, 0.5);
    bg.screenCenter();
    add(bg);

    underWhite = new FunkinSprite(-70, 0).loadGraphic(Paths.image(dir + 'HomerEyes'));
    underWhite.scale.set(0.5, 0.5);
    underWhite.screenCenter();
    add(underWhite);

    leftPupil = new FunkinSprite(-70, 0).loadGraphic(Paths.image(dir + 'PupilLeft'));
    leftPupil.scale.set(0.5, 0.5);
    leftPupil.screenCenter();
    add(leftPupil);

    rightPupil = new FunkinSprite(-70, 0).loadGraphic(Paths.image(dir + 'PupilRight'));
    rightPupil.scale.set(0.5, 0.5);
    rightPupil.screenCenter();
    add(rightPupil);

    homer = new FunkinSprite(-70, 0).loadGraphic(Paths.image(dir + 'HomerBase'));
    homer.scale.set(0.5, 0.5);
    homer.screenCenter();
    add(homer);

    homer = new FunkinSprite(-70, 0).loadGraphic(Paths.image(dir + 'Title'));
    homer.scale.set(0.5, 0.5);
    homer.screenCenter();
    add(homer);

    vid.load(Paths.file("videos/IntroTitle.mp4"));
    vid.scale.set(0.7, 0.7);
    add(vid);
    vid.updateHitbox();
    vid.play();
    vid.bitmap.onEndReached.add(function(){stopTheVideo();});

    CoolUtil.playMenuSong();
}

function stopTheVideo(){
    if(!introPlaying)return;
    introPlaying=false;
    titleArmed=false;
    titleDelay=0.2;
    remove(vid, true);
    vid.destroy();
    FlxG.camera.fade(FlxColor.BLACK, 2, true);
    canDoShit = true;
}

function postUpdate(elapsed:Float) {
    for (a in [leftPupil, rightPupil]){
        a.x = lerp(a.x, (FlxG.mouse.x / 10) - 930, 0.15);
        a.y = lerp(a.y, (FlxG.mouse.y / 10) - 380, 0.15);
    }
    var tap=web.TouchControls.takeTap(FlxG.state);
    var accepted=controls.ACCEPT || FlxG.mouse.justPressed || tap!=null;
    if(introPlaying){
        if(accepted)stopTheVideo();
        return;
    }
    if(titleDelay>0){titleDelay-=elapsed;return;}
    if(!titleArmed){
        if(!FlxG.keys.pressed.ENTER && !controls.ACCEPT && !FlxG.mouse.pressed)titleArmed=true;
        return;
    }
    if (accepted && canDoShit){
        canDoShit = false;
        FlxG.camera.flash(FlxColor.WHITE, 1.3);
        CoolUtil.playMenuSFX(1);
        new FlxTimer().start(2, function(tmr:FlxTimer){
            FlxG.switchState(new MainMenuState());
        });
    }
}