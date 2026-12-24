var cammove:Float=20;
var angleMoveSpeed:Float=0.07;
var angleVar:Float=0;
var angleAmount:Float=0.3;
function onCameraMove(event){
    angleVar=0;
    if(event.cancelled || cammove==0 || strumLines.members[curCameraTarget]==null)return;
    var anim=strumLines.members[curCameraTarget]?.characters[0]?.getAnimName();
    if(anim==null)return;
    switch(anim.split('-')[0]){
        case 'singLEFT':event.position.x-=cammove;angleVar=-angleAmount;
        case 'singDOWN':event.position.y+=cammove;
        case 'singUP':event.position.y-=cammove;
        case 'singRIGHT':event.position.x+=cammove;angleVar=angleAmount;
    }
}
function postUpdate(){camGame.angle=lerp(camGame.angle,angleVar,angleMoveSpeed);}
