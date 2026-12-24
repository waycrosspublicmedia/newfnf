public var usernames = [
    'Vechett',
    'LochTheDoorsYT',
    'keaawesone2',
    'wiretapsaki',
    'CaptainFinnster',
    'shaguhsterluhmau',
    'Manimo17742',
    'TheAverageChildd',
    'interactivemariogamer1',
    'tuffahhmangophonk67',
    'theprestonfan123',
    'Nekit_ryb',
    'hemorrhoidlegend',
    'zjdjdkf',
    'wrptoonz',
    'Kobalts19',
    'marvelheroeslover200',
    'urethrapounder584'
];

public var messages = [
    '###############',
    'bro why u killin me mane!',
    'Ow who Smelt my Pennies',
    'It\'s just that shrimple!',
    'who wants free robux',
    'DlDDY',
    'This game kinda easy',
    'So not halal mode',
    'El cringe',
    'this game is kinda boring',
    'eggs for barg',
    '/e dacne',
    '/e fere',
    ';admib me',
];
var lastSender:String = '';
public function sendRandomChatMessage(){
    makeChatVisible();
    var selectedMessage = messages[FlxG.random.int(0, messages.length-1)];
    var selectedUsername = FlxG.random.int(0, usernames.length-1);
    selectedUsername = usernames[selectedUsername];
    sendMessage(selectedMessage, selectedUsername, FlxG.random.color());
    usernames.remove(selectedUsername);
    messages.remove(selectedMessage);
    lastSender = selectedUsername;
}

function update() {
    if (StringTools.startsWith(lastMsg, 'shut') && lastSender != '') {
        new FlxTimer().start(FlxG.random.float(0.5, 2), function(tmr:FlxTimer) {
            sendMessage('shut the fuck up', lastSender, FlxColor.RED, false);
            lastMsg = '';
        });
        lastMsg = '';
    }
}