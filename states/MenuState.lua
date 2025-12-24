MenuState = {}

function MenuState:load() end
function MenuState:update(dt) end

function MenuState:draw()
    love.graphics.setColor(1,1,1)
    love.graphics.printf("PROTECT THE EARTH!!!!!", 0, 220, love.graphics.getWidth(), "center")
    love.graphics.printf("Press ENTER to Start", 0, 260, love.graphics.getWidth(), "center")

    love.graphics.printf("WASD to move around and Left Click to shoot!", 0, 400, love.graphics.getWidth(), "center")
    love.graphics.printf("Press M to toggle music and N to play next!", 0, 440, love.graphics.getWidth(), "center")

end

function MenuState:keypressed(key)
    if key == "return" then
        switchState(GameState)
    end
    if key == "m" then
        if musicOn then
            currentMusic:pause()
            musicOn = false
        else
            currentMusic:play()
            musicOn = true
        end
    end

    if key == "n" then
        currentMusic:pause()
        if currentMusic == music1 then currentMusic = music2 else currentMusic = music1 end
        if musicOn then currentMusic:play() end
    end
end

return MenuState
