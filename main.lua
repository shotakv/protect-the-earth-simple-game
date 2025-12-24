MenuState = require("states.MenuState")
GameState = require("states.GameState")

music1 = nil
music2 = nil
currentMusic = nil
musicOn = true

local state

function love.load()
    music1 = love.audio.newSource("assets/sounds/sound_1.mp3", "stream")
    music2 = love.audio.newSource("assets/sounds/sound_2.mp3", "stream")
    music1:setLooping(true)
    music2:setLooping(true)

    currentMusic = music1
    currentMusic:play()
    state = MenuState
    state:load()
    love.window.setMode(960, 540)
end

function love.update(dt)
    state:update(dt)
end

function love.draw()
    state:draw()
end

function love.keypressed(key)
    if state.keypressed then
        state:keypressed(key)
    end
end

function love.mousepressed(x, y, button)
    if state.mousepressed then
        state:mousepressed(x, y, button)
    end
end

function switchState(newState)
    state = newState
    state:load()
end
