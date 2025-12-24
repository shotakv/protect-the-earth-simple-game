Resources = {
    score = 0,
    highscore = 0
}

function Resources:load()
    self.score = 0
    if love.filesystem.getInfo("highscore.txt") then
        self.highscore = tonumber(love.filesystem.read("highscore.txt")) or 0
    end
end

function Resources:save()
    if self.score > self.highscore then
        self.highscore = self.score
        love.filesystem.write("highscore.txt", tostring(self.highscore))
    end
end

return Resources
