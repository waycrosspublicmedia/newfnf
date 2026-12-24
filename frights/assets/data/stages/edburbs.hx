import openfl.display.BlendMode;

importScript('data/scripts/dropshadow-effect');

function postCreate() {
    camZooming = true;
    for (a in [boyfriend, dad]){
        var dropShadow = getDropShadow(a);

	    dropShadow.setAdjustColor(-40, -15, 5, -10); // brightness, hue, contrast, saturation
	    dropShadow.color = 0xFF30396E; // the color for your drop shadow
	    dropShadow.angle = 90; // the angle for your drop shadow
	    dropShadow.distance = 10; // the distance for your drop shadow
	    dropShadow.set_strength(1);
    }
}