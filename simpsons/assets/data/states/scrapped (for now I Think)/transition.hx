var donuts:Array<String> = [
    'PinkDonut', 'YellowDonut',
    'RedDonut', 'CyanDonut',
    'BrownDonut', 'PurpleDonut',
    'graggle', 'graggleColor'
];

public static var iconGroup:FlxTypedGroup<FlxSprite>;
public static var iconStuff:Array<Array<Dynamic>> = [];

var iconAmount:Int = 140;

function create(e){
    e.cancel();

    if (e.transOut){ //leaving state
        add(iconGroup = new FlxTypedGroup(iconAmount));

        var xPos:Float = -100;
        var yPos:Float = -100;

        iconStuff = [];

        for (i in 0...iconAmount){
            var imageName = donuts[FlxG.random.int(0, donuts.length - 1)];
            var newIcon = new FunkinSprite(0, 0, Paths.image(imageName));
            newIcon.visible = false;
            newIcon.angle = FlxG.random.float(-30, 30);
            newIcon.flipX = FlxG.random.bool(50);
            newIcon.scale.set(1, 1);
            newIcon.updateHitbox();
            newIcon.x = xPos;
            newIcon.y = yPos;
            iconGroup.add(newIcon);

            xPos += newIcon.width * 0.4;

            if (xPos >= FlxG.width) {
                xPos = -100;
                yPos += FlxG.random.float(70, 120);
            }
        }

        for (a in 0...iconGroup.length){
            new FlxTimer().start(a * 0.0055, function(t) {
                var targetIcon:FlxSprite = getRandomInvisibleIcon();
                if (targetIcon != null) {
                    targetIcon.visible = true;
                    targetIcon.antialiasing = false;
                    remove(targetIcon);
                    add(targetIcon);

                    if (a % 6 == 0) FlxG.sound.play(Paths.sound('donutsIn'));

                    var last = a == iconAmount - 2;
                    if (last){
                        targetIcon.screenCenter();
                        targetIcon.angle = 0;
                        targetIcon.scale.set(1.2, 1.2);
                    }
                    FlxTween.tween(targetIcon, {'scale.x': !last ? 0.85 : 1.3, 'scale.y': !last ? 0.85 : 1.3}, 0.2, {
                        ease: FlxEase.backOut,
                        onComplete: function() {
                            var imagePath = targetIcon.graphic.key;
                            var imageName = imagePath.split('/').pop().split('.').shift();
                            iconStuff.push([
                                imageName,
                                targetIcon.x,
                                targetIcon.y,
                                targetIcon.angle,
                                targetIcon.flipX,
                                targetIcon.scale.x,
                                targetIcon.scale.y,
                                members.indexOf(targetIcon),
                                targetIcon.width,
                                targetIcon.height
                            ]);                        
                            if (a == iconGroup.length - 1){
                                remove(iconGroup, true);
                                done();
                            }
                        }
                    });
                }
            });
        }
    }

    if (!e.transOut){ //entering new state
        if (iconStuff.length > 0){
            add(iconGroup = new FlxTypedGroup(iconAmount));

            for (i in 0...iconStuff.length){
                var icon = iconStuff[i];
                var newIcon = new FunkinSprite(0, 0, Paths.image(icon[0]));
                newIcon.updateHitbox();

                var oldWidth = icon[8];
                var oldHeight = icon[9];

                newIcon.x = icon[1] + ((newIcon.width - oldWidth) / 2);
                newIcon.y = icon[2] + ((newIcon.height - oldHeight) / 2);
                
                newIcon.angle = icon[3];
                newIcon.flipX = icon[4];
                newIcon.scale.set(icon[5], icon[6]);
                newIcon.visible = true;

                iconGroup.insert(icon[7], newIcon);                
            }

            for (a in 0...iconStuff.length){
                new FlxTimer().start(a * 0.004, function(t) {
                    var targetIcon:FlxSprite = getRandomVisibleIcon();
                    if (targetIcon != null) {
                        iconGroup.remove(targetIcon, true);
                        if (a % 11 == 0) FlxG.sound.play(Paths.sound('donutsOut'));
                    }
                });
            }
        }
    }
}

function getRandomInvisibleIcon():FlxSprite {
    var invisibles = iconGroup.members.filter(icon -> icon != null && !icon.visible);
    if (invisibles.length == 0) return null;
    return invisibles[FlxG.random.int(0, invisibles.length - 1)];
}

function getRandomVisibleIcon():FlxSprite {
    var visibles = iconGroup.members.filter(icon -> icon != null && icon.visible);
    if (visibles.length == 0) return null;
    return visibles[FlxG.random.int(0, visibles.length - 1)];
}

function done(){
    if (newState != null) FlxG.switchState(newState);
}
