_G.love = require "love"
local player = require "player"
local divide = require "entities/division"
local golem = require "entities/golem"

_G.floor_y = 500

function love.load()
    player.load()
    divide.load()
    golem.load()
    _G.timer = 0
    _G.devtools = true
    local song = love.audio.newSource("assets/sounds/ressurections.mp3", "stream")
    song:play()
end

function love.update(dt)
    player.update(dt)
    divide.update(dt)
    golem.update(dt)
    _G.timer = timer + 1 * dt
end


function love.draw()
    divide.draw()
    golem.draw()
    love.graphics.setColor(0, 0, 1)
    love.graphics.rectangle("fill", 0, floor_y, love.graphics.getWidth(), 300)
    love.graphics.setColor(1, 1, 1)
    love.graphics.print(math.floor(timer), 20, 520, 0, 2)
    player.draw()
end