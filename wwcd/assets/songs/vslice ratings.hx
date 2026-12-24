//i forgot where i got this from but its here i guess
function onPlayerHit(e) {
    if(e.note.isSustainNote)
        return;

    e.showRating = false;

    // show rating
    var pre:String = e != null ? e.ratingPrefix : "";
    var suf:String = e != null ? e.ratingSuffix : "";

    var rating:FlxSprite = comboGroup.recycleLoop(FlxSprite);
    CoolUtil.resetSprite(rating, comboGroup.x + 190, comboGroup.y + 25);
    CoolUtil.loadAnimatedGraphic(rating, Paths.image(pre + e.rating + suf));
    rating.acceleration.y = 550;
    rating.velocity.y -= FlxG.random.int(140, 175);
    rating.velocity.x -= FlxG.random.int(0, 10);
    if (e != null) {
        rating.scale.set(e.ratingScale * 1.15, e.ratingScale * 1.15);
        rating.antialiasing = e.ratingAntialiasing;
    }
    rating.updateHitbox();
    rating.x -= rating.width / 2;
    rating.y -= rating.height / 2;

    FlxTween.tween(rating, {'scale.x': e.ratingScale * 0.95, 'scale.y': e.ratingScale * 0.95}, Conductor.crochet * 0.001, {ease: FlxEase.cubeOut});

    FlxTween.tween(rating, {alpha: 0}, 0.2, {
        startDelay: Conductor.crochet * 0.0004,
        onComplete: function(tween:FlxTween) {
            rating.kill();
        }
    });

    // show combo
    var separatedScore:String = CoolUtil.addZeros(Std.string(combo + 1), 3);
    for(i in 0...separatedScore.length) {
        var numScore:FlxSprite = comboGroup.recycleLoop(FlxSprite);
        CoolUtil.loadAnimatedGraphic(numScore, Paths.image(pre + 'num' + separatedScore.charAt(separatedScore.length - i - 1) + suf));
        CoolUtil.resetSprite(numScore, comboGroup.x - (43 * i) + 190, comboGroup.y + 80);
        if (e != null) {
            numScore.antialiasing = e.numAntialiasing;
            numScore.scale.set(e.numScale * 1.25, e.numScale * 1.25);
        }
        numScore.updateHitbox();

        numScore.acceleration.y = FlxG.random.int(200, 300);
        numScore.velocity.y -= FlxG.random.int(140, 160);
        numScore.velocity.x = FlxG.random.float(-5, 5);

        FlxTween.tween(numScore, {'scale.x': e.numScale * 0.95, 'scale.y': e.numScale * 0.95}, Conductor.crochet * 0.001, {ease: FlxEase.cubeOut});

        FlxTween.tween(numScore, {alpha: 0}, 0.2, {
            onComplete: function(tween:FlxTween) {
                numScore.kill();
            },
            startDelay: Conductor.crochet * 0.0009
        });
    }
}