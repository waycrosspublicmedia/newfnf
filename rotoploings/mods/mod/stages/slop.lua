function onCreatePost()
    if not middlescroll then
        setPropertyFromGroup('playerStrums', 0, 'x', defaultPlayerStrumX0 - 330);
        setPropertyFromGroup('playerStrums', 1, 'x', defaultPlayerStrumX1 - 320);
        setPropertyFromGroup('playerStrums', 2, 'x', defaultPlayerStrumX2 - 310);
        setPropertyFromGroup('playerStrums', 3, 'x', defaultPlayerStrumX3 - 300);

        setPropertyFromGroup('opponentStrums', 0, 'x', -9999);
        setPropertyFromGroup('opponentStrums', 1, 'x', -9999);
        setPropertyFromGroup('opponentStrums', 2, 'x', -9999);
        setPropertyFromGroup('opponentStrums', 3, 'x', -9999);
    end
end