local divide = {}
local player = require "player"

function divide.load()
    love.audio.setPosition(0, 1, 0)
    divide.dropped = love.audio.newSource("assets/sounds/TONG.wav", "static")
    divide.chosenside = love.audio.newSource("assets/sounds/sidechosen.wav", "static")
    divide.divsfx = love.audio.newSource("assets/sounds/ryaouch.wav", "static")
    divide.x = 0
    divide.duration = 0
    divide.attacking = false
    divide.candie = false
    divide.cooldown = 0
    divide.rounded = 0
    divide.attemptevery = 0
    divide.chance = 1
    divide.width, divide.height = love.graphics.getDimensions()
    divide.image = love.graphics.newImage("assets/divide.png")
    divide.y = -4500
end


function divide.attack(side)
    divide.attacking = true
    divide.y = -4500
    love.audio.play(divide.chosenside)

    if side == 2 then
        divide.rounded = math.floor(love.math.random() + 0.5)
    else
        divide.rounded = side
    end

    divide.x = divide.rounded * (divide.width / 2)
    divide.duration = 2
    divide.cooldown = 3
end

function divide.update(dt)

    if divide.y <= divide.height / 2 and divide.duration < 1 and divide.attacking then
        divide.y = divide.y + 5000 * dt
    end

    if divide.cooldown <= 2.9 and divide.y >= -4500 and divide.y >= -1000 then
        divide.y = divide.y - 400 * dt
    end


    if divide.chance >= 10 then
        divide.chance = 10
    else
        divide.chance = math.log((timer / 10) + 1)
    end

    if divide.duration <= 0 then
        if divide.cooldown >= 0 then
            divide.cooldown = divide.cooldown - 1 * dt
        end

        divide.attacking = false
        divide.candie = false
        
        if divide.cooldown <= 0 then

            divide.attemptevery = divide.attemptevery - 1 * dt

            if divide.attemptevery <= 0 and divide.cooldown <= 0 then
                divide.attemptevery = 1
                if love.math.random(1, 10) < divide.chance then
                    divide.attack(2)
                end
            end

            if devtools then
                if love.keyboard.isDown("1") then
                    divide.attack(0)
                elseif love.keyboard.isDown("2") then
                    divide.attack(1)
                elseif love.keyboard.isDown("3") then
                    divide.attack(2)
                end
            end
        end
    end

    if divide.duration >= 0 then
        divide.duration = divide.duration - 1 * dt
    end
    if divide.attacking and divide.candie then
        if divide.rounded == 1 and player.o_x >= divide.width / 2 or divide.rounded == 0 and player.o_x <= divide.width / 2 then
            player.dead() 
        end
    end
end

function divide.draw()

    if divide.attacking == true then
        if divide.duration >= 1 then
            love.graphics.setColor(0, 0.3, 0)
        else
            love.graphics.setColor(0.5, 0.5, 0)
            love.audio.play(divide.divsfx)
            if divide.duration <= 0.05 then
                love.audio.play(divide.dropped)
                divide.candie = true
            end
        end
        love.graphics.rectangle("fill", divide.x, 0, divide.width / 2, divide.height)
    end
    
    love.graphics.setColor(1, 1, 1)
    divide.divsfx:setPosition(divide.rounded - 0.6, divide.y / 3500, 0)

    love.graphics.draw(divide.image, divide.x - 17, divide.y, 0, 0.6)
    
--[[    love.graphics.print(divide.duration)
    love.graphics.print(divide.cooldown, 0, 15)
    love.graphics.print(divide.attemptevery, 0, 30)
    love.graphics.print(divide.y, 0, 45)
]]
end

return divide