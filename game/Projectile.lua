Projectile = {}
Projectile.__index = Projectile

function Projectile:new(x, y, dx, dy)
    return setmetatable({
        x = x,
        y = y,
        dx = dx,
        dy = dy,
        speed = 600,
        radius = 4,
        dead = false
    }, Projectile)
end

function Projectile:update(dt, enemies)
    local nextX = self.x + self.dx * self.speed * dt
    local nextY = self.y + self.dy * self.speed * dt

    for _, e in ipairs(enemies) do
        local ex = e.x + 10
        local ey = e.y + 10
        local dist = ((nextX - ex)^2 + (nextY - ey)^2)^0.5

        if dist < self.radius + e.hitRadius then
            e.hp = e.hp - 25
            self.dead = true
            if e.hp <= 0 then
                e.dead = true
            end
            return
        end
    end

    self.x = nextX
    self.y = nextY
end

function Projectile:draw()
    love.graphics.circle("fill", self.x, self.y, self.radius)
end

return Projectile
