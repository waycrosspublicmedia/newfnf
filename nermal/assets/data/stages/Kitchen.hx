

function postCreate() {
	potassets.addAnim('idle', 'pot0');
	potassets.addAnim('sludge', 'groundSludge');
	potassets.addAnim('fallen', 'potFallen');
	potassets.playAnim('idle');

	door.addAnim('open', 'door', 24, false);
	door.playAnim('open');
	door.stopAnim();
}


