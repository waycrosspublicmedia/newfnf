import flixel.math.FlxRect;
import flixel.text.FlxText;
import funkin.utils.CameraUtil;
import openfl.filters.ShaderFilter;

var healthS:FlxSprite;
var track:FlxSprite;

var laneCamera:FlxCamera;
var judgeLine:FlxCamera;
var shader_3D = newShader('3D');
var filter_3D:ShaderFilter;

var perspectiveCamOffset:Float = -1160;


var popup1:FlxSprite;

var one:FlxSprite;
var more:FlxSprite;
var set:FlxSprite;

var scoreFrame:FlxSprite;
var scoreText:FlxText;
var missText:FlxText;

function onCreatePost(){
    ghostsAllowed = false;
    ClientPrefs.noteSkin == 'Vanilla';
    filter_3D = new ShaderFilter(shader_3D);

    for(i in [boyfriendGroup, dadGroup, playHUD]) remove(i);

    shader_3D.data.xrot.value = [1.45,1.45];
    //shader_3D.data.zpos.value = [0.25];

    modManager.setValue('opponentSwap', 0.5);
    modManager.setValue('alpha',1,1);
    modManager.setValue('transformX', 30);
    modManager.setValue('transformY', 262.5);
    modManager.setValue('noteScaleY', 2.5, 0);
    modManager.setValue('noteScaleX', 0.53, 0);
    if(!ClientPrefs.downScroll) modManager.setValue("reverse", 1);

    script_STRUMOffsets[0].x = -195;
    script_STRUMOffsets[1].x = -62;
    script_STRUMOffsets[2].x = 80;
    script_STRUMOffsets[3].x = 200;
    script_STRUMOffsets[4].x = -300;
    script_STRUMOffsets[5].x = -970;
    script_STRUMOffsets[6].x = 22.5;
    for(m in 0...5){
        script_STRUMOffsets[m].x -= (m == 0 || m == 1 ? 45 : (m == 3 ? 20 : 25));
        script_STRUMOffsets[m].y = 265;
    }
    script_STRUMOffsets[4].y = 400;
    script_STRUMOffsets[5].y = 60;
    script_STRUMOffsets[6].y = 60;

    laneCamera = create3DCam(0,perspectiveCamOffset,FlxG.width,FlxG.height*4);
    laneCamera.zoom = 0.325;
    CameraUtil.insertFlxCamera(1,laneCamera,false);
    camHUD.zoom = 0.325;

    track = new FlxSprite();
    track.frames = Paths.getSparrowAtlas('uiElements/trackanim');
    track.animation.addByPrefix('track', 'VOLTEXTRACK instance 1', 40,false);
    track.animation.play('track');
    track.setGraphicSize(441,5760);
    track.updateHitbox();
    track.screenCenter(FlxAxes.X);
    track.y = -1500;
    track.x += 5;
    add(track);

    popup1 = makeAnimatedSprite(0,0,'uiElements/maxima/LISTEN_GO');
    popup1.animation.addByPrefix('go appear', 'Go appear', 24, false);
    popup1.animation.addByPrefix('listen appear', 'Listen appear', 24, false);
    popup1.animation.addByPrefix('listen static', 'Listen static', 24, true);
    popup1.animation.play('listen static', true);
    popup1.scale.set(2,2);
    popup1.updateHitbox();
    popup1.screenCenter(FlxAxes.X);
    popup1.y -= 175;
    popup1.antialiasing = true;
    popup1.visible = false;
    add(popup1);

    one = makeAnimatedSprite(0,0,'uiElements/maxima/ONE');
    one.animation.addByPrefix('one', 'One static instance 1', 24, true);
    one.animation.play('one');
    one.scale.set(2,2);
    one.updateHitbox();
    one.x = -one.width * 3;
    one.y = -500;
    stage.add(one);

    more = makeAnimatedSprite(0,0,'uiElements/maxima/MORE');
    more.animation.addByPrefix('more', 'More static instance 1', 24, true);
    more.animation.play('more');
    more.scale.set(2,2);
    more.updateHitbox();
    more.x = FlxG.width * 3;
    more.y = -200;
    stage.add(more);

    set = makeAnimatedSprite(0,0,'uiElements/maxima/SET');
    set.animation.addByPrefix('set', 'Set static instance 1', 24, true);
    set.animation.play('set');
    set.scale.set(2,2);
    set.updateHitbox();
    set.x = -set.width * 3;
    set.y = 0;
    stage.add(set);

    var nemsys = makeSprite(0,0,"uiElements/nemsys/NEMSYS");
    nemsys.scrollFactor.set();
    nemsys.scale.set(1.5, 1.5);
    nemsys.updateHitbox();
    nemsys.screenCenter(FlxAxes.X);
    nemsys.y = (FlxG.height - (nemsys.height / 8)) + (nemsys.height / 3);
    stage.add(nemsys);

    var judgeline = makeAnimatedSprite(0,0,'uiElements/nemsys/JUDGELINE');
    judgeline.animation.addByPrefix('judge', 'JUDGELINE instance 1', 24, true);
    judgeline.animation.play('judge');
    judgeline.screenCenter();
    judgeline.y += 132.5;
    add(judgeline);

    var judgelineHOLDER = makeAnimatedSprite(0,0,'uiElements/nemsys/NEMSYS_JUDGELINE_HOLDER');
    judgelineHOLDER.animation.addByPrefix('judge', 'JUDGELINE HOLDER instance 1', 24, true);
    judgelineHOLDER.animation.play('judge');
    judgelineHOLDER.screenCenter();
    judgelineHOLDER.y += 132.5;
    add(judgelineHOLDER);

    healthS = makeSprite(0,0,'uiElements/HEALTH');
    healthS.setGraphicSize(17, 285);
    healthS.updateHitbox();
    add(healthS);
    healthS.cameras = [camOther];


    var healthbar = makeSprite(0,0,'uiElements/HEALTHBAR');
    healthbar.screenCenter(FlxAxes.Y);
    healthbar.y -= (healthbar.width / 2);
    healthbar.x = FlxG.width - (healthbar.width * 2);
    add(healthbar);
    healthbar.cameras = [camOther];


    healthS.setPosition(healthbar.x + 5, healthbar.y + 6);
    healthS.clipRect = new FlxRect(5, 168.5 - (285 * 10), 15, 500);

    var overlay = makeSprite(0,0,'uiElements/multiply');
    overlay.setGraphicSize(FlxG.width,FlxG.height);
    overlay.updateHitbox();
    add(overlay);
    overlay.cameras = [camOther];
    overlay.blend = BlendMode.MULTIPLY;

    scoreFrame = new FlxSprite().loadGraphic(Paths.image('uiElements/SCOREMISSES'));
    add(scoreFrame);
    scoreFrame.x = FlxG.width - scoreFrame.width;
    scoreFrame.cameras = [camOther];

    scoreText = new FlxText(-10,48,FlxG.width,'test',35);
    scoreText.font = Paths.font('ALIEN_ENERGY.TTF');
    add(scoreText);
    scoreText.cameras = [camOther];
    scoreText.alignment = 'right';

    missText = new FlxText(-60,109,FlxG.width,'test',18);
    missText.font = Paths.font('ALIEN_ENERGY.TTF');
    add(missText);
    missText.cameras = [camOther];
    missText.alignment = 'right';

    scoreTxt.visible = false;
    
    botplayTxt.font = Paths.font('ALIEN_ENERGY.TTF');
    botplayTxt.y = 30;

    var int = 0;
    for (i in [nemsys, popup1, one, more, set]) {
        i.cameras = [camHUD];
        i.zIndex = int;
        int ++;
    }
    for (i in [track]) i.cameras = [laneCamera];
    for (i in [judgelineHOLDER,judgeline]) i.cameras = [camOther];

    remove(playFields);
    stage.add(playFields);
    playFields.zIndex = 999;
    refreshZ(stage);
    grpNoteSplashes.cameras = [camOther];

    healthLoss = 0.35;
}

function onUpdate(elapsed){
    
    camZooming = false;
    var percent = (health / 2) * 500;

    healthS.clipRect.y = (168.5 + 285) - percent;
    healthS.clipRect = healthS.clipRect;

   missText.text = '' + songMisses; // web: text must be a string
   scoreText.text = '' + songScore;

}

function onSpawnNotePost(note){
    note.cameras = [laneCamera];
    note.scrollFactor.set(1,1);
    note.antialiasing = false;
    note.alpha = 0;
    note.multAlpha = 0;
    FlxTween.tween(note, {alpha: 1, multAlpha: 1},0.4, {startDelay: 1});
}

function spawnNoteSplash(splash, note, lazerSplash){
    if(lazerSplash = false)
    {
        splash.scale.set(0.9,0.9);
    }
    else
    {
        splash.scale.set(0.6,0.6);
    }
    splash.cameras = [camOther];
    // splash.visible = false;
}

function onBeatHit() {
    if (curBeat % 4 == 0) track.animation.play('track',true);
}

function create3DCam(x:Float,y:Float,width:Float,height:Float) 
{
    var cam = new FlxCamera(x, y, width, height, 1);
    cam.bgColor = 0x000000000;
    cam.filters = [filter_3D];

    return cam;
}

function onDestroy(){
    ClientPrefs.loadPrefs();
}

function onEvent(eventName, value1, value2){
    if(eventName == 'maxima'){
        switch(value1){
            case 'listen':
                popup1.visible = true;
                popup1.animation.play('listen appear', true);
                popup1.x = -485 + 7;
                popup1.y = -175;
                popup1.animation.finishCallback = function(){
                    popup1.animation.play('listen static', true);
                    popup1.x = 175;
                }
            case 'go':
                for(p in [one, more, set]) { p.visible = false; }
                popup1.visible = true;
                popup1.animation.play('go appear', true);
                popup1.x = -130;
                popup1.y = -225;
                popup1.animation.finishCallback = function(){
                    popup1.visible = false;
                }   
            case 'one':
                one.visible = true;
                FlxTween.tween(one, {x: 275}, 0.125 * 1.5);
            case 'more':
                more.visible = true;
                FlxTween.tween(more, {x: 170}, 0.125 * 1.5);
            case 'set':
                set.visible = true;
                FlxTween.tween(set, {x: 278}, 0.125 * 1.5);
        }
    }
}

function makeAnimatedSprite(x, y, image){
    var spr = new FlxSprite(x, y);
    spr.antialiasing = ClientPrefs.globalAntialiasing;

    if(image != null && image.length > 0)
        spr.frames = Paths.getSparrowAtlas(image);

    return spr;
}

function makeSprite(x,y,image){
    var spr = new FlxSprite(x, y);
    spr.antialiasing = ClientPrefs.globalAntialiasing;

    return image == null ? spr : spr.loadGraphic(Paths.image(image));
}