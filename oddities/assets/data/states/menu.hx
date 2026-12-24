import funkin.options.OptionsMenu;
import funkin.menus.credits.CreditsMain;
import lime.ui.MouseCursor;
import flixel.group.FlxGroup.FlxTypedGroup;
import flixel.text.FlxText.FlxTextAlign;


import flixel.addons.display.FlxBackdrop;
import flixel.addons.display.FlxGridOverlay;
import flixel.math.FlxMath;
import flixel.FlxObject;

var buttonList:Array<String> = [
    'playlist',
    'credits',
    'settings',
    'gallery',
    'freeplay',
    'storymode',
    'search'
];
var buttonsGroup:FlxTypedGroup<FlxText>;

var curSelected:Int = 0;

var logo:FlxSprite;

var locked:FlxSprite;

var red:FlxSprite;

var click:Bool = true;

var camFollow:FlxObject;

function postCreate(){
    CoolUtil.playMenuSong();

    camFollow = new FlxObject(0, 0, 1, 1);
    add(camFollow);
    camFollow.setPosition(500, 500);

    var grid:FlxBackdrop = new FlxBackdrop(FlxGridOverlay.createGrid(40, 40, 80, 80, true, 0xFF677175, 0xFF5A6266));
    grid.velocity.set(20, 20);
    add(grid);

    logo = new FlxSprite(0, 0).loadGraphic(Paths.image("POOP"));
    logo.scale.set(0.3, 0.3);
    logo.x = -450;
    logo.y = -520;
    add(logo);

    FlxG.mouse.visible = true;

    add(buttonsGroup = new FlxTypedGroup(8));

    for (i in 0...buttonList.length) {
        var stuff = new FlxSprite(0, 0).loadGraphic(Paths.image('menus/mainmenu/' + buttonList[i]));
        stuff.scale.set(0.25, 0.25);
        stuff.updateHitbox();
        stuff.screenCenter();
        buttonsGroup.add(stuff);
    }
    buttonsGroup.members[0].y += 100;

    buttonsGroup.members[1].y += 290; //237, credits
    buttonsGroup.members[1].x += 370; //230
    buttonsGroup.members[1].scale.set(0.12, 0.12);
    buttonsGroup.members[1].updateHitbox();

    buttonsGroup.members[2].y += 197; //settings
    buttonsGroup.members[2].x += 370;
    buttonsGroup.members[2].scale.set(0.12, 0.12);
    buttonsGroup.members[2].updateHitbox();

    buttonsGroup.members[3].y += 104; //gallery
    buttonsGroup.members[3].x += 370;
    buttonsGroup.members[3].scale.set(0.12, 0.12);
    buttonsGroup.members[3].updateHitbox();

    buttonsGroup.members[4].y += 11; //freeplay
    buttonsGroup.members[4].x += 370;
    buttonsGroup.members[4].scale.set(0.12, 0.12);
    buttonsGroup.members[4].updateHitbox();

    buttonsGroup.members[5].y += 200; //storymode
    buttonsGroup.members[5].x -= 60;
    buttonsGroup.members[5].scale.set(0.15, 0.15);
    buttonsGroup.members[5].updateHitbox();

    buttonsGroup.members[6].y -= 250;
    buttonsGroup.members[6].x += 70;

    locked = new FlxSprite(0, 0).loadGraphic(Paths.image("menus/mainmenu/oddity-locked"));
    locked.frames = Paths.getFrames('menus/mainmenu/oddity-locked');
    locked.animation.addByPrefix('popup', 'chudder', 24, false);
    locked.visible = false;
    locked.scale.set(0.4, 0.4);
    locked.y += 120;
    locked.x -= 25;
    add(locked);
    locked.animation.finishCallback = (a)->{
		if (a == 'popup') {
			click = true;
		}
	}
    
    red = new FlxSprite(-100, -100).makeSolid(FlxG.width * 2, FlxG.height * 2, FlxColor.RED);
    red.alpha = 0.0001;
    add(red);

    FlxG.camera.follow(camFollow, null, 0.05);
    var port=new FlxText(18,FlxG.height-32,600,'Ported by Diesmos Games - Build 13 - 2026-12-23 16:59',20);
    port.font=Paths.font('Roboto-Regular.ttf');port.scrollFactor.set();add(port);
}

var keyboardActions=[4,1,2,3];
var keySelection=0;
var menuAge=0.0;
function update(elapsed){
    menuAge+=elapsed;if(menuAge<0.2)return;
    if(controls.UP_P)keySelection=(keySelection+3)%4;
    if(controls.DOWN_P)keySelection=(keySelection+1)%4;
    if(controls.ACCEPT || FlxG.keys.justPressed.ENTER){openOddityMenu(keyboardActions[keySelection]);return;}
    var tap=web.TouchControls.takeTap(FlxG.state);
    if(tap!=null){var point=oddityTapPoint(tap);for(i in [1,2,3,4,5])if(buttonsGroup.members[i].overlapsPoint(point)){openOddityMenu(i);break;}point.put();}
    camFollow.setPosition(FlxG.mouse.screenX / 11 + 580, FlxG.mouse.screenY / 11 + 330);
    FlxG.camera.angle = FlxG.mouse.screenX / 1000 - 0.8;
    for (i in [buttonsGroup.members[5], buttonsGroup.members[4], buttonsGroup.members[1], buttonsGroup.members[2], buttonsGroup.members[3]]){
		if (FlxG.mouse.overlaps(i)){
			if (FlxG.mouse.justReleased) switch([buttonsGroup.members[5], buttonsGroup.members[4], buttonsGroup.members[1], buttonsGroup.members[2], buttonsGroup.members[3]].indexOf(i)) {
                case 0: if (click){
                            click = false;
                            locked.animation.play('popup', false);
                            locked.visible = true;
                            FlxG.sound.play(Paths.sound('buzzer'), 1);
                            FlxTween.cancelTweensOf(red);
                            red.alpha = 0.6;
                            FlxTween.tween(red, {alpha: 0}, 0.6);
                        }
                case 1: FlxG.switchState(new FreeplayState());
                case 2: FlxG.switchState(new ModState('credits'));
                case 3: FlxG.switchState(new OptionsMenu());
                case 4: FlxG.switchState(new ModState('galleryState'));
			}
		}
	}
}

function postUpdate(elapsed){
    if (FlxG.sound.music.volume < 0.8)
        FlxG.sound.music.volume += 0.5 * elapsed;
    logo.angle = Math.sin(Conductor.songPosition / 500) * 3;
    if (FlxG.keys.pressed.P) FlxG.switchState(new FreeplayState());
}

function beatHit(){
}
function openOddityMenu(id:Int){switch(id){case 4:FlxG.switchState(new FreeplayState());case 1:FlxG.switchState(new ModState('credits'));case 2:FlxG.switchState(new OptionsMenu());case 3:FlxG.switchState(new ModState('galleryState'));case 5:if(click){click=false;locked.animation.play('popup',true);locked.visible=true;FlxG.sound.play(Paths.sound('buzzer'));}}}
