-- Main Menu
gameState = "intro"
-- Intro
local introTimer = 0
local currentPanel = 1
local introDuration = 4
local panels = {}
-- Currency
local totalCoins = 0
local rewadAdded = false
-- Shop Items
local shopitems = {}
local equippedskin = 1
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
  bigfont = love.graphics.newFont("PressStart2P-Regular.ttf", 50)
  smallfont1 = love.graphics.newFont("PressStart2P-Regular.ttf", 12)
  -- Audios
  smash = love.audio.newSource("sfx/smash.wav", "static")
  hurt = love.audio.newSource("sfx/hurt.wav", "static")
  play = love.audio.newSource("sfx/select.wav", "static")
  purchase = love.audio.newSource("sfx/purchase.mp3", "static")
  backgroundmusic = love.audio.newSource("sfx/backgroundmusic.mp3", "stream")
  backgroundmusic:setLooping(true)
  backgroundmusic:setVolume(0.4)
  backgroundmusic:play()
  -- Intro
  Panel1 = love.graphics.newImage("Panels/Panel 1.png")
  Panel2 = love.graphics.newImage("Panels/Panel 2.png")
  Panel3 = love.graphics.newImage("Panels/Panel 3.png")
  Panel4 = love.graphics.newImage("Panels/Panel 4.png")
  Panel5 = love.graphics.newImage("Panels/Panel 5.png")
  panels = {
    Panel1,
    Panel2,
    Panel3,
    Panel4,
    Panel5
  }
  -- Capybara Skins
  shopitems = {
    {name = "CAPYBARA",image = capybara,price = 0,purchased = true},
    {name = "CHAD BARA",image = chadbara,price = 10,purchased = false},
    {name = "SILLY BARA",image = sillybara,price = 20,purchased = false},
    {name = "REAL BARA",image = realbara,price = 30,purchased = false}
  }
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
    love.graphics.setColor(1,0.85,0)
    love.graphics.printf("COINS:"..totalCoins,0,30,800,"center")
    return
  end
  -- Shop
  if gameState == "shop" then
    love.graphics.clear(0.1,0.1,0.1)
    love.graphics.setColor(1,0.85,0.4)
    love.graphics.setFont(bigfont)
    love.graphics.printf("SHOP",0,80,800,"center")
    love.graphics.setColor(1,0.85,0)
    love.graphics.setFont(smallfont)
    love.graphics.printf("COINS: "..totalCoins,-300,80,800,"center")
    local positions = {
      {x = 220, y = 215},
      {x = 580, y = 215},
      {x = 220, y = 375},
      {x = 580, y = 375}
    }
    for i, item in ipairs(shopitems) do
      local x = positions[i].x
      local y = positions[i].y
      love.graphics.setColor(0.2,0.2,0.2)
      love.graphics.rectangle("fill",x-130,y-65,260,145)
      love.graphics.setColor(1,1,1)
      local scale = 80/item.image:getWidth()
      love.graphics.draw(item.image,x,y-25,0,scale,scale,item.image:getWidth()/2,item.image:getHeight()/2)
      love.graphics.setFont(smallfont1)
      love.graphics.printf(item.name,x-130,y+25,260,"center")
      if equippedskin == i then
        love.graphics.setColor(0.3,1,0.3)
        love.graphics.printf("EQUIPPED",x-130,y+50,260,"center")
      elseif item.purchased then
        love.graphics.setColor(1,0.85,0.4)
        love.graphics.printf("EQUIP",x-130,y+50,260,"center")
      else
        love.graphics.setColor(1,1,1)
        love.graphics.printf("BUY: "..item.price,x-130,y+50,260,"center")
      end
    end
    love.graphics.setColor(1,1,1)
    love.graphics.setFont(smallfont)
    love.graphics.printf("BACK",0,520,800,"center")
    return
  end
  -- Background
  love.graphics.draw(background,0,0,0,0.5,0.5)
  -- Capybara
  if capybaraVisible then
    local activeCapybara = shopitems[equippedskin].image
    local scale = 180/activeCapybara:getWidth()
    love.graphics.draw(
      activeCapybara,
      holes[currentHole].x,
      holes[currentHole].y,
      0,
      scale,
      scale,
      activeCapybara:getWidth()/2,
      activeCapybara:getHeight()*0.85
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
  -- Panels Intro
  if gameState == "intro" then
    love.graphics.clear(0,0,0)
    local panel = panels[currentPanel]
    local scale = math.min(700 / panel:getWidth(), 500 / panel:getHeight())
    local panelWidth = panel:getWidth() * scale
    local panelHeight = panel:getHeight() * scale
    local x = (800 - panelWidth) / 2
    local y = (600 - panelHeight) / 2
    love.graphics.draw(panel, x, y, 0, scale, scale)
  end
end

function love.update(dt) ----------------------------------------
  -- Intro
  if gameState == "intro" then
    introTimer = introTimer + dt
    if introTimer >= introDuration then
      introTimer = 0
      currentPanel = currentPanel + 1
      if currentPanel > 5 then
        gameState = "menu"
      end
    end
    return
  end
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
      hurt:stop()
      hurt:play()
      -- Game Over
      if lives <= 0 then
        lives = 0
        gameover = true
        if not rewadAdded then
          totalCoins = totalCoins + math.floor(score/5)
          rewadAdded = true
        end
      end
    end
  end
end

function love.keypressed(key)
  -- Skip Intro
    if gameState == "intro" and key == "space" then
      gameState = "menu"
    end
  -- Retry
  if gameover and key == "r" then
    score = 0
    lives = 3
    gameover = false
    capybaraVisible = false
    spawnTimer = 0
    visibleTimer = 0
    rewadAdded = false
    play:stop()
    play:play()
  end
  -- Return to Menu
  if gameState == "playing" and key == "m" then
    gameState = "menu"
    capybaraVisible = false
    spawnTimer = 0
    visibleTimer = 0
    play:stop()
    play:play()
    return
  end
end

function love.mousepressed(x, y, button) -------------------------
  -- Menu
  if gameState == "menu" then
    if button == 1 then
      if x >= 300 and x <= 500 and y >= 290 and y <= 350 then
        play:stop()
        play:play()
        gameState = "playing"
        gameover = false
        score = 0
        lives = 3
        spawnTimer = 0
        capybaraVisible = false
        rewadAdded = false
      elseif x >= 300 and x <= 500 and y >= 390 and y <= 450 then
        play:stop()
        play:play()
        gameState = "shop"
      end
    end
    return
  end
  -- Shop
  if gameState == "shop" then
    if button == 1 then
      if x >= 300 and x <= 500 and y >= 500 and y <= 560 then
        play:stop()
        play:play()
        gameState = "menu"
        return
      end
      local positions = {
        {x = 220, y = 215},
        {x = 580, y = 215},
        {x = 220, y = 375},
        {x = 580, y = 375}
      }
      for i, item in ipairs(shopitems) do
        local itemX = positions[i].x
        local itemY = positions[i].y
        if x >= itemX-130 and x <= itemX+130 and y >= itemY+45 and y <= itemY+80 then
          if item.purchased then
            equippedskin = i
            purchase:stop()
            purchase:play()
          elseif totalCoins >= item.price then
            totalCoins = totalCoins - item.price
            item.purchased = true
            equippedskin = i
            purchase:stop()
            purchase:play()
          end
        end
      end
    end
    return
  end
  -- Capybara Smash
  if gameState == "playing" and button == 1 and capybaraVisible then
    local activeCapybara = shopitems[equippedskin].image
    local scale = 180 / activeCapybara:getWidth()
    local capyX = holes[currentHole].x - activeCapybara:getWidth()*scale/2
    local capyY = holes[currentHole].y - activeCapybara:getHeight()*scale*0.85
    local capyW = activeCapybara:getWidth()*scale
    local capyH = activeCapybara:getHeight()*scale

    if x >= capyX and x <= capyX + capyW and y >= capyY and y <= capyY + capyH then
      score = score + 1
      smash:stop()
      smash:play()
      capybaraVisible = false
      spawnTimer = 0
    end
  end
end
