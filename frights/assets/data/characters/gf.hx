function onEvent(e:Event) {
    if (e.event.name == 'Camera Movement') {
        playAnim(e.event.params[0] ? 'turn-bf' : 'turn-opp', true);
        idleSuffix = e.event.params[0] ? '-bf' : '';
    }
}