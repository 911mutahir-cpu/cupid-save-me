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

  saver = { img = love.graphics.newImage("sprites/saver.png"), quads = {}, fps = 8, time = 0 }
  saver.img:setFilter("nearest", "nearest")
  for i = 0, 1 do
    saver.quads[i + 1] = love.graphics.newQuad(i * 32, 0, 32, 32, saver.img)
  end
  saver.time = 0;



  saver.x = 0;
  saver.y = 0;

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


function love.keypressed(key)
  -- print(key)

  if key == 'right' and saver.time <= 0 then
    saver.x = saver.x + 77.5
  end
  if key == 'left' and saver.time <= 0 then
    saver.x = saver.x - 77.5
  end
  if key == 'up' and saver.time <= 0 then
    saver.y = saver.y - 77.5
  end
  if key == 'down' and saver.time <= 0 then
    saver.y = saver.y + 77.5
  end
  if key == 'space' and saver.time <= 0 then
    saver.time = 5
  end
end

function callfire(y,x)
  frame = math.floor(fire.time * fire.fps) % #fire.quads + 1
  love.graphics.setColor(1,1,1,0.7)
  love.graphics.draw(fire.image, fire.quads[frame], x*78 +15, y*78 - 10, 0, 3, 3)
  love.graphics.setColor(1,1,1,1)
end


function love.update(dt)
  fire.time = fire.time + dt
  saver.time = saver.time - 10*dt

end




function love.draw()
  love.graphics.draw(backdrop,0,0,0,19.4,19.4)
  for i = 0,16 do
    if grid[i].isdestroyed ~= 1 then
      gethouse(grid[i].y,grid[i].x)
      if grid[i].isonfire == 1 then
        callfire(grid.x,grid.y)
      end
      

    end
  end
-- in love.draw():
-- local frame = math.floor(saver.time * saver.fps) % #saver.quads + 1
  frame = 1
  if saver.time > 0 then
    frame= 2
  end

  love.graphics.draw(saver.img, saver.quads[frame], saver.x, saver.y, 0, 4.3, 4.3)


end

