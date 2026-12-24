var dadGhosts = [new FlxSprite(),new FlxSprite(),new FlxSprite(),new FlxSprite()];
var gfGhosts = [new FlxSprite(),new FlxSprite(),new FlxSprite(),new FlxSprite()];
var bfGhosts = [new FlxSprite(),new FlxSprite(),new FlxSprite(),new FlxSprite()];

var g = ['dad' => -1,'gf' => -1 ,'bf' => -1];
var gID = ['dad' => -1,'gf' => -1 ,'bf' => -1];
var g2 = ['dad' => -1,'gf' => -1 ,'bf' => -1];
function onCreatePost(){
for (pool in [dadGhosts,bfGhosts,gfGhosts])for(i in 0...4){
 var ghost=new FlxSprite();ghost.visible=false;ghost.active=false;ghost.antialiasing=true;ghost.alpha=.6;game.addBehindGF(ghost);pool[i]=ghost;
}
}

function opponentNoteHitPre(note) Hit(note);
function goodNoteHitPre(note) Hit(note);

function Hit(note){
if (note.isSustainNote) return;
var dum = game.dad;
var ch = 'dad';
if (note.gfNote) {ch = 'gf'; dum = game.gf;}
if (note.webOriginalPlayer) {ch = 'bf'; dum = game.boyfriend;}
if (g.get(ch) == note.strumTime){

var grp = getGrp(ch);
//for (i in grp) i.visible = false;
if (g2[ch] != note.strumTime)for (i in grp) i.visible = false;
g2[ch] = note.strumTime;
if (note.sustainLength > 0){
doGhost(grp[gID[ch]],dum,game.singAnimations[gID[ch]]);
}else{
note.noAnimation = true;
doGhost(grp[note.noteData],dum,game.singAnimations[note.noteData]);
}

}
g[ch] = note.strumTime;
gID[ch] = note.noteData;
}

function doGhost(gh,ch,anim){

gh.scale.set(ch.scale.x,ch.scale.y);
if(gh.frames!=ch.frames){gh.frames=ch.frames;gh.animation.copyFrom(ch.animation);}
gh.antialiasing = ch.antialiasing;
gh.x = ch.x;
gh.y = ch.y;
gh.flipX = ch.flipX;
gh.flipY = ch.flipY;
gh.alpha = ch.alpha * 0.6;
gh.visible = true;
gh.active = true;
if (ch.animOffsets.exists(anim)){
var daOffset = ch.animOffsets.get(anim);
gh.offset.set(daOffset[0], daOffset[1]);
}
gh.color = FlxColor.fromRGB(ch.healthColorArray[0],ch.healthColorArray[1],ch.healthColorArray[2]);
gh.animation.play(anim);
FlxTween.cancelTweensOf(gh);
var dir = anim.substring(4).split('-')[0];
FlxTween.tween(gh,{x: ch.x+Dir(dir,true),y: ch.y+Dir(dir,false),alpha:0},0.75/game.playbackRate,{onComplete:function(t){gh.visible=false;gh.active=false;}});
}

function Dir(direction,xDir)
		{
			var output:Float = 0;
			switch (direction)
			{
				case 'UP':
					if (!xDir) output = -40;
				case 'DOWN':
					if (!xDir) output = 40;
				case 'RIGHT':
					if (xDir) output = 40;
				case 'LEFT':
					if (xDir) output = -40;
			}
			
			return output;
		}

function getGrp(g){
if (g == 'dad') return dadGhosts;
if (g == 'gf') return gfGhosts;
if (g == 'bf') return bfGhosts;
}