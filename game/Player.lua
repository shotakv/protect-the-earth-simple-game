local img = love.graphics.newImage("assets/images/player.png")
local flameImg = love.graphics.newImage("assets/images/jet_flame.png")
local flameFrameWidth = 64    
local flameFrameHeight = 64   
local flameFrameCount = flameImg:getWidth() / flameFrameWidth

Player = {}
Player.__index = Player

function Player:new(x,y)
    self.flameFrame = 1
    self.flameTimer = 0
    self.flameSpeed = 0.07

    return setmetatable({
        x=x, y=y,
        speed=200,
        cooldown=0
    }, Player)
end

function Player:update(dt)
    if love.keyboard.isDown("w") then self.y = self.y - self.speed*dt end
    if love.keyboard.isDown("s") then self.y = self.y + self.speed*dt end
    if love.keyboard.isDown("a") then self.x = self.x - self.speed*dt end
    if love.keyboard.isDown("d") then self.x = self.x + self.speed*dt end

    self.flameTimer = self.flameTimer + dt
    if self.flameTimer >= self.flameSpeed then
        self.flameTimer = 0
        self.flameFrame = self.flameFrame + 1
        if self.flameFrame > flameFrameCount then
            self.flameFrame = 1
        end
    end


    self.cooldown = math.max(0, self.cooldown - dt)
end

function Player:draw()
    local scale = 0.08
    local mx, my = love.mouse.getPosition()
    local angle = math.atan2(my - self.y, mx - self.x) + math.pi/2

    love.graphics.draw(
        img,
        self.x,
        self.y,
        angle,
        scale,      
        scale,      
        img:getWidth()/2,
        img:getHeight()/2
    )
end




return Player
