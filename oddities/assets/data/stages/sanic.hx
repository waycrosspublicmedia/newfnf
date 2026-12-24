var bg:FlxSprite;

function create(){
    bg = new FlxSprite(-500, -300).loadGraphic(Paths.image('bgs/sanic/bg'));
    bg.scale.set(2, 2);
    insert(members.indexOf(gf)-1,bg);
}