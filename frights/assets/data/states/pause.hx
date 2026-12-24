var camPAUSE:FlxCamera = new FlxCamera();

var activity:Bool = true;
var isHovering:Bool;
var volInt = FlxG.sound.muted ? 0 : Math.round(FlxG.sound.volume * 10);
var curSelect:Int = 0;

var categories:Array<Dynamic> = [
    {name: 'Maximum Framerate', shyt: 'framerate', type: 'num', min: 30, max: 240},
    {name: 'Volume', shyt: 'antialiasing', type: 'scroll'},
    {name: 'Flashing Lights', shyt: 'flashingMenu', type: 'check'},
    {name: 'Hide Inventory', shyt: 'inventory', type: 'check'},
];

function create(e) {
    e.cancel();

    FlxG.cameras.insert(camera = camPAUSE, FlxG.cameras.list.indexOf(FlxG.state.soundTrayCam), false);
    add(black = new FunkinSprite().makeSolid(FlxG.width, FlxG.height, FlxColor.BLACK)).alpha = 0;

    add(header = new FunkinSprite(0, 40).loadGraphic(Paths.image('menus/pause/header'))).screenCenter(FlxAxes.X);
    header.scale.set(0.665, 0.665);

    add(selectbar = new FunkinSprite(0, 170).loadGraphic(Paths.image('menus/pause/selectbar'))).screenCenter(FlxAxes.X);
    selectbar.scale.set(0.565, 0.565);

    add(buttonGrp = new FlxTypedGroup());
    add(cButtonGrp = new FlxTypedGroup());
    for (a in 0...4)
        add(txt = new FunkinText(153, 208 + (a * 80), 0, categories[a].name, 25, false)).setFormat(Paths.font('newRobloxBold.ttf'), 25);

    for (a in 0...3) {
        buttonGrp.add(button = new FunkinSprite(138 + (a * 335), 575)).frames = Paths.getSparrowAtlas('menus/pause/buttons/' + ['Leave', 'Reset', 'Resume'][a]);
        for (anim in ['default', 'selected']) button.addAnim(anim, anim);
        button.playAnim('default');
        button.scale.set(0.665, 0.665);
        button.updateHitbox();
        button.ID = a;
    }

    add(checkGroup = new FlxTypedGroup());
    for (i in 0...categories.length) {
        if (categories[i].type == 'check') {
            var img = categories[i].shyt == 'inventory' ? !boxGroup.visible : Reflect.field(Options, categories[i].shyt);
            checkGroup.add(checkbox = new FunkinSprite(830, 200 + i * 80)).loadGraphic(Paths.image('menus/pause/' + (img ? 'On' : 'Off'))).scale.set(0.665, 0.665);
        }
        else if (categories[i].type == 'num') {
            add(arrowLeft = new FunkinSprite(850, 207)).loadGraphic(Paths.image('menus/pause/arrowLeft')).scale.set(0.635, 0.635);
            add(arrowRight = new FunkinSprite(930, 207)).loadGraphic(Paths.image('menus/pause/arrowRight')).scale.set(0.635, 0.635);
            
            add(num = new FunkinText(877, 207, 50, Std.string(Reflect.field(Options, categories[i].shyt)), 26)).setFormat(Paths.font('newRobloxBold.ttf'), 26, FlxColor.WHITE, 'center');
        }
        else if (categories[i].type == 'scroll') {
            add(vol = new FunkinSprite(710, 207 + i * 80, Paths.image('soundTray/bar')));
            for (a in 0...10) vol.addAnim(a, a);
            vol.addAnim('max', 'max');
            vol.playAnim(FlxG.sound.muted ? '0' : (volInt == 10 ? 'max' : Std.string(volInt)));
        }
    }

    for (c in 0...2) {
        add(cTxt = new FunkinText(0, 232, 0, 'Are you sure you want to ' + ['leave the experience?', 'reset your character?'][c], 31, false)).setFormat(Paths.font('newRobloxBold.ttf'), 31, FlxColor.WHITE, 'center').screenCenter(FlxAxes.X);
        cTxt.visible = false;
        cTxt.ID = c;

        for (b in 0...2) {
            cButtonGrp.add(cButton = new FunkinSprite(378 + (b * 265), 327)).frames = Paths.getSparrowAtlas('menus/pause/buttonsConfirm/' + ['Leave', 'Reset'][c] + ['Confirm', 'Deny'][b]);
            for (anim in ['default', 'selected']) cButton.addAnim(anim, anim);
            cButton.playAnim('default');
            cButton.scale.set(0.68, 0.68);
            cButton.updateHitbox();
            cButton.visible = false;
            cButton.ID = c * 2 + b;
        }
    }
    cButtonGrp.visible = false;
}

function update() {
    var curHover = false;
    black.alpha = lerp(black.alpha, 0.5, 0.15);

    if (controls.ACCEPT || controls.BACK) close();

    if (activity) {
        if (FlxG.keys.justPressed.R) selectedButton(1);
        if (FlxG.keys.justPressed.L) selectedButton(0);

        if (controls.UP_P || controls.DOWN_P) {
            curSelect = (curSelect + (controls.DOWN_P ? 1 : -1) + 4) % 4;
            selectbar.y = 170 + curSelect * 80;
        }

        var mp = FlxG.mouse.getScreenPosition(camPAUSE);
        if (mp.x > 115 && mp.y > 208 && mp.x < FlxG.width - 140 && mp.y < 528) {
            curSelect = Std.int((mp.y - 208) / 80);
            selectbar.y = 170 + curSelect * 80;
        }

        var cat = categories[curSelect];
        if (cat.type == 'check') {
            for (checkbox in checkGroup) if (checkbox.y == 200 + curSelect * 80) {
                if ((controls.LEFT_P || controls.RIGHT_P) || (FlxG.mouse.justPressed && checkbox.overlapsPoint(mp))) {
                    var newCheck = !(cat.shyt == 'inventory' ? hideInv : Reflect.field(Options, cat.shyt));

                    if (cat.shyt == 'inventory') {
                        hideInv = newCheck; 
                        boxGroup.visible = uiGroup.visible = !newCheck; 
                    }
                    else Reflect.setField(Options, cat.shyt, newCheck);
                    checkbox.loadGraphic(Paths.image('menus/pause/' + (newCheck ? 'On' : 'Off')));
                }
            }
        }

        if (cat.type == 'num' && (controls.LEFT_P || controls.RIGHT_P || (FlxG.mouse.justPressed && (arrowLeft.overlapsPoint(mp) || arrowRight.overlapsPoint(mp))))) {
            var change = (controls.RIGHT_P || (FlxG.mouse.justPressed && arrowRight.overlapsPoint(mp))) ? 10 : -10;
            var newNum = FlxMath.bound(Reflect.field(Options, cat.shyt) + change, cat.min, cat.max);

            Reflect.setField(Options, cat.shyt, newNum);
            num.text = Std.string(newNum);
            changeFPS(newNum);
        }

        if (cat.type == 'scroll' && (controls.LEFT_P || controls.RIGHT_P || (FlxG.mouse.justPressed && vol.overlapsPoint(mp)))) {
            var newVol = (controls.LEFT_P) || (controls.RIGHT_P) ? FlxMath.bound(Math.round(FlxG.sound.volume * 10) + (controls.RIGHT_P ? 1 : -1), 0, 10) : FlxMath.bound(Math.round((mp.x - vol.x) / (vol.width * vol.scale.x) * 10), 0, 10);
            
            FlxG.sound.volume = newVol / 10;
            vol.playAnim(newVol >= 10 ? 'max' : Std.string(newVol));
            volSFX.play(true);
        }
        vol.playAnim(FlxG.sound.muted || Math.round(FlxG.sound.volume * 10) == 0 ? '0' : Math.round(FlxG.sound.volume * 10) >= 10 ? 'max' : Std.string(Math.round(FlxG.sound.volume * 10)));
    }

    for (button in (activity ? buttonGrp : cButtonGrp)) {
        if (!button.visible) continue;
        button.playAnim(button.overlapsPoint(FlxG.mouse.getScreenPosition(camPAUSE)) ? 'selected' : 'default');
        
        if (button.overlapsPoint(FlxG.mouse.getScreenPosition(camPAUSE), true, camPAUSE)) {
            curHover = true;
            if (FlxG.mouse.justPressed) {
                if (activity) button.ID == 2 ? close() : selectedButton(button.ID);
                else switch (button.ID) {
                    case 0: FlxG.switchState(new MainMenuState());
                    case 1 | 3: selectedButton(null);
                    case 2: FlxG.resetState();
                }
            }
        }
    }

    if (isHovering != curHover) {
        isHovering = curHover;
        changeMouse(isHovering ? click : cursor);
    }
}

function selectedButton(id:Int) {
    activity = !activity;
    checkGroup.visible = buttonGrp.visible = activity;
    cButtonGrp.visible = !activity;
    
    for (mem in members) {
        if (mem == black) continue;
        if (Std.isOfType(mem, FunkinSprite) || Std.isOfType(mem, FunkinText)) mem.visible = (id == null) ? activity : (mem.ID == id);
    }
    
    if (!activity && id != null) for (button in cButtonGrp) button.visible = (button.ID == id * 2 || button.ID == id * 2 + 1);
    else for (mem in members) if (Std.isOfType(mem, FunkinText) && (mem.ID == 0 || mem.ID == 1)) mem.visible = false;
}

function changeFPS(change:Float)
    FlxG.updateFramerate < Std.int(change) ? FlxG.drawFramerate = FlxG.updateFramerate = Std.int(change) : FlxG.updateFramerate = FlxG.drawFramerate = Std.int(change);

function destroy() changeMouse(cursor);