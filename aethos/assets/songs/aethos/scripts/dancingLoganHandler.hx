var directory:String = "images/stages/aethos/logandancers";

function postCreate() {
    cacheLogans();
    makeLogan();
}

function cacheLogans() {
    var cachedLogansArray = [];
    for (cacheLogan in Paths.getFolderContent(directory)) {
        if (!StringTools.endsWith(cacheLogan, '.png')) continue;

        cacheLogan = cacheLogan.substring(0, cacheLogan.length - 4);
        cachedLogansArray.push(cacheLogan);
    }

    for (cachedLogans in cachedLogansArray) {
        Paths.getFrames('stages/aethos/logandancers/${cachedLogans}');
    }
}

static var dancingLogan:FunkinSprite;

function makeLogan() {
    var theLogans = [];
    for (logans in Paths.getFolderContent(directory)) {
        if (!StringTools.endsWith(logans, '.png')) continue;
        
        logans = logans.substring(0, logans.length - 4);
        theLogans.push(logans);
    }

    if (theLogans.length == 0) return;
    var randomLogan:String = theLogans[FlxG.random.int(0, theLogans.length - 1)];
    if (FlxG.random.int(1, 1000) == 1) randomLogan = 'danceGolden'; // lucky you!
    
    dancingLogan = new FunkinSprite(0, 0, Paths.image('stages/aethos/logandancers/${randomLogan}'));

    dancingLogan.animation.addByPrefix('dance', 'dance', 24, true);
    dancingLogan.animation.play('dance', true);
    
    insert(members.indexOf(stage.stageSprites["house"]) + 1, dancingLogan);

    switch (randomLogan) {
        case 'dance1':
            dancingLogan.setPosition(2870, 1120);
            dancingLogan.setGraphicSize(Std.int(dancingLogan.width * 0.6));
            dancingLogan.animation.curAnim.frameRate = 12;
        case 'dance2':
            dancingLogan.setPosition(2900, 1120);
            dancingLogan.setGraphicSize(Std.int(dancingLogan.width * 0.5));
            dancingLogan.animation.curAnim.frameRate = 16;
        case 'dance3':
            dancingLogan.setPosition(2870, 1120);
            dancingLogan.setGraphicSize(Std.int(dancingLogan.width * 0.6));
            dancingLogan.animation.curAnim.frameRate = 16;
        case 'dance4':
            dancingLogan.setPosition(3130, 1510);
        case 'dance5':
            dancingLogan.setPosition(3130, 1460);
        case 'danceGolden':
            dancingLogan.setPosition(2900, 1050);
            dancingLogan.setGraphicSize(Std.int(dancingLogan.width * 0.4));
            dancingLogan.animation.curAnim.frameRate = 12;
    }
}
