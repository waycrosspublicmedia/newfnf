import flixel.input.keyboard.FlxKey;
import flixel.text.FlxTextFormatMarkerPair;
import flixel.text.FlxTextFormat;
import flixel.math.FlxRect;

public var chatBox:FunkinSprite = new FunkinSprite(15, 90).makeSolid(350, 230, FlxColor.BLACK);
public var typingBoxOne:FunkinSprite = new FunkinSprite(15, 330).makeSolid(350, 40, FlxColor.BLACK);
public var typingBoxTwo:FunkinSprite = new FunkinSprite(21, 335).makeSolid(339, 30, FlxColor.WHITE);
var isTyping:Bool = false;
var chatGroup:FlxTypedGroup<FlxText>;
var daText:String = '';
var chatText:FlxText = new FlxText(28, 360, FlxG.width, 'To chat click here or press / key.', 20);
var cursorTimer:Float = 0;
var cursorVisible:Bool = true;
public var chatStuff:Array = [];
var color;
public var chatTmr:FlxTimer;
public var lastMsg:String = '';

function postCreate() {
    chatText.wordWrap = false;

    chatBox.camera = newHUDcam;
    chatBox.alpha = 0.3;
    add(chatBox);
    chatStuff.push(chatBox);

    add(chatGroup = new FlxTypedGroup(0));

    for (box in [typingBoxOne, typingBoxTwo]){
        box.camera = newHUDcam;
        add(box);
        box.alpha = 0.3;
        chatStuff.push(box);
    }

    chatText.camera = newHUDcam;
    chatText.font = Paths.font('newRobloxBold.ttf');
    add(chatText);
    chatText.y -= 24;
    chatStuff.push(chatText);

    color = switch(nameText.text){
        case 'Bee_Eff0702': 0xFF2FA8ED;
        case 'PeaCock0430': 0xFF6AA02E;
        default: 0xFFFFFFFF;
    }

    restartChatTimer(10);

    trace(Std.int('5'));
}

public function restartChatTimer(time:Float = 10) {
    time ??= 10;
    if (chatTmr != null) chatTmr.cancel();
    chatTmr = new FlxTimer().start(time, function(){
        for (stuff in chatStuff) FlxTween.tween(stuff, {alpha: 0}, 1);
        isTyping = false;
    });
}

public function makeChatVisible(){
    for (stuff in chatStuff){
        FlxTween.cancelTweensOf(stuff);
        if (stuff == chatBox || stuff == typingBoxOne || stuff == typingBoxTwo) stuff.alpha = 0.3;
        else stuff.alpha = 1;
    }
}

function postUpdate(elapsed:Float) {
    var key = FlxG.keys.firstJustPressed();
    if (key != FlxKey.NONE) {
        var keyStr = CoolUtil.keyToString(key);

        if (isTyping) restartChatTimer();

        switch (key) {
            case 8: deleteLetter();
        }
        switch (keyStr) {
            case 'SLASH':
                if (!isTyping) {
                    restartChatTimer();
                    isTyping = true;
                    for (stuff in chatStuff){
                        FlxTween.cancelTweensOf(stuff);
                        if (stuff == chatBox || stuff == typingBoxOne || stuff == typingBoxTwo)
                            stuff.alpha = 0.3;
                        else
                            stuff.alpha = 1;
                    }
                    return;
                } else daText += '/';
            case 'ENTER':
                if (isTyping) {
                    if (daText != '') sendMessage(daText, nameText.text, color, true);
                    daText = '';
                    isTyping = false;
                }
        }

        if (isTyping) {
            codePress(key, FlxG.keys.pressed.SHIFT);
            cursorVisible = true;
            cursorTimer = 0;
        }
    }

    cursorTimer += elapsed;
    if (cursorTimer >= 0.5) {
        cursorVisible = !cursorVisible;
        cursorTimer = 0;
    }

    if (isTyping) chatText.text = daText + (cursorVisible ? "|" : "");
    else chatText.text = 'To chat click here or press / key.';

    chatText.color = isTyping ? 0xFFFFFFFF : 0xFF454545;
    canPause = !isTyping;

    if (FlxG.mouse.justPressed && typingBoxTwo.overlapsPoint(FlxG.mouse.getScreenPosition(newHUDcam), true, newHUDcam)){
        isTyping = true;
        restartChatTimer();
        for (stuff in chatStuff){
            FlxTween.cancelTweensOf(stuff);
            if (stuff == chatBox || stuff == typingBoxOne || stuff == typingBoxTwo)
                stuff.alpha = 0.3;
            else
                stuff.alpha = 1;
        }
    }

    var realChatWidth = chatText.textField.getLineMetrics(0).width;
    var adjustedWidth = realChatWidth;
    if (cursorVisible) adjustedWidth -= 3;

    if (adjustedWidth >= 330) {
        chatText.clipRect = new FlxRect(adjustedWidth - 330, 0, 335, chatText.height);
        chatText.x = ((typingBoxTwo.x + typingBoxTwo.width) - adjustedWidth) - 10;
    } else {
        chatText.x = 23;
        chatText.clipRect = new FlxRect(0, 0, adjustedWidth + 10, chatText.height);
    }
}

function codePress(pressedKey:FlxKey, makeCapital:Bool) {
    cursorVisible = true;
    cursorTimer = 0;
    var daKey = CoolUtil.keyToString(pressedKey);

    if (isLetterKey(daKey)) {
        if (!makeCapital) daKey = daKey.toLowerCase();
        daText += daKey;
    }
    else if (daKey.length == 1 && daKey.charAt(0) >= '0' && daKey.charAt(0) <= '9') {
        daText += daKey;
    }

    if (makeCapital) {
        switch(daKey) {
            case '1': daText += '!';
            case '2': daText += '@';
            case '3': daText += '#';
            case '4': daText += '$';
            case '5': daText += '%';
            case '6': daText += '^';
            case '7': daText += '&';
            case '8': daText += '*';
            case '9': daText += '(';
            case '0': daText += ')';
            case 'SLASH': daText += '?';
        }
    } else {
        switch(daKey) {
            case 'SPACE': daText += ' ';
            case 'COMMA': daText += ',';
            case 'SLASH': daText += '/';
            case '.': daText += '.';
            case 'QUOTE': daText += '\'';
        }
    }
}

public static function sendMessage(text:String, character:String, ?color:FlxColor = FlxColor.RED, ?disableSwearng:Bool = true){
    lastMsg = text;
    var newMessage = new FunkinText(25, 0, 320, '', 20);

    var taggedText = !disableSwearng ? text : checkForTags(text);
    newMessage.applyMarkup('*' + character + '*: ' + taggedText, [new FlxTextFormatMarkerPair(new FlxTextFormat(color),"*")]);

    newMessage.camera = newHUDcam;
    newMessage.font = Paths.font('newRobloxBold.ttf');
    newMessage.y = (chatBox.y + chatBox.height) - newMessage.height;
    chatGroup.add(newMessage);
    chatStuff.push(newMessage);

    var messagesToRemove:Array<FunkinText> = [];
    for (i in 0...chatGroup.length){
        var message = chatGroup.members[i];
        if (message != newMessage) {
            message.y -= newMessage.height - 5;
            if (message.y <= 70){
                messagesToRemove.push(message);
            }
        }
    }
    for (message in messagesToRemove){
        chatGroup.remove(message, true);
        chatStuff.remove(message, true);
    }
    scripts.call('onSendMessage', [text, character]);

    restartChatTimer(7);
}

function checkForTags(newText:String) {
    var splitText:Array<String> = newText.split(" ");
    var newText:String = "";
    for(poop in splitText) {
        var tagIt:Bool = false;
        for (swear in swearWords) if (poop.indexOf(swear) != -1) tagIt = true;
        if (tagIt){
            var tagText:String = "";
            for(i in 0...poop.length) tagText += "#";
            newText += tagText + " ";
            continue;
        }
        newText += poop + " ";
    }
    return newText;
}

function isLetterKey(keyStr:String):Bool return keyStr.length == 1 && keyStr.charAt(0).toUpperCase() >= 'A' && keyStr.charAt(0).toUpperCase() <= 'Z';

function deleteLetter() {
    if (daText == '') return;
    daText = daText.substring(0, daText.length - 1);
}

function onGameOver(e) if(controls.RESET && isTyping) e.cancel();

var swearWords:Array<String> = [
    'fuck', 'fucking', 'fukin', 'fuxk', 'fuq', 'fuckin',
    'shit', 'sh1t','sh!t','sht',
    'damn','darn','dammit',
    'ass','a55','asshole','arse',
    'sex','s3x','s3cks','seggs','sexual',
    'porn','pr0n','pornography',
    'nude','nudes','n00d',
    'boobs','b00bs','tits','t!ts','tiddies','t!ddies',
    'vagina','vag','vaj','vajayjay',
    'penis','p3nis','pen15','dick','d!ck','cock','cawk',
    'pussy','pussi',
    'clit','cunt',
    'masturbate',
    'fingering',
    'blowjob','b!owjob',
    'hard',
    'wet',
    'nigger','nigga','n1gga','nigg@',
    'faggot','fag','fa6','fa99ot',
    'tranny','trannie',
    'retard',
    'idiot',
    'mong',
    'bitch','b!tch','betch',
    'slut',
    'whore','wh0re',
    'hoe','h03',
    'beaner',
    'chink',
    'gook',
    'kike',
    'spic',
    'cracker',
    'die',
    'suicide',
    'selfharm',
    'hang',
    'rape',
    'abuse',
    'murder',
    'terror',
    'nazi',
    'hitler',
    'al-qaeda',
    'isis',
    'weed',
    'marijuana',
    'meth',
    'cocaine',
    'heroin',
    'drug',
    'lsd',
    'pills',
    'acid',
    'discord',
    'discord.gg',
    'discordapp',
    'snapchat',
    'tiktok',
    'instagram',
    'ig:',
    'twitter',
    'nsfw',
    'irl',
    'daddy',
    'mommy',
    'babygrl',
    'feet',
    'toes',
    'transphobe',
    'kys',
    'unalive',
    'r34',
    'rule34',
    'jayson',
    'duckfriend',
    'sdl',
    'djort',
    'mythnights',
    '67',
    'chozen',
    'banana_switch',
    'banna',
    'mg',
    'mgw'
];