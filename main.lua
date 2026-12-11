-- require("backdrop")
-- require("GetHouse")
function love.load()
  house = love.graphics.newImage("sprites/house.png")
  house:setFilter("nearest", "nearest")

  backdrop = love.graphics.newImage("sprites/backdrop.png")
  backdrop:setFilter("nearest", "nearest")

  fire = { image = love.graphics.newImage("sprites/fire.png"), quads = {}, fps = 4, time = 0 }
  fire.image:setFilter("nearest", "nearest")
  for i = 0, 3 do
    fire.quads[i + 1] = love.graphics.newQuad(i * 16, 0, 16, 16, fire.image)
  end
  math.randomseed(os.time());

  grid = {}
  isp = {}

  for i = 0,16 do

    grid[i] = {}
    grid[i].x = math.random(0,7)
    grid[i].y = math.random(0,7)
    while isp[grid[i]] == 1 do
      grid[i].x = math.random(0,7)
      grid[i].y = math.random(0,7)
    end
    isp[grid[i]] = 1;
  end




end


function gethouse(y,x)
  -- function  love.draw()
      love.graphics.draw(house, x * 78, y*78, 0, 0.5, 0.5)
      -- love.graphics.circle("fill", 0, 0, 100)
  -- end
end
function callfire(y,x)
  frame = math.floor(fire.time * fire.fps) % #fire.quads + 1
  love.graphics.setColor(1,1,1,0.7)
  love.graphics.draw(fire.image, fire.quads[frame], x*78 +15, y*78 - 10, 0, 3, 3)
  love.graphics.setColor(1,1,1,1)
end

-- local house = love.graphics.newImage("sprites/house.png")
-- house:setFilter("nearest", "nearest") -- keeps the pixels sharp when the image is scaled

-- in love.draw():
-- love.graphics.draw(house, 100, 100, 0, 4, 4) -- x, y, rotation, scale x, scale y


function love.update(dt)
  fire.time = fire.time + dt

end



function love.draw()
  love.graphics.draw(backdrop,0,0,0,19.4,19.4)
  for i = 0,16 do
    gethouse(grid[i].y,grid[i].x)
  end

end

