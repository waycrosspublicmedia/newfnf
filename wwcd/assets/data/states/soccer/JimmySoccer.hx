
//thank you amy for helping me with this complicarted balls shit


import flixel.text.FlxTextBorderStyle;
import flixel.math.FlxPoint;
import flixel.math.FlxMath;
import flixel.util.FlxSave;

var paddleSpeed:Float = 500;
var ballSpeed:Float = 600;

var borderSize:Int = 60;
var gameLeft:Float;
var gameRight:Float;
var gameTop:Float;
var gameBottom:Float;

var bg:FlxSprite;
var playerHitbox:FlxSprite;
var playerSprite:FlxSprite;
var tylerHitbox:FlxSprite;
var tylerSprite:FlxSprite;
var ball:FlxSprite;
var ballTex:FlxSprite;

var playerIcon:FlxSprite;
var opponentIcon:FlxSprite;

var scoreText:FlxText; 
var highScoreText:FlxText; 
var mostWinsText:FlxText; 
var playerNameText:FlxText;
var pointsText:FlxText; 
var opponentNameText:FlxText;

var highScore:Int = 0; 
var mostWins:Int = 0; 

var scorePoints:Int = 0; 
var playerScore:Int = 0; 
var tylerScore:Int = 0; 

var ballStarted:Bool = false;
var newHighYuh:Bool = false;
var curSkin = 0;

var basePitch:Float = 1.0;


var skins = [
    {name: "Jimmy", color: 0xFF0CCAD4},
    {name: "Ollie", color: 0xFF15885E},
    {name: "Duncan", color: 0xFF565150},
    {name: "TrifleJimmy", color: 0xFF0A97BA},
    {name: "Oxaya", color: 0xFFFFE344},
    {name: "Bubby", color: 0xFFA54B44}
];

function create() {
    save = new FlxSave();
    save.bind("WwcdSave");

    if (save.data.soccerHighScore == null) save.data.soccerHighScore = 0;
    if (save.data.soccerMostWins == null) save.data.soccerMostWins = 0;
    save.flush();

    if (save.data.soccerMode == 1) {
        basePitch = 1.35;
        FlxG.sound.music.pitch = basePitch;
        ballSpeed = 1500;
    } else {
        basePitch = 1.0;
        ballSpeed = 600;
    }

    //ok i originalyl had a border when i was testing this with simple square assets 
    //but now i added a bg so these are kinda left over and not visible
    gameLeft = borderSize;
    gameRight = FlxG.width - borderSize;
    gameTop = borderSize;
    gameBottom = FlxG.height - borderSize;

    bg = new FlxSprite(0,0,Paths.image("soccer/field"));
    bg.scale.set(FlxG.width/bg.width, FlxG.width/bg.width);
    bg.screenCenter();
    add(bg);

    //set dat skin boi.,
    if (save.data.jimmySkin != null) curSkin = save.data.jimmySkin;
    
    //jimmay
    playerHitbox = new FlxSprite(gameLeft + 20, FlxG.height / 2 - 40).makeGraphic(60, 130, skins[curSkin].color);
    playerHitbox.immovable = true;
    playerHitbox.visible = false;
    add(playerHitbox);

    playerSprite = new FlxSprite();
    playerSprite.frames = Paths.getSparrowAtlas("soccer/player");
    var name = skins[curSkin].name; 
    playerSprite.animation.addByPrefix("idle", name + "_Idle", 24, true);
    playerSprite.animation.addByPrefix("run", name + "_Run", 24, true);
    playerSprite.animation.play("idle");
    playerSprite.setGraphicSize(100, 150);
    playerSprite.updateHitbox();
    playerSprite.antialiasing = true;
    add(playerSprite);

    //tyle
    tylerHitbox = new FlxSprite(gameRight - 80, FlxG.height / 2 - 30).makeGraphic(50, 70, 0xFFFFAE36);
    tylerHitbox.immovable = true;
    tylerHitbox.visible = false;
    add(tylerHitbox);

    tylerSprite = new FlxSprite();
    tylerSprite.frames = Paths.getSparrowAtlas("soccer/soccerKing123");
    tylerSprite.animation.addByPrefix("up", "up", 24, true);
    tylerSprite.animation.addByPrefix("down", "down", 24, true);
    tylerSprite.animation.addByPrefix("win", "win", 2, false);
    tylerSprite.animation.addByPrefix("lose", "lose", 2, false);
    tylerSprite.animation.play("down");
    tylerSprite.setGraphicSize(130, 130);
    tylerSprite.updateHitbox();
    add(tylerSprite);

    //goffy AAHHH Ball.
    ball = new FlxSprite().makeGraphic(20, 20, 0xFFFFFFFF);
    ball.visible = false;
    add(ball);

    ballTex = new FlxSprite(0,0,Paths.image("soccer/ball"));
    add(ballTex);

    //ui text stuff
    scoreText = new FlxText(0, 50, FlxG.width, "0 - 0", 32);
    scoreText.setFormat(Paths.font("MDP.ttf"), 48, 0xFFFFFFFF, "center", FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
    add(scoreText);
    
    highScoreText = new FlxText(20, 15, 400, "High Score: " + formatScore(save.data.soccerHighScore), 24);
    highScoreText.setFormat(Paths.font("MDP.ttf"), 24, 0xFFFFFF00, "left", FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
    add(highScoreText);

    mostWinsText = new FlxText(20, 45, 400, "Most Wins: " + save.data.soccerMostWins, 24);
    mostWinsText.setFormat(Paths.font("MDP.ttf"), 24, 0xFFFFAE36, "left", FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
    add(mostWinsText);

    pointsText = new FlxText(0, 10, FlxG.width, "Score: 0", 30);
    pointsText.setFormat(Paths.font("MDP.ttf"), 30, 0xFFFFFFFF, "center", FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
    add(pointsText);

    playerNameText = new FlxText(borderSize +70, FlxG.height - 40, 300, skins[curSkin].name, 24);
    playerNameText.setFormat(Paths.font("MDP.ttf"), 32, skins[curSkin].color, "left", FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
    add(playerNameText);

    opponentNameText = new FlxText(FlxG.width - borderSize - 300, FlxG.height - 40, 300, "Tyler", 24);
    opponentNameText.setFormat(Paths.font("MDP.ttf"), 32, 0xFFFFAE36, "right", FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
    add(opponentNameText);

    playerIcon = new FlxSprite(10, FlxG.height - 150);
    playerIcon.frames = Paths.getSparrowAtlas("soccer/icons");
    playerIcon.animation.addByPrefix(skins[curSkin].name, skins[curSkin].name, 0, false);
    playerIcon.animation.play(skins[curSkin].name);
    add(playerIcon);


    highScoreIcon = new FlxSprite(400, FlxG.height + 250);
    highScoreIcon.frames = Paths.getSparrowAtlas("soccer/newHighScore");
    highScoreIcon.animation.addByPrefix(skins[curSkin].name, skins[curSkin].name, 0, false);
    highScoreIcon.animation.play(skins[curSkin].name);
    add(highScoreIcon);

    newHighScoreYay = new FlxText(highScoreIcon.x +240, highScoreIcon.y +170, 300, "NEW HIGH SCORE!!!", 24);
    newHighScoreYay.setFormat(Paths.font("MDP.ttf"), 32, FlxColor.WHITE, "left", FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
    add(newHighScoreYay);

    opponentIcon = new FlxSprite(FlxG.width - 110, FlxG.height - 110);
    opponentIcon.loadGraphic(Paths.image("soccer/tylerIcon"));
    opponentIcon.scale.set(0.5, 0.5);
    opponentIcon.updateHitbox();
    add(opponentIcon);
    
    opponentNameText.x -= 60;

    if (save.data.soccerHighScore == 0){
        newHighYuh = true;
    }

    resetRound();
}

function update(e) {

    if (controls.BACK) {
        FlxG.sound.music.pitch = 1;
        FlxG.switchState(new ModState("soccer/SoccerModeSelect"));
    }
    
    var isMoving = false;
    
    if (controls.UP) {
        playerHitbox.y -= paddleSpeed * e;
        if (!ballStarted) launchBall();
        isMoving = true;
    }
    if (controls.DOWN) {
        playerHitbox.y += paddleSpeed * e;
        if (!ballStarted) launchBall();
        isMoving = true;
    }
    
    if (isMoving) {
        if (playerSprite.animation.curAnim.name != "run") playerSprite.animation.play("run");
    } else {
        if (playerSprite.animation.curAnim.name != "idle") playerSprite.animation.play("idle");
    }

    playerSprite.x = playerHitbox.x - 14; 
    playerSprite.y = playerHitbox.y - 25;
    tylerSprite.x = tylerHitbox.x - 50;
    tylerSprite.y = tylerHitbox.y - 30;
    ballTex.x = ball.x - 10;
    ballTex.y = ball.y - 10;
    
    ballTex.angle += ball.velocity.x * e * 0.8;


    if (!ballStarted) {
        ball.x = (FlxG.width / 2) - (ball.width / 2);
        ball.y = (FlxG.height / 2) - (ball.height / 2);
        return; 
    }

    // tylers brain
    if (ball.velocity.x > 0) {
        var tylersBellyButton = tylerHitbox.y + (tylerHitbox.height / 2);
        var ballCenter = ball.y + (ball.height / 2);
        var tylerSPEED = paddleSpeed * 0.77;

        if (FlxG.random.bool(2)) tylerSPEED = 0; 

        if (ballCenter < tylersBellyButton - 20) {
            tylerHitbox.y -= tylerSPEED * e;
            tylerSprite.animation.play("up");
        } else if (ballCenter > tylersBellyButton + 20) {
            tylerHitbox.y += tylerSPEED * e;
            tylerSprite.animation.play("down");
        }
    } else {
        if (tylerHitbox.y + (tylerHitbox.height/2) < FlxG.height / 2 - 50) tylerHitbox.y += 100 * e;
        if (tylerHitbox.y + (tylerHitbox.height/2) > FlxG.height / 2 + 50) tylerHitbox.y -= 100 * e;
    }

    if (playerHitbox.y < gameTop) playerHitbox.y = gameTop;
    if (playerHitbox.y > gameBottom - playerHitbox.height) playerHitbox.y = gameBottom - playerHitbox.height;
    if (tylerHitbox.y < gameTop) tylerHitbox.y = gameTop;
    if (tylerHitbox.y > gameBottom - tylerHitbox.height) tylerHitbox.y = gameBottom - tylerHitbox.height;

    if (ball.y < gameTop) {
        ball.y = gameTop;
        ball.velocity.y *= -1;
    }
    if (ball.y > gameBottom - ball.height) {
        ball.y = gameBottom - ball.height;
        ball.velocity.y *= -1;
    }

    if (FlxG.overlap(ball, playerHitbox)) {
        ball.velocity.x = Math.abs(ball.velocity.x) + 20; 
        ball.x = playerHitbox.x + playerHitbox.width + 2;
        
        //spinnnnnnnnny woo woo
        var distanceFromCentahh = ball.getMidpoint().y - playerHitbox.getMidpoint().y;
        ball.velocity.y = distanceFromCentahh * 8;


        
        var ratio = Math.abs(distanceFromCentahh) / ((playerHitbox.height / 2) + (ball.height / 2));
        if (ratio > 1) ratio = 1; // just in case..........
        
        scorePoints += Std.int(5 + (ratio * 45));
        updateScore();

        var ballSound = FlxG.sound.play(Paths.sound("soccer/ball"));
        ballSound.pitch = FlxG.random.float(0.7, 1.2);
        ballSound.volume = 1.55;

        var sound = FlxG.sound.play(Paths.sound("soccer/chars/" + skins[curSkin].name + "_" + FlxG.random.int(1, 5)));
        sound.pitch = FlxG.random.float(0.85, 1.15);
        if (skins[curSkin].name == "Duncan") sound.volume = 1;
        else sound.volume = 1.4;
    }

    if (FlxG.overlap(ball, tylerHitbox)) {
        ball.velocity.x = -Math.abs(ball.velocity.x) - 20; 
        ball.x = tylerHitbox.x - ball.width - 2;
        ball.velocity.y = (ball.getMidpoint().y - tylerHitbox.getMidpoint().y) * 8;

        var ballSound = FlxG.sound.play(Paths.sound("soccer/ball"));
        ballSound.pitch = FlxG.random.float(0.8, 1.2);
        ballSound.volume = 1.4;

        var sound = FlxG.sound.play(Paths.sound("soccer/chars/Tyler_" + FlxG.random.int(1, 5)));
        sound.pitch = FlxG.random.float(0.9, 1.1);
        sound.volume = 1.3;
    }

    // when tiler fuck you up
    if (ball.x < -50) {
        tylerScore++;
        tylerSprite.animation.play("win");
        

        var missDist = Math.abs(ball.getMidpoint().y - playerHitbox.getMidpoint().y);
        
        var yaFuckedUpChief = 10;
        
        if (missDist > 50) {
            yaFuckedUpChief += Std.int((missDist - 50) * 0.25);
        }
        
        if (yaFuckedUpChief > 100) yaFuckedUpChief = 100;
        //just in case part 2

        scorePoints -= yaFuckedUpChief;
        
        updateScore();
        resetRound();
    }
    
    // when you destroy dat little fuqiun rascale.
    if (ball.x > FlxG.width + 50) {
        playerScore++; 
        tylerSprite.animation.play("lose");
        
        scorePoints += 100;
        
        updateScore();
        resetRound();
    }
}

function resetRound() {
    ballStarted = false;
    ball.velocity.set(0, 0);
    ball.x = (FlxG.width / 2) - (ball.width / 2);
    ball.y = (FlxG.height / 2) - (ball.height / 2);
    playerHitbox.y = FlxG.height / 2 - 40;
    tylerHitbox.y = FlxG.height / 2 - 30;
    scoreText.text = playerScore + " - " + tylerScore + "\n(Move to Start)";
}

function launchBall() {
    ballStarted = true;
    scoreText.text = playerScore + " - " + tylerScore;
    
    ball.velocity.set(ballSpeed * (FlxG.random.bool(50) ? 1 : -1), FlxG.random.int(-200, 200));
}

function updateScore() {
    if (scorePoints > save.data.soccerHighScore) {
        save.data.soccerHighScore = scorePoints;
        highScoreText.text = "High Score: " + formatScore(scorePoints);
        save.flush();

        if (newHighYuh == false){
            newHighYuh = true;
            congratsOnNewHighBro();
        }
    }
    //music speed with points, haha
    FlxG.sound.music.pitch = basePitch + (scorePoints / 50000);

    if (playerScore > save.data.soccerMostWins) {
        save.data.soccerMostWins = playerScore;
        mostWinsText.text = "Most Wins: " + formatScore(playerScore);
        save.flush();
    }

    scoreText.text = playerScore + " - " + tylerScore;
    pointsText.text = "Score: " + formatScore(scorePoints);
}


function formatScore(score:Int):String {
	var scoreStr = Std.string(score);
	var len = scoreStr.length;

	if (len < 4) {
		return scoreStr;
	}

	var result = "";
	for (i in 0...len) {
		var reverseIndex = len - 1 - i;

		result += scoreStr.charAt(i);

		if (reverseIndex > 0 && reverseIndex % 3 == 0) {
			result += ",";
		}
	}

	return result;
}

function congratsOnNewHighBro(){
    var yaySound = FlxG.sound.play(Paths.sound("soccer/highscore"));
    yaySound.volume = 1.7;

    FlxTween.tween(highScoreIcon, {y: FlxG.height - 250}, 0.2, {ease: FlxEase.circOut});
    FlxTween.tween(newHighScoreYay, {y: FlxG.height - 250 +170}, 0.2, {ease: FlxEase.circOut});

    new FlxTimer().start(2, function(tmr:FlxTimer) {
        FlxTween.tween(highScoreIcon, {y: FlxG.height}, 0.4, {ease: FlxEase.circIn});
        FlxTween.tween(newHighScoreYay, {y: FlxG.height}, 0.2, {ease: FlxEase.circIn});
    });
}