function love.load()
  love.window.setMode(800, 600)
  background = love.graphics.newImage("Sprites/capybara background.png")
  capybara = love.graphics.newImage("Sprites/capybara.png")
  capylives = love.graphics.newImage("Sprites/Capycoins.png")
end

function love.draw()
  love.graphics.draw(background,0,0,0,0.5,0.5)
end
