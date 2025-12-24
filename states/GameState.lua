Enemy = require("game.Enemy")
Player = require("game.Player")
Projectile = require("game.Projectile")
Resources = require("game.ResourceManager")
HUD = require("ui.HUD")

GameState = {
    enemies = {},
    projectiles = {},
    spawnTimer = 0,
    baseHP = 100,
    gameOver = false
}

function GameState:load()
    self.background = love.graphics.newImage("assets/images/background.png")
    self.enemies = {}
    self.projectiles = {}
    self.player = Player:new(450, 300)
    self.spawnTimer = 0
    self.baseHP = 100
    self.gameOver = false
    Resources:load()
end

function GameState:update(dt)
    if self.gameOver then return end

    self.spawnTimer = self.spawnTimer + dt
    if self.spawnTimer > 1.5 then
        table.insert(self.enemies, Enemy:new(0, math.random(80,520)))
        self.spawnTimer = 0
    end

    self.player:update(dt)

    for _, e in ipairs(self.enemies) do
        e:update(dt)
        if e.x > love.graphics.getWidth() then
            e.dead = true
            self.baseHP = self.baseHP - 25
        end
    end

    for _, p in ipairs(self.projectiles) do
        p:update(dt, self.enemies)
    end

    for i = #self.enemies, 1, -1 do
        if self.enemies[i].dead then
            Resources.score = Resources.score + 10
            table.remove(self.enemies, i)
        end
    end

    for i = #self.projectiles, 1, -1 do
        if self.projectiles[i].dead then
            table.remove(self.projectiles, i)
        end
    end

    if self.baseHP <= 0 then
        self.gameOver = true
        Resources:save()
    end
end

function GameState:draw()
    love.graphics.draw(self.background, 0, 0)
    for _, e in ipairs(self.enemies) do e:draw() end
    for _, p in ipairs(self.projectiles) do p:draw() end
    self.player:draw()
    HUD:draw(self.baseHP)

    if self.gameOver then
        HUD:drawGameOver()
    end
end

function GameState:mousepressed(x, y, button)
    if button == 1 and self.player.cooldown <= 0 and not self.gameOver then
        local dx = x - self.player.x
        local dy = y - self.player.y
        local len = math.sqrt(dx*dx + dy*dy)
        dx, dy = dx/len, dy/len

        table.insert(self.projectiles,
            Projectile:new(self.player.x, self.player.y, dx, dy))
        self.player.cooldown = 0.15
    end
end

function GameState:keypressed(key)
    if key == "r" and self.gameOver then
        self:load()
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
        if currentMusic == music1 then
            currentMusic = music2
        else
            currentMusic = music1
        end

        if musicOn then
            currentMusic:play()
        end
end

end

return GameState
