import flixel.tweens.FlxTweenType;
import flixel.addons.display.FlxBackdrop;
import flixel.text.FlxTextAlign;

windowSize = FlxPoint.get(window.width, window.height);

function stepHit(curStep) {
	if(FlxG.save.data.windowMovement) {
		switch(curStep) {
			case 924:
				FlxTween.tween(window, {x: 450, y: 200}, 0.25, {ease: FlxEase.circInOut});

			case 932:
				FlxTween.tween(window, {x: 50, y: 50}, 0.25, {ease: FlxEase.circInOut, onComplete: function(){
					FlxTween.tween(window, {x: 900}, 4, {type: FlxTweenType.PINGPONG, ease: FlxEase.quadInOut});
					FlxTween.tween(window, {y: 300}, 3, {type: FlxTweenType.PINGPONG, ease: FlxEase.quadInOut});
				}});

			case 1150:
				FlxTween.cancelTweensOf(window);
				FlxTween.tween(window, {x: 50, y: 100}, 0.75, {ease: FlxEase.circInOut});

			case 1168, 1172, 1176, 1180:
				FlxTween.tween(window, {x: window.x + 100, y: window.y + 25}, 0.25, {ease: FlxEase.circInOut});

			case 1184:
				FlxTween.tween(window, {x: 450, y: 50}, 0.25, {ease: FlxEase.circInOut, onComplete: function() {
					FlxTween.tween(window, {y: 300}, 2, {type: FlxTweenType.PINGPONG, ease: FlxEase.quadInOut});
				}});

			case 1440:
				FlxTween.cancelTweensOf(window);
				FlxTween.tween(window, {x: 50}, 0.25, {ease: FlxEase.circInOut, onComplete: function(){
					FlxTween.tween(window, {x: 900}, 4, {type: FlxTweenType.PINGPONG, ease: FlxEase.quadInOut});
				}});

			case 1696:
				FlxTween.cancelTweensOf(window);
				
			case 1700:
				FlxTween.tween(window, {x: 50, y: 50}, 0.25, {ease: FlxEase.circInOut, onComplete: function(){
					FlxTween.tween(window, {x: 900}, 4, {type: FlxTweenType.PINGPONG, ease: FlxEase.quadInOut});
					FlxTween.tween(window, {y: 300}, 3, {type: FlxTweenType.PINGPONG, ease: FlxEase.quadInOut});
				}});

			case 1920:
				FlxTween.cancelTweensOf(window);
				FlxTween.tween(window, {x: 450, y: 200}, 0.5, {ease: FlxEase.circInOut});
			
			case 2752:
				FlxTween.tween(window, {x: 50}, 0.25, {ease: FlxEase.circInOut, onComplete: function(){
					FlxTween.tween(window, {x: 900}, 2, {type: FlxTweenType.PINGPONG, ease: FlxEase.quadInOut});
				}});

			case 2926, 3182:
				FlxTween.cancelTweensOf(window);
				FlxTween.tween(window, {x: 350, y: 150}, 0.25, {ease: FlxEase.circInOut});

			case 2930, 3186:
				FlxTween.tween(window, {x: 550, y: 150}, 0.25, {ease: FlxEase.circInOut});

			case 2934, 3190:
				FlxTween.tween(window, {x: 550, y: 250}, 0.25, {ease: FlxEase.circInOut});

			case 2938, 3194:
				FlxTween.tween(window, {x: 350, y: 250}, 0.25, {ease: FlxEase.circInOut});

			case 2942:
				FlxTween.tween(window, {x: 300, y: 50}, 0.25, {ease: FlxEase.circInOut, onComplete: function(){
					FlxTween.tween(window, {x: 600}, 5, {type: FlxTweenType.PINGPONG, ease: FlxEase.quadInOut});
					FlxTween.tween(window, {y: 300}, 3, {type: FlxTweenType.PINGPONG, ease: FlxEase.quadInOut});
				}});

			case 3008, 3260:
				FlxTween.cancelTweensOf(window);
				FlxTween.tween(window, {x: 450, y: 200}, 0.25, {ease: FlxEase.circInOut});

			case 3012:
				FlxTween.tween(window, {x: 300, y: 50}, 0.25, {ease: FlxEase.circInOut, onComplete: function(){
					FlxTween.tween(window, {x: 600}, 3, {type: FlxTweenType.PINGPONG, ease: FlxEase.quadInOut});
					FlxTween.tween(window, {y: 300}, 2, {type: FlxTweenType.PINGPONG, ease: FlxEase.quadInOut});
				}});

			case 3198:
				FlxTween.tween(window, {x: 50, y: 200}, 0.25, {ease: FlxEase.circInOut, onComplete: function(){
					FlxTween.tween(window, {x: 900}, 1.5, {type: FlxTweenType.PINGPONG, ease: FlxEase.quadInOut});
				}});

			case 3264, 3268, 3272, 3276, 3280, 3284:
				window.opacity -= 0.2;

			case 3296:
				window.opacity = 1;
		}
	}
}