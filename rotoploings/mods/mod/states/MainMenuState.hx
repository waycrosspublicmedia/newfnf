import backend.StateManager;
import flixel.util.FlxSpriteUtil;
import flixel.util.FlxTimer;
import lime.app.Application;

var plei:FlxSprite;
var opciones:FlxSprite;
var creditz:FlxSprite;
var team:FlxSprite;
var cheese:FlxSprite;
var title:FlxSprite;

var cantouch:Bool = false;

var fondonegroinicial:FlxSprite;
var circulo:FlxSprite;

var closedState = false;
var veri = 0;
var tambores:FlxSound;

function create(state) {
    Application.current.window.title = "Rotoploings: The Mod! - Road to 200 horas";
    var fondo:FlxSprite = new FlxSprite().makeGraphic(FlxG.width,FlxG.height,FlxColor.WHITE);
    add(fondo);

    fondonegroinicial = new FlxSprite().makeGraphic(FlxG.width,FlxG.height,FlxColor.BLACK);
    add(fondonegroinicial);

    circulo = new FlxSprite(25).makeGraphic(300, 300, FlxColor.TRANSPARENT, true);
    FlxSpriteUtil.drawCircle(circulo, 120, 120, 120, FlxColor.WHITE);
    circulo.scale.x = circulo.scale.x + 4;
    circulo.updateHitbox();
    add(circulo);

    title = new FlxSprite(0, -250).loadGraphic(Paths.image("menu/title"));
    title.scale.set(0.8, 0.8);
    title.updateHitbox();
    title.screenCenter(0x01);
    add(title);

    plei = new FlxSprite(0, 280).loadGraphic(Paths.image("menu/plei"));
    plei.scale.set(0.8, 0.8);
    plei.updateHitbox();
    plei.screenCenter(0x01);
    plei.visible = false;
    add(plei);
    
    opciones = new FlxSprite(0, plei.y + 90).loadGraphic(Paths.image("menu/opsionses"));
    opciones.scale.set(0.8, 0.8);
    opciones.updateHitbox();
    opciones.screenCenter(0x01);
    opciones.visible = false;
    add(opciones);
        
    creditz = new FlxSprite(0, opciones.y + 120).loadGraphic(Paths.image("menu/ciredtos"));
    creditz.scale.set(0.8, 0.8);
    creditz.updateHitbox();
    creditz.screenCenter(0x01);
    creditz.visible = false;
    add(creditz);
            
    team = new FlxSprite(0, FlxG.height - 56).loadGraphic(Paths.image("menu/rototeam"));
    team.scale.set(0.8, 0.8);
    team.updateHitbox();
    team.visible = false;
    add(team);
                   
    cheese = new FlxSprite(FlxG.width - 250, FlxG.height - 56).loadGraphic(Paths.image("menu/powered"));
    cheese.scale.set(0.8, 0.8);
    cheese.updateHitbox();
    cheese.visible = false;
    add(cheese);  

    // Web port: port credit (bottom centre, between the team and engine labels)
    var portCredit = new FlxText(0, FlxG.height - 30, FlxG.width, "Ported by Diesmos Games - Build 36 - 2026-12-23 19:19", 16);
    portCredit.alignment = "center";
    portCredit.color = 0xFF777777;
    add(portCredit);
    
    tambores = FlxG.sound.load(Paths.sound('tambor'));
    
    new FlxTimer().start(2, ()->{ 
        if (FlxG.sound.music == null || !FlxG.sound.music.playing){
            FlxG.sound.playMusic(Paths.music('freakyMenu'), 1);
            veri = 1;
        }}
    );

    if (FlxG.sound.music.playing && veri == 0) {veri = 1; closedState = true;}

    if(veri == 1 && FlxG.sound.music.length != 79513)
        FlxG.sound.playMusic(Paths.music("freakyMenu"));
}

function onCreatePost(){
    FlxG.mouse.visible = true;
}

var mouseoverlapsing:Bool = false;

var de:Int = 0;

function update(elapsed) {
    new FlxTimer().start(5, function(){
        Application.current.window.title = "PRESS D"; 
        new FlxTimer().start(1, function(){
            Application.current.window.title = "Rotoploings: The Mod! - Road to 200 horas";
        });
    });

    circulo.y = title.y;

    if (veri == 0)tambores.play();

    if (closedState){
        cantouch = true;
        title.y = 0;
        circulo.kill(); fondonegroinicial.kill();
        plei.visible = true; opciones.visible = true; 
        creditz.visible = true; team.visible = true;
        cheese.visible = true; cantouch = true;
    }

    if(!cantouch){
        FlxTween.tween(title,  {y: 0}, 1, {onComplete: ()->{ new FlxTimer().start(1, ()->{ 
        circulo.kill(); fondonegroinicial.kill();
        plei.visible = true; opciones.visible = true; 
        creditz.visible = true; team.visible = true;
        cheese.visible = true; cantouch = true;  }); }});
    }

    if (FlxG.keys.justPressed.R) StateManager.switchState('MainMenuState');

    if(cantouch){
    if (FlxG.keys.justPressed.D) StateManager.switchState('Duende');
    
    if (de == 0){
        FlxTween.tween(title, {angle: -5}, 10, {ease: FlxEase.quadInOut, onComplete: ()->{
            FlxTween.tween(title, {angle: 5}, 10, {type: FlxTween.PINGPONG, ease: FlxEase.quadInOut});
        }});
        de = 1;
    }

    if (FlxG.mouse.overlaps(plei)){
        plei.color = 0xFBFF00;
    }else{
        plei.color = 0xFFFFFF;
    }

    if (FlxG.mouse.overlaps(opciones)){
        opciones.color = 0xFBFF00;
    }else{
        opciones.color = 0xFFFFFF;
    }

    if (FlxG.mouse.overlaps(creditz)){
        creditz.color = 0xFBFF00;
    }else{
        creditz.color = 0xFFFFFF;
    }

    if (FlxG.mouse.overlaps(team)){
        team.color = 0xFBFF00;
    }else{
        team.color = 0xFFFFFF;
    }

    if (FlxG.mouse.overlaps(cheese)){
        cheese.color = 0xFBFF00;
    }else{
        cheese.color = 0xFFFFFF;
    }

    if (FlxG.mouse.overlaps(plei)){
        if (!mouseoverlapsing) {
            FlxG.sound.play(Paths.sound('scrollMenu'));
            mouseoverlapsing = true;
        }

        if (FlxG.mouse.justPressed){
            StateManager.switchState('FreeplayState');
        }
    }else if (FlxG.mouse.overlaps(opciones)){
        if (!mouseoverlapsing) {
            FlxG.sound.play(Paths.sound('scrollMenu'));
            mouseoverlapsing = true;
        }

        if (FlxG.mouse.justPressed){
            StateManager.switchState('OptionsState');
        }
    }else if (FlxG.mouse.overlaps(creditz)){
        if (!mouseoverlapsing) {
            FlxG.sound.play(Paths.sound('scrollMenu'));
            mouseoverlapsing = true;
        }

        if (FlxG.mouse.justPressed){
            StateManager.switchState('Credits');
        }
    }else if (FlxG.mouse.overlaps(team)){
        if (!mouseoverlapsing) {
            FlxG.sound.play(Paths.sound('scrollMenu'));
            mouseoverlapsing = true;
        }

        if (FlxG.mouse.justPressed){
            CoolUtil.browserLoad("https://www.youtube.com/@ROTOPLOINGS");
        }
    }else if (FlxG.mouse.overlaps(cheese)){
        if (!mouseoverlapsing) {
            FlxG.sound.play(Paths.sound('scrollMenu'));
            mouseoverlapsing = true;
        }

        if (FlxG.mouse.justPressed){
            CoolUtil.browserLoad("https://github.com/whenkenas/Cheese-Engine/releases");
        }
    }else{mouseoverlapsing = false;}
}
}