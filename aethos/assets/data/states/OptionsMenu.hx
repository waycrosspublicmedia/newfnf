import funkin.backend.utils.DiscordUtil;

import funkin.options.OptionsMenu;
import funkin.options.TreeMenuScreen;
import funkin.options.TreeMenu.ITreeOption;

import funkin.options.type.Checkbox;
import funkin.options.type.SliderOption;
import funkin.options.type.Separator;
import funkin.options.type.TextOption;

import funkin.options.categories.GameplayOptions;

function create() {
    DiscordUtil.call("onMenuLoaded", ["Options Menu"]);

    if (isDay) playMenuMusic('options');
    else playMenuMusic('optionsnight');
}

function postCreate() {
    bg.loadGraphic(Paths.image('menus/options/bg'));
    bg.setGraphicSize(Std.int(bg.width * 0.7));
    bg.screenCenter();
}

var lastMenu = null;
function update(elapsed:Float) {
    if (tree == null || treeLength <= 0) return;
    var curMenu = tree[treeLength - 1];
    if (curMenu == null) return;

    if (curMenu != lastMenu) {
        lastMenu = curMenu;
        if (curMenu.name == 'Options Menu') return;
        
        for (menuItems in curMenu.members) {
            if (Std.isOfType(menuItems, Checkbox) || Std.isOfType(menuItems, SliderOption) || Std.isOfType(menuItems, Separator) || Std.isOfType(menuItems, TextOption)) {
                
            }
        }
    }
}
