function onNoteCreation(e){
 e.noteSprite='nyannotes';
 e.noteScale=3;
}
function onStrumCreation(e){e.sprite='nyannotes';}
function onPostStrumCreation(e){
 e.strum.scale.set(3,3);
 e.strum.updateHitbox();
 e.strum.playAnim('static');
 e.strum.antialiasing=false;
}
function onPostNoteCreation(e){
 e.note.antialiasing=false;
 e.note.updateHitbox();
}
function onNoteHit(e){e.showSplash=false;}
