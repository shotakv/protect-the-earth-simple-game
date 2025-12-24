Particle = {}
Particle.__index = Particle

function Particle:new(x, y)
    return setmetatable({
        x = x,
        y = y,
        life = 1
    }, Particle)
end

function Particle:update(dt)
    self.life = self.life - dt
end
