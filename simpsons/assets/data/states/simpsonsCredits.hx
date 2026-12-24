import flixel.text.FlxTextBorderStyle;

var curSelected:Int = 0;
var peopleStuff = [
    ['Kegor', 'https://x.com/kegorfegor', "eat my mod, ey ey?"],
    ['Vechett', 'https://x.com/vechettlol', ""],
    ['CoolSunnyBoi', 'https://x.com/CoolSunnyBoi_', "THE BEST MOD EVER. Okay? I Hope you liked like a bit of my code."],
    ['Crie', 'https://x.com/7987Crie', "I think today is a jolly day to play fnf meet the simpsons!"],
    ['Ezzy', 'https://x.com/ezzythecat27', ""],
    ['Galaxy', 'https://x.com/galaxy_mp3', "aaaahhhg gumble"],
    ['JPR', 'https://x.com/jprmus_?s=21&t=RutSrO2dxFp9VoPrF1qFPw', "insert jpr’s quote here"],
    ['Kose', 'https://x.com/kosejumpscare', ""],
    ['Kuro', 'https://x.com/kur0_music', "why did i have to get maggie"],
    ['Vibre', 'https://www.youtube.com/@VibreProd.', "man i never been in a mod with quotes before idfk. mama mmm"],
    ['Xarion', 'https://x.com/Xar1on', "im like chart"],
    ['SimpsonsCast', 'https://en.wikipedia.org/wiki/The_Simpsons', "The One and Only!"]
];
var ogPos = [];
var creditTxt:FunkinText;
var underSpr:FunkinSprite;

var quoteTxt:FunkinText;
var quoteBox:FunkinSprite;

function postCreate() {
    for (a in ['BG', 'BGBoxes']){
        var newSpr = new FunkinSprite(0, 0, Paths.image('menus/credits/creditsStuff'));
        newSpr.scale.set(0.49, 0.49);
        newSpr.updateHitbox();
        newSpr.screenCenter();
        newSpr.addAnim('i', a + '0');
        newSpr.playAnim('i');
        add(newSpr);
    }    

    for (a => b in peopleStuff) {
        var newDonut = new FunkinSprite(420 - (Std.int(a / 4) * 40) + ((a % 4) * 100), 320 + (Std.int(a / 4) * 60), Paths.image('menus/credits/donutPpl'));
        newDonut.scale.set(0.5, 0.5);
        newDonut.updateHitbox();
        newDonut.antialiasing = Options.antialiasing;
        ogPos.push([newDonut, newDonut.x, newDonut.y]);
        newDonut.addAnim('i', b[0]);
        newDonut.playAnim('i');
        add(newDonut);
        newDonut.ID = a;
    }

    var front = new FunkinSprite(0, 0, Paths.image('menus/credits/creditsStuff'));
    front.addAnim('i', 'FGBoxes');
    front.playAnim('i');
    front.scale.set(0.49, 0.49);
    front.updateHitbox();
    front.screenCenter();
    add(front);

    creditTxt = new FunkinText(0, 500, 0, peopleStuff[curSelected][0], 20);
    creditTxt.setFormat(Paths.font('simpsons.ttf'), 50, FlxColor.WHITE);
    creditTxt.setBorderStyle(FlxTextBorderStyle.OUTLINE, FlxColor.BLACK, 2, 1);
    add(creditTxt);

    underSpr = new FunkinSprite(creditTxt.x - 5, creditTxt.y - 5).makeSolid(creditTxt.width + 10, creditTxt.height + 10, FlxColor.BLACK);
    underSpr.alpha = 0.6;
    insert(members.indexOf(creditTxt), underSpr);

    quoteTxt = new FunkinText(0, creditTxt.y + 80, 0, peopleStuff[curSelected][2], 20);
    quoteTxt.setFormat(Paths.font('simpsons.ttf'), 24, FlxColor.WHITE);
    quoteTxt.setBorderStyle(FlxTextBorderStyle.OUTLINE, FlxColor.BLACK, 2, 1);
    add(quoteTxt);

    quoteBox = new FunkinSprite(quoteTxt.x - 5, quoteTxt.y - 5).makeSolid(quoteTxt.width + 10, quoteTxt.height + 10, FlxColor.BLACK);
    quoteBox.alpha = 0.6;
    insert(members.indexOf(quoteTxt), quoteBox);

    changeSelection(0);
}

function postUpdate(elapsed:Float) {
    var tap=web.TouchControls.takeTap(FlxG.state);
    if(tap!=null){for(item in ogPos){var spr=item[0];if(tap.x>=spr.x && tap.x<=spr.x+spr.width && tap.y>=spr.y && tap.y<=spr.y+spr.height){if(curSelected==spr.ID)CoolUtil.openURL(peopleStuff[curSelected][1]);else changeSelection(spr.ID-curSelected);return;}}}
    else if(FlxG.mouse.justPressed && !web.TouchControls.recentlyTouched() && !web.TouchControls.pointerOnControl()){for(item in ogPos){var spr=item[0];if(FlxG.mouse.overlaps(spr)){if(curSelected==spr.ID)CoolUtil.openURL(peopleStuff[curSelected][1]);else changeSelection(spr.ID-curSelected);return;}}}
    if (controls.BACK) FlxG.switchState(new MainMenuState());
    if (controls.LEFT_P || controls.RIGHT_P || controls.DOWN_P || controls.UP_P){
        if (controls.LEFT_P || controls.RIGHT_P) changeSelection(controls.LEFT_P ? -1 : 1);
        if (controls.UP_P || controls.DOWN_P) changeSelection(controls.UP_P ? -4 : 4);
        FlxG.sound.play(Paths.sound('scrollMenu'));
    }
    if (controls.ACCEPT) CoolUtil.openURL(peopleStuff[curSelected][1]);
    for (a in 0...ogPos.length){
        var daDonut = ogPos[a];
        if (daDonut[0].ID != curSelected){
            daDonut[0].setPosition(lerp(daDonut[0].x, daDonut[1], 0.15), lerp(daDonut[0].y, daDonut[2], 0.15));
            daDonut[0].scale.set(lerp(daDonut[0].scale.x, 0.5, 0.15), lerp(daDonut[0].scale.y, 0.5, 0.15));
        }
        else {
            daDonut[0].scale.set(lerp(daDonut[0].scale.x, 1, 0.15), lerp(daDonut[0].scale.y, 1, 0.15));
            daDonut[0].setPosition(lerp(daDonut[0].x, 550, 0.15), lerp(daDonut[0].y, 100, 0.15));
        }
    }
}

function changeSelection(ok){
    curSelected = FlxMath.wrap(curSelected + ok, 0, peopleStuff.length - 1);
    creditTxt.text = peopleStuff[curSelected][0];
    creditTxt.screenCenter(FlxAxes.X);

    var diff = 20;
    underSpr.setGraphicSize(creditTxt.width + diff, creditTxt.height + diff);
    underSpr.updateHitbox();
    underSpr.setPosition(creditTxt.x - (diff / 2), creditTxt.y - (diff / 2));

    // Update quote
    quoteTxt.text = peopleStuff[curSelected][2];
    quoteTxt.screenCenter(FlxAxes.X);
    quoteTxt.y = creditTxt.y + 85;

    var diff2 = 20;
    quoteBox.setGraphicSize(quoteTxt.width + diff2, quoteTxt.height + diff2);
    quoteBox.updateHitbox();
    quoteBox.setPosition(quoteTxt.x - (diff2 / 2), quoteTxt.y - (diff2 / 2));
}