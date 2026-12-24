function onSongStart()

    if loadedSongName == 'begin' or loadedSongName == 'main-menu' or loadedSongName == 'shop'
    or loadedSongName == 'options' or loadedSongName == 'gacha' or loadedSongName == 'credits' then
        menuSong = true
    end

    if not menuSong then -- normal song

        if loadedSongName ~= 'arena' then -- if not battleground
            team = string.upper(getVar('fighterName'))..' & '..string.upper(getDataFromSave('TH2L', 'singer'))

            changeDiscordPresence(string.upper(loadedSongName), team, '', false, getVar('stageName'))

        else
            team = string.upper(getVar('fighterName'))..' & '..string.upper(getVar('fighter2Name'))

            changeDiscordPresence('ERAZOR BATTLEGROUND', 'ROUND: '..getVar('arenaWave'), '', false, loadedSongName)
        end

        


    else -- menu

        changeDiscordPresence(string.upper(loadedSongName), 'In the Menus', '', false, loadedSongName)
    end

end

function arenaCrush()
    changeDiscordPresence('ERAZOR BATTLEGROUND', 'ROUND: '..getVar('arenaWave'), '', false, loadedSongName)
end