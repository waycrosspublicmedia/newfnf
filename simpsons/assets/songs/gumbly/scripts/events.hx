var stages:Array<String> = ['bart', 'flanders', 'homer', 'lisa', 'maggie', 'marge'];
var lastStage:String = '';

function postCreate() {
    switch(SONG.stage){
        case 'maggie': dad.y -= 200;
        case 'homer': dad.y += 210;
        case 'flanders': dad.y += 175;
        case 'marge': dad.y += 240;
    }
    lastStage = SONG.stage;
}

function destroy(){
    var newStage:String = lastStage;
    while (newStage == lastStage) newStage = stages[FlxG.random.int(0, stages.length - 1)];
    SONG.stage = newStage;
    lastStage = newStage;
}