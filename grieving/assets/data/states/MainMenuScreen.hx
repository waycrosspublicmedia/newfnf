import web.InputProfiles;
import funkin.savedata.FunkinSave;
import funkin.options.OptionsMenu;
import flixel.text.FlxTextBorderStyle;
import flixel.text.FlxTextAlign;

import funkin.editors.EditorPicker;
import funkin.backend.MusicBeatState;
import flixel.FlxCamera;
import funkin.menus.credits.CreditsMain;
import funkin.menus.FreeplayState;
import funkin.backend.utils.DiscordUtil;

var camGame:FlxCamera;

var menuGrp:FlxTypedGroup<FlxSprite>;
var menuLocks:FlxTypedGroup<FlxSprite>;

var menuButtons:Array = [
    {name: 'Play',      locked: false},
    {name: 'Freeplay',  locked: false},
    {name: 'Extras',    locked: true},
    {name: 'Options',   locked: false},
    {name: 'Credits',   locked: false},
];
var positionsArray:Array<Array<Int>> = [
    [-50, 35],
    [-50, 260],
    [-10, 480],
    [1050, 130],
    [1050, 380],
];

var bg:FlxSprite = new FlxSprite();
var madera:FlxSprite = new FlxSprite();
var gum:FlxSprite = new FlxSprite();

var grieveSh:CustomShader = new CustomShader("grieveShader");

function create(){
    changePrefix("Main Menu");

    if(!startedMenuMusic){
        startedMenuMusic  = true;
		FlxG.sound.playMusic(Paths.music('freakyMenu'),0,false);
		FlxG.sound.music.fadeIn(4, 0, 0.7);
		FlxG.sound.music.play();
	}

    
    FlxG.mouse.visible = true;


    grieveSh.grade_intensity = .3;
    grieveSh.vignette_intensity = 0.3;
    grieveSh.line_intensity = 0.;
    grieveSh.wobble_intensity = 0.;
    if(FlxG.save.data.GriviengShader)FlxG.camera.addShader(grieveSh);


	bg = new FlxSprite();
    bg.loadGraphic(Paths.image('menus/main/menuBG'));
    bg.screenCenter();
    bg.scale.set(1.2, 1.2);
    bg.scrollFactor.set(0.6, 0.6);
    add(bg);

    gum = new FlxSprite(400, 30);
    gum.loadGraphic(Paths.image('menus/main/GumballMenu'));
    gum.scrollFactor.set(1.2, 1.2);
    add(gum);

    madera = new FlxSprite(1120, 180).loadGraphic(Paths.image('menus/main/Wood'));
    madera.scale.set(0.8, 0.8);
    madera.updateHitbox();
    add(madera);

    FlxTween.angle(madera, -2, 2, 4, {type: FlxTween.PINGPONG, ease: FlxEase.smoothStepInOut});
    FlxTween.tween(madera, {y: madera.y + 20}, 7, {type: FlxTween.PINGPONG, ease: FlxEase.elasticInOut});

    menuGrp = new FlxTypedGroup();
    add(menuGrp);

    menuLocks = new FlxTypedGroup();
    add(menuLocks);

    for(b in 0...menuButtons.length){
        var button:FlxSprite = new FlxSprite();
        button.loadGraphic(Paths.image('menus/main/' + menuButtons[b].name + 'Button'));
        button.setPosition(positionsArray[b][0], positionsArray[b][1]);

        button.scale.set(0.8, 0.8);
        button.updateHitbox();

        if(menuButtons[b].locked){
            button.color = 0xFF666666;
            var lockOffsets:Array = [
                [40, 0],
                [40, 0],
                [40, 0],
                [0, 0],
                [0, 0]
            ];
            var buttonLock:FlxSprite = new FlxSprite();
            buttonLock.loadGraphic(Paths.image('menus/main/lock'));
            buttonLock.scale.set(0.6, 0.6);
            buttonLock.setPosition((button.x) + ((button.width - buttonLock.width) / 2) + lockOffsets[b][0], (button.y) + ((button.height - buttonLock.height) / 2) + lockOffsets[b][1]);
            menuLocks.add(buttonLock);

            FlxTween.angle(buttonLock, -2, 2, 4, {type: FlxTween.PINGPONG, ease: FlxEase.smoothStepInOut});
            FlxTween.tween(buttonLock, {y: buttonLock.y + 20}, 7, {type: FlxTween.PINGPONG, ease: FlxEase.elasticInOut});
        }

        button.antialiasing = true;
        button.ID = b;
        menuGrp.add(button);

        FlxTween.angle(button, -2, 2, 4, {type: FlxTween.PINGPONG, ease: FlxEase.smoothStepInOut});
        FlxTween.tween(button, {y: button.y + 20}, 7, {type: FlxTween.PINGPONG, ease: FlxEase.elasticInOut});
    }

    var storyWeek=getWeeks();
    if(storyWeek!=null && storyWeek.weekName!=null){
        var storyRecord=FunkinSave.getWeekHighscore(storyWeek.weekName,"hard");
        var storyScore=new FlxText(16,FlxG.height-58,FlxG.width-32,"Story Score: "+storyRecord.score+InputProfiles.scoreSuffix(),16);
        storyScore.setFormat(Paths.font("Gumball.ttf"),16,FlxColor.WHITE,FlxTextAlign.LEFT,FlxTextBorderStyle.OUTLINE,FlxColor.BLACK);
        storyScore.scrollFactor.set();add(storyScore);
    }
    var portCredit = new FlxText(16,FlxG.height-32,FlxG.width-32,"Ported by Diesmos Games - Build 15 - 2026-12-23 16:58",18);
    portCredit.setFormat(Paths.font("Gumball.ttf"),18,FlxColor.WHITE,FlxTextAlign.LEFT,FlxTextBorderStyle.OUTLINE,FlxColor.BLACK);
    portCredit.borderSize=1;
    portCredit.scrollFactor.set();
    portCredit.antialiasing=Options.antialiasing;
    add(portCredit);

    DiscordUtil.changePresenceSince("In the Menu", null);
}

var curButt:Int = 0;
var tiempito:Float = 0;
var selectedShit:Bool = false;
var inputDelay:Float=.18;

function update(elapsed:Float){
    var lerpVal:Float = Math.exp(-elapsed * 2);
    FlxG.camera.scroll.x = FlxMath.lerp(FlxG.camera.scroll.x, (FlxG.mouse.screenX - (FlxG.width * .5)) * 0.015, lerpVal / 4);
    FlxG.camera.scroll.y = FlxMath.lerp(FlxG.camera.scroll.y, (FlxG.mouse.screenY - 6 - (FlxG.height * .5)) * 0.015, lerpVal / 4); // the 6 is very crucial
    
    tiempito += elapsed;
    grieveSh.iTime = tiempito;

    if (FlxG.sound.music != null)
		Conductor.songPosition = FlxG.sound.music.time;

    inputDelay-=elapsed;
    if(inputDelay>0)return;
    if(!selectedShit){
        for (butt in menuGrp.members)
            {
                if(butt==null || !butt.exists)continue;
                if(FlxG.mouse.overlaps(butt))
                {
                    curButt = butt.ID;
                    butt.scale.set(FlxMath.lerp(butt.scale.x,0.9,Math.min(1,FlxG.elapsed*15)),FlxMath.lerp(butt.scale.y,0.9,Math.min(1,FlxG.elapsed*15)));

                    if(FlxG.mouse.justPressed){
                        if(!menuButtons[curButt].locked)
                            pressedButt(curButt);
                        else
                            FlxG.camera.shake(0.005, 0.2);
                    }
                }
                else
                {
                    butt.scale.set(FlxMath.lerp(butt.scale.x,0.8,Math.min(1,FlxG.elapsed*15)),FlxMath.lerp(butt.scale.y,0.8,Math.min(1,FlxG.elapsed*15)));
                } 
            }
        
    }

    if (controls.BACK && !selectedShit) {
        FlxG.switchState(new TitleState());
    }

    #if windows
    if (FlxG.keys.justPressed.SEVEN) {
      persistentUpdate = !(persistentDraw = true);
      openSubState(new EditorPicker());
    }
    if (controls.SWITCHMOD) {
      openSubState(new ModSwitchMenu());
      persistentUpdate = !(persistentDraw = true);
    }
    #end
	
	if (FlxG.keys.justPressed.J) {
        FlxG.switchState(new ModState("shh/JukeboxState"));
    }
}

function pressedButt(thing){
    if(selectedShit)return;
    selectedShit = true;
    FlxG.sound.play(Paths.sound('confirmMenu'));

    new FlxTimer().start(0.5, (tmr:FlxTimer) -> {
        switch(menuButtons[thing].name){
            case 'Play':

                var week:Array<Dynamic> = getWeeks();
                var songArray:Array<WeekSong> = [];
                var songs:Array<String> = getSongsFromTheWeeks();

                for(song in songs){
                    trace(song);
                    songArray.push({name: song, hide: false});
                }

                PlayState.loadWeek({
                  name: week.weekName,
                  id: week.weekName,
                  sprite: null,
                  chars: [],
                  songs: songArray,
                  difficulties: ['hard']
                }, "hard");

				PlayState.campaignMisses = PlayState.campaignScore = PlayState.deathCounter = 0;
            
				PlayState.isStoryMode = true;
                
                FlxG.switchState(new PlayState());
            case 'Freeplay':
                FlxG.switchState(new FreeplayState());
            case 'Extras':
                FlxG.switchState(new OptionsMenu());
            case 'Options':
                FlxG.switchState(new OptionsMenu());
            case 'Credits':
                FlxG.switchState(new CreditsMain());
        }     
    });
}