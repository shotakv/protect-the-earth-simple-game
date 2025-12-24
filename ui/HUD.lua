HUD = {}

function HUD:draw(hp)
    love.graphics.print("HP: "..hp, 10,10)
    love.graphics.print("Score: "..Resources.score, 10,30)
    love.graphics.print("Highscore: "..Resources.highscore, 10,50)
        love.graphics.print("PRESS M to MUTE Music and N to play next!", 10,70)

end

function HUD:drawGameOver()
    love.graphics.printf("GAME OVER", 0, 250, 900, "center")
    love.graphics.printf("Press R to Restart", 0, 280, 900, "center")
end

return HUD
