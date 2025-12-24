local img = love.graphics.newImage("assets/images/enemy.png")

Enemy = {}
Enemy.__index = Enemy

function Enemy:new(x,y)
    return setmetatable({
        x=x, y=y,
        hp=50,
        speed=200,
        dead=false,
        hitRadius = 14
    }, Enemy)
end

function Enemy:update(dt)
    if self.hp <= 50 then
        self.speed = 250 
    end
    self.x = self.x + self.speed * dt
end

function Enemy:draw()
    local scale = 0.1

    love.graphics.draw(
        img,
        self.x + 10,
        self.y + 10,
        0,
        scale,
        scale,
        img:getWidth() / 2,
        img:getHeight() / 2
    )
end


return Enemy
