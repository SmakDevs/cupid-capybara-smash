-- Score & lives
local score = 0
local lives = 3
local gameover = false
-- Holes
local holes = {
  {x = 151, y = 248},
  {x = 405, y = 248},
  {x = 653, y = 248},
  {x = 149, y = 446},
  {x = 418, y = 443},
  {x = 664, y = 438}
}
local currentHole = 1
local spawnTimer = 0
local spawnDelay = 1
local capybaraVisible = false
local visibleTimer = 0

function love.load() --------------------------------------------
  love.window.setMode(800, 600)
  background = love.graphics.newImage("Sprites/capybara background.png")
  capybara = love.graphics.newImage("Sprites/capybara.png")
  capylives = love.graphics.newImage("Sprites/Capycoins.png")
end

function love.draw()
  -- Background
  love.graphics.draw(background,0,0,0,0.5,0.5)
  -- Capybara
  if capybaraVisible then
    local scale = 180 / capybara:getWidth()
    love.graphics.draw(
      capybara,
      holes[currentHole].x,
      holes[currentHole].y,
      0,
      scale,
      scale,
      capybara:getWidth()/2,
      capybara:getHeight()*0.85
    )
  end
  -- Score & Lives
  love.graphics.setColor(1,1,1)
  love.graphics.print("SCORE: "..math.floor(score),20,20,0,2,2)
  local coinScale = 40 / capylives:getWidth()
  for i = 1, lives do
    love.graphics.draw(capylives,620 + (i-1)*50,15,0,coinScale,coinScale)
  end
end

function love.update(dt) ----------------------------------------
  -- Gameover
  if gameover then
    return
  end
  -- Capybara Visiblity and Score
  if not capybaraVisible then
    spawnTimer = spawnTimer + dt
    if spawnTimer >= spawnDelay then
      currentHole = love.math.random(1,#holes)
      capybaraVisible = true
      visibleTimer = 0
    end
  else
    visibleTimer = visibleTimer + dt
    if visibleTimer >= 1.5 then
      capybaraVisible = false
      spawnTimer = 0
      lives = lives - 1
      if lives <= 0 then
        lves = 0
        gameover = true
      end
    end
  end
end

function love.mousepressed(x, y, button) -------------------------
  if button == 1 and capybaraVisible then
    local scale = 180 / capybara:getWidth()
    local capyX = holes[currentHole].x - capybara:getWidth()*scale/2
    local capyY = holes[currentHole].y - capybara:getHeight()*scale/2
    local capyW = capybara:getWidth()*scale
    local capyH = capybara:getHeight()*scale
    if x >= capyX and x <= capyX + capyW and y >= capyY and y <= capyY + capyH then
      score = scale + 1
      capybaraVisible = false
      spawnTimer = 0
    end
  end
end
