function postCreate() {
    transitionTween.cancel();
    transitionCamera.scroll.set(0, 0);
    remove(transitionSprite);
	
    blackSpr.y = 0;
    transShader = new CustomShader("transition");
    blackSpr.shader = transShader;
	
	
    var numberis = (newState != null) ? 2.1 : 0;
    FlxTween.num(numberis, 2.1 - numberis, 0.5, {ease: FlxEase.quadInOut, onComplete: finish}, function (num) {
        transShader.progress = num;
    });

}
