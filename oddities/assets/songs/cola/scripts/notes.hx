function postUpdate(elapsed){
    for(i in 0...cpuStrums.length) {
        if (cpuStrums.members[i].animation.curAnim.name == "confirm") {
          switch(i) {
            case 0:
                cpuStrums.members[i].offset.set(58, 67);
            case 1:
                cpuStrums.members[i].offset.set(69, 77);
            case 2:
                cpuStrums.members[i].offset.set(68, 64);
            case 3:
                cpuStrums.members[i].offset.set(57, 50);
           }
        }
    }
}