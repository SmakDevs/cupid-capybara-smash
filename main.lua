-- Main Menu
gameState = "menu"
-- Currency
local totalCoins = 0
local rewadAdded = false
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
  chadbara = love.graphics.newImage("Sprites/Chad bara.png")
  sillybara = love.graphics.newImage("Sprites/capybara sily.png")
  realbara = love.graphics.newImage("Sprites/real bara.png")
  capylives = love.graphics.newImage("Sprites/Capycoins.png")
  smallfont = love.graphics.newFont("PressStart2P-Regular.ttf", 20)
  bigfont = love.graphics.newFont("PressStart2P-Regular.ttf", 56)
  smallfont1 = love.graphics.newFont("PressStart2P-Regular.ttf", 12)
end

function love.draw() -------------------------------------------
  -- Menu
  if gameState == "menu" then
    love.graphics.clear(0.1,0.1,0.1)
    love.graphics.setColor(1,0.85,0.4)
    love.graphics.setFont(bigfont)
    love.graphics.printf("CAPYBARA SMASH",0,130,800,"center")
    love.graphics.setColor(1,1,1)
    love.graphics.setFont(smallfont)
    love.graphics.printf("PLAY",0,300,800,"center")
    love.graphics.printf("SHOP",0,400,800,"center")
    love.graphics.setFont(smallfont1)
    love.graphics.printf("COINS:"..totalCoins,0,30,800,"center")
    return
  end
  -- Shop
  if gameState == "shop" then
    love.graphics.clear(0.1,0.1,0.1)
    love.graphics.setColor(1,0.85,0.4)
    love.graphics.setFont(bigfont)
    love.graphics.printf("SHOP",0,80,800,"center")
    love.graphics.setColor(1,1,1)
    love.graphics.setFont(smallfont)
    love.graphics.printf("COINS: "..totalCoins,0,160,800,"center")
    love.graphics.printf("BACK",0,520,800,"center")
    return
  end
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
  love.graphics.setFont(smallfont1)
  love.graphics.print("SCORE: "..math.floor(score),20,20,0,2,2)
  local coinScale = 60 / capylives:getWidth()
  for i = 1, lives do
    love.graphics.draw(capylives,620 + (i-1)*50,-10,0,coinScale,coinScale)
  end
  -- Game Over
  if gameover then
    love.graphics.setColor(0,0,0,0.7)
    love.graphics.rectangle("fill",0,0,800,600)
    love.graphics.setColor(1,1,1)
    love.graphics.setFont(bigfont)
    love.graphics.printf("GAME OVER",0,230,800,"center")
    love.graphics.setFont(smallfont)
    love.graphics.printf("Final Score: "..score,0,320,800,"center")
    love.graphics.printf("Press R to Rety",0,400,800,"center")
    love.graphics.printf("Press M to Retrun to Menu",0,470,800,"center")
  end
end

function love.update(dt) ----------------------------------------
  -- Gameplay
  if gameState ~= "playing" then
    return
  end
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
      -- Game Over
      if lives <= 0 then
        lives = 0
        gameover = true
        if not rewadAdded then
          totalCoins = totalCoins + math.floor(score/10)
          rewadAdded = true
        end
      end
    end
  end
end

function love.keypressed(key)
  -- Retry
  if gameover and key == "r" then
    score = 0
    lives = 3
    gameover = false
    capybaraVisible = false
    spawnTimer = 0
    visibleTimer = 0
    rewadAdded = false
  end
  -- Return to Menu
  if gameState == "playing" and key == "m" then
    gameState = "menu"
    capybaraVisible = false
    spawnTimer = 0
    visibleTimer = 0
    return
  end
end

function love.mousepressed(x, y, button) -------------------------
  -- Menu
  if gameState == "menu" then
    if button == 1 then
      if x >= 300 and x <= 500 and y >= 290 and y <= 350 then
        gameState = "playing"
        gameover = false
        score = 0
        lives = 3
        spawnTimer = 0
        capybaraVisible = false
        rewadAdded = false
      elseif x >= 300 and x <= 500 and y >= 390 and y <= 450 then
        gameState = "shop"
      end
    end
    return
  end
  -- Shop
  if gameState == "shop" then
    if button == 1 then
      if x >= 300 and x <= 500 and y >= 500 and y <= 560 then
        gameState = "menu"
      end
    end
    return
  end
  -- Capybara Smash
  if gameState == "playing" and button == 1 and capybaraVisible then
    local scale = 180 / capybara:getWidth()
    local capyX = holes[currentHole].x - capybara:getWidth()*scale/2
    local capyY = holes[currentHole].y - capybara:getHeight()*scale*0.85
    local capyW = capybara:getWidth()*scale
    local capyH = capybara:getHeight()*scale

    if x >= capyX and x <= capyX + capyW and y >= capyY and y <= capyY + capyH then
      score = score + 1
      capybaraVisible = false
      spawnTimer = 0
    end
  end
end
