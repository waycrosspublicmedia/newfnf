function postUpdate(elapsed){
    for(i in 0...cpuStrums.length) {
        if (cpuStrums.members[i].animation.curAnim.name == "confirm") {
          switch(i) {
            case 0:
                cpuStrums.members[i].offset.set(57, 61);
            case 1:
                cpuStrums.members[i].offset.set(60, 52);
            case 2:
                cpuStrums.members[i].offset.set(60, 64);
            case 3:
                cpuStrums.members[i].offset.set(45, 55);
           }
        }
    }
}