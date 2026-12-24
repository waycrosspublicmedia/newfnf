import winapi.WindowsCPP;
import lime.app.Application;

var textosgameover:Array = ["PAPAPAPAPAPAPAPAPPA PAPEADO", "JAJA SE MAMO XD.-.", "EL PANITA PERMATRAGO Y ASI ASI", "SE MURIO EL MAS CAPITO Y ASI EL CHISTE ES DE QUE", "IMAGINATE QUE ESTAMOS EN UN BOSQUE...", "BF SMECK MA BALLS Y ASI", "HOLA DIANITA PERDONA LA HORA", "ADRIANA", "EL PEPE", "POTAXIO :v", "ETE SECH", "ESO TILIN", "HMMMMM", "GENERAL ANTONIO KUN SIGUE PROYECTANDOTE Y ASI", "XOXO", "COLOMBIA GANA EL MUNDIAL", "NENE MALOOOO", "ETE POTAXIO EL ESO TILIN", "SE MURIO MI PAPA, ESTOY AQUI PARA CONSOLARTE, TENGO NOVIO Y YO PAPA SE ACABO", "SALTE", "BADBUNY YEH YEH YO ME FUI PAL AEROPUELTO Y ME SUBI EN UN ABION", "CEDRIC PANITA HOLA PANITA", "MIA PANITA HOLA PANITA", "GATIX TE ODIO", "SAS TE ODIO", "PEPY TE AMO", "CHRIS TE ODIO", "HOLA PANITA LUKI", "HOLA PANITA", "HOLA", "PANITA", "LLEVO UN TIEMPO METIENDOME EL DEDO Y NO LE E DICHO A NADIE - YEYOJUAN", "SOY MUY GAY Y ME ENCANTA EL PENE - GATIX", "UNA VES ME RIZZIE A 20 TIPAS EN UN DIA XD._. - TELMEXCEDRIC", "HOLA - PEPPY", "EN MEMORIA DE EL GENERAL JORGE URRADIO GUTIERRES (FUE MI PENE)", "HOLA SOY MISERICORDIO Y ESO - MISERICORDIA Y ESO"];

function onCreatePost(){
    //FlxG.width = 1370;
    //FlxG.camera.setSize(1437, FlxG.height);
    //FlxG.camera.x = -45;
    Application.current.window.title = "Rotoploings: The Mod! - Road to 200 horas / "+songName;
}

function onUpdate(){
    WindowsCPP.setWindowTextColor(game.dad.healthColorArray[0], game.dad.healthColorArray[1], game.dad.healthColorArray[2]);
}

function onDestroy(){
    Application.current.window.title = "Rotoploings: The Mod! - Road to 200 horas";
    WindowsCPP.setWindowTextColor(255, 255, 255);
}

function onGameOver(){
    Application.current.window.title = "Rotoploings: The Mod! - Road to 200 horas / "+textosgameover[FlxG.random.int(0, textosgameover.length)];
}