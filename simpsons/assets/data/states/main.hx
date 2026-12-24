

import funkin.options.OptionsMenu;


var dir:String = 'menus/main/';
var actualItems:Array<String> = ['story', 'freeplay', 'options', 'credits'];
var buttonGroup:FlxTypedGroup<FlxSprite>;
var usingMouse:Bool = false;
var curSelected = 0;
var camMouse:Bool = false;
var canDoShit:Bool = true;
var white:FunkinSprite = new FunkinSprite().makeSolid(FlxG.width, FlxG.height, FlxColor.WHITE);

function postCreate() {
    CoolUtil.playMenuSong();
    
    for (b in ['bg', 'couch', 'FGTV', 'light']){
        var item = new FunkinSprite(0, 0, Paths.image(dir + b));
        item.setGraphicSize(FlxG.width * 1.05, FlxG.height * 1.05);
        item.updateHitbox();
        item.screenCenter();
        switch(b){
            case 'FGTV': item.scrollFactor.set(1.6, 1.6);
        }
        add(item);
    }

    white.alpha = 0;
    add(white);

    var main = new FunkinSprite(0, 0, Paths.image(dir + 'main'));
    main.setGraphicSize(FlxG.width, FlxG.height);
    main.updateHitbox();
    main.screenCenter();
    main.scrollFactor.set();
    main.zoomFactor = 0;
    add(main);

    add(buttonGroup = new FlxTypedGroup(actualItems.length));
    for (a => b in actualItems){
        var button = new FunkinSprite((a % 2 == 0) ? 920 : 970, (a * 80) + 410, Paths.image(dir + 'buttons'));
        button.addAnim('idle', b + 'Idle', 1, true);
        button.addAnim('selected', b + 'Selected', 1, true);
        button.playAnim('idle');
        button.scrollFactor.set();
        button.ID = a;
        updateButton(button, 0.41);
        switch(b){
            case 'story':
                updateButton(button, 0.45);
                button.setPosition((FlxG.width - button.width) - 20, 20);
            case 'options':
                button.x += 40;
                button.y += 10;
            case 'credits':
                button.x += 50;
        }
        button.updateHitbox();
        buttonGroup.add(button);
        button.zoomFactor = 0;
    }
    var credit=new FunkinText(18,FlxG.height-36,800,'Ported by Diesmos Games - Build 13 - 2026-12-23 17:59',22);
    credit.font=Paths.font('simpsons.ttf');credit.scrollFactor.set();add(credit);
    changeSelection(0);
}

var inputAge=0.0;
function postUpdate(elapsed:Float) {
    inputAge+=elapsed;if(inputAge<0.2)return;
    var tap=web.TouchControls.takeTap(FlxG.state);
    if(tap!=null && canDoShit){for(button in buttonGroup.members){if(tap.x>=button.x && tap.x<=button.x+button.width && tap.y>=button.y && tap.y<=button.y+button.height){curSelected=button.ID;loadMenu();return;}}}
    if (FlxG.sound.music.volume < 0.8 && canDoShit)
        FlxG.sound.music.volume += 0.5 * elapsed;
    mouseMovement(elapsed);

    if (canDoShit){
        if (controls.ACCEPT) loadMenu();

        if (controls.UP_P || controls.DOWN_P) {
            usingMouse = false;
            camMouse = false;
            changeSelection(controls.UP_P ? -1 : 1);
        }
    
        if (FlxG.mouse.deltaScreenX != 0 || FlxG.mouse.deltaScreenY != 0){
            camMouse = true;
            for (a in buttonGroup.members)
                if (FlxG.mouse.overlaps(a))
                    usingMouse = true;
        }
    
        if (usingMouse){
            buttonGroup.forEach(function(spr:FlxSprite){
                if(FlxG.mouse.overlaps(spr) && curSelected != spr.ID){
                    FlxG.sound.play(Paths.sound('scrollMenu'));
                    curSelected = spr.ID;
                }
                if(!FlxG.mouse.overlaps(spr) && curSelected == spr.ID){
                    usingMouse = false;
                }
                if(spr.ID == curSelected){
                    if(FlxG.mouse.justPressed){
                        loadMenu();
                    }
                }
            });
        
            buttonGroup.forEach(function(spr:FlxSprite){
                if (curSelected != 0){
                    if(curSelected == spr.ID){
                        spr.animation.play('selected');
                        spr.frameOffset.set(6, 10);
                    } else{
                        spr.animation.play('idle');
                        spr.frameOffset.set(0, 0);
                    }
                } else {
                    if(curSelected == spr.ID){
                        spr.animation.play('selected');
                        spr.frameOffset.set(25, 25);
                    } else{
                        spr.animation.play('idle');
                        spr.frameOffset.set(0, 0);
                    }
                }
            });
        }
    }
}

function changeSelection(change:Int = 0){
    if (change != 0) FlxG.sound.play(Paths.sound('scrollMenu'));
    buttonGroup.members[curSelected].animation.play('idle');
    buttonGroup.members[curSelected].frameOffset.set(0, 0);
    curSelected = FlxMath.wrap(curSelected + change, 0, 3);
    buttonGroup.members[curSelected].animation.play('selected');
    if (curSelected != 0) buttonGroup.members[curSelected].frameOffset.set(6, 10);
    else buttonGroup.members[curSelected].frameOffset.set(25, 25);
}

function loadMenu(){
    if(!canDoShit)return;
    canDoShit = false;
    white.alpha = 1;
    FlxTween.tween(white, {alpha: 0}, 0.7);
    FlxTween.tween(FlxG.camera, {zoom: 1.1}, 0.8, {ease: FlxEase.circOut});
    FlxG.sound.music.volume = 0.35;
    FlxG.sound.play(Paths.sound('confirmMenu'));
    new FlxTimer().start(1.5, function(){
        switch(actualItems[curSelected]){
            case 'story': FlxG.switchState(new StoryMenuState());
            case 'freeplay': FlxG.switchState(new FreeplayState());
            case 'options': FlxG.switchState(new OptionsMenu());
            case 'credits': FlxG.switchState(new ModState('simpsonsCredits'));
        }
    });
}

var mouseX:Float;
var mouseY:Float;
function mouseMovement(elapsed:Float) {
    if (camMouse){
        mouseX = (FlxG.mouse.screenX - (FlxG.width/2)) / 30;
        mouseY = (FlxG.mouse.screenY - (FlxG.height/2)) / 30;
    } else {
        mouseX = 0;
        mouseY = (curSelected * 8) - 15;
    }

    FlxG.camera.scroll.x = FlxMath.lerp(FlxG.camera.scroll.x, mouseX,1-Math.exp(-elapsed * 3));
    FlxG.camera.scroll.y = FlxMath.lerp(FlxG.camera.scroll.y, mouseY,1-Math.exp(-elapsed * 3));
}

function updateButton(button:FlxSprite, newScale:Float){
    button.scale.set(newScale, newScale);
    button.updateHitbox();
}