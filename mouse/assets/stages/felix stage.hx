function postCreate() {
    for(i in 0...3) {
        strumLines.members[i].characters[0].flipY = true;
        strumLines.members[i].characters[0].alpha = 0.6;
        strumLines.members[i].characters[0].set_color(0xFF000000);
    }
    strumLines.members[0].characters[0].y = strumLines.members[0].characters[1].y + 310;
    strumLines.members[1].characters[0].y = strumLines.members[1].characters[1].y + 454;
    strumLines.members[2].characters[0].y = strumLines.members[2].characters[1].y + 240;

    strumLines.members[0].characters[0].x = strumLines.members[0].characters[1].x - 4;
    strumLines.members[1].characters[0].x = strumLines.members[1].characters[1].x -20;
    strumLines.members[2].characters[0].x = strumLines.members[2].characters[1].x - 8;

    strumLines.members[0].characters[0].angle = 5;
    strumLines.members[1].characters[0].angle = 10;
    strumLines.members[2].characters[0].angle = -2.5;

    strumLines.members[0].characters[0].scale.set(strumLines.members[0].characters[1].scale.x - 0.05, 0.38);
    strumLines.members[1].characters[0].scale.set(strumLines.members[1].characters[1].scale.x - 0.05, 0.5);
    strumLines.members[2].characters[0].scale.set(strumLines.members[2].characters[1].scale.x - 0.05, 0.35);
}