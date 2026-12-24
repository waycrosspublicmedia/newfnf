import funkin.backend.MusicBeatState;
import flixel.addons.display.FlxBackdrop;

selectedSomethin = true;

function postCreate() {
    FlxG.sound.playMusic(Paths.music('title'), 0.7, false);

    bg = new FlxBackdrop();
    bg.frames = Paths.getFrames('menus/titlescreen/greenhill');
    bg.animation.addByPrefix('idle', 'idle', 8, true);
    bg.animation.play('idle');
    bg.scale.set(3.25, 3.25);
    bg.updateHitbox();
    bg.y -= 50;
    bg.velocity.x = -300;
    add(bg);

    title = new FlxSprite();
    title.frames = Paths.getFrames('menus/titlescreen/title');
    title.animation.addByPrefix('enter', 'enter', 24, false);
    title.animation.addByPrefix('idle', 'idle', 24, true);
    title.scale.set(3.25, 3.25);
    title.updateHitbox();
    title.screenCenter(FlxAxes.X);
    add(title);

    tm = new FlxSprite(892, 385).loadGraphic(Paths.image('menus/titlescreen/tm'));
	tm.scale.set(3.25, 3.25);
	tm.antialiasing = false;
	add(tm);

    for(e in [bg,title,tm]){e.alpha=0;FlxTween.tween(e,{alpha:1},0.5);}
    title.animation.play('enter');
    new FlxTimer().start(0.5,()->{selectedSomethin=false;});
    new FlxTimer().start(1.5,()->{if(!selectedSomethin)title.animation.play('idle');});
    new FlxTimer().start(9,()->{if(!selectedSomethin)leaveTitle();});
}
function leaveTitle(){
 if(selectedSomethin)return;
 selectedSomethin=true;bg.velocity.x=0;bg.animation.pause();title.animation.pause();
 FlxTween.num(0.7,0,0.5,{},(i:Float)->{if(FlxG.sound.music!=null)FlxG.sound.music.volume=i;});
 for(e in [bg,title,tm])FlxTween.tween(e,{alpha:0},0.5);
 new FlxTimer().start(0.7,()->{FlxG.switchState(new MainMenuState());});
}
function update(){if(!selectedSomethin && (controls.ACCEPT || FlxG.mouse.justPressed))leaveTitle();}
