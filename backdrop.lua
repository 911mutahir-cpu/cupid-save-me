
local backdrop = love.graphics.newImage("sprites/backdrop.png")
backdrop:setFilter("nearest", "nearest")
function setback()

  function  love.draw()
      love.graphics.draw(backdrop, 0, 0, 0, 18.8, 18.8)
      -- love.graphics.circle("fill", 0, 0, 100)
  end

end
