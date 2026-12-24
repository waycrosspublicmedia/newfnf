if (PlayState.difficulty != 'pico') disableScript();

function beatHit(curBeat:Int) {
    switch (curBeat) {
        case 111:
            crazy.visible = !(dad.visible = !dad.visible);
            crazy.playAnim('grr', true);
        case 116:
            crazy.visible = !(dad.visible = !dad.visible);
    }
} 