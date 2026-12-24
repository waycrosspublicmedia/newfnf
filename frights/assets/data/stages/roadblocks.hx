import flixel.addons.display.FlxBackdrop;

function postCreate() {
    windows.blend = 0;

    var clouds = new FlxBackdrop(Paths.image('stages/roadblocks/clouds'), FlxAxes.X);
    clouds.scrollFactor.set(0.65, 0.65);
    clouds.velocity.x = 30;
    insert(members.indexOf(backdrop), clouds);

    for (a in [backdrop, sky]) a.x -= 130;
}