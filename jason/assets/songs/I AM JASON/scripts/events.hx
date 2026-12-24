var gfGroup = strumLines.members[2].characters;

function postCreate() {
    gfGroup[0].visible = true;
}


function stepHit(_){
    switch(_){

        case 1312:
            gfGroup[0].visible = false;
    }
}