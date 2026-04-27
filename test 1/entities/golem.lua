local golem = {}
local player = require "player"

function golem.load()
    golem.img = love.graphics.newImage("assets/GOLEM.png")
    golem.r = 50
    golem.x, golem.y = 600, 300
    golem.mins, golem.maxs = 70, 300
    golem.attacking = false
    golem.duration = 0
    golem.cooldown = 0
    golem.chance = 1
    golem.attemptevery = 1
    golem.increase = true
end

function golem.move(xy, s, dt)
    if xy == true then
        -- horizontal movement
        if golem.hzs < 0 then
            golem.x = golem.x - s * dt
        else
            golem.x = golem.x + s * dt
        end
    else
        -- vertical movement
        if golem.vts < 0 then
            golem.y = golem.y - s * dt
        else
            golem.y = golem.y + s * dt
        end
    end
end

function golem.update(dt)

    if love.keyboard.isDown("4") and golem.duration <= 0 and devtools then
        golem.duration = 20
        golem.attacking = true
        golem.x, golem.y = love.graphics.getWidth() / 2, -100
    end

    if timer >= 30 and timer < 31 then
        golem.cooldown = 0
        golem.duration = 20
        golem.attacking = true
        golem.x, golem.y = love.graphics.getWidth() / 2, -100
        golem.cooldown = 5
    end

    if golem.attacking then
        golem.increase = true
        golem.hzs = player.o_x - golem.x
        golem.vts = player.o_y - golem.y

        if math.abs(golem.hzs) <= golem.maxs and math.abs(golem.hzs) >= golem.mins then
            golem.x = golem.x + (golem.hzs) * dt
        else
            if math.abs(golem.hzs) >= golem.maxs then
                golem.move(true, golem.maxs, dt)
            else
                golem.move(true, golem.mins, dt)
            end
        end

        if math.abs(golem.vts) <= golem.maxs and math.abs(golem.vts) >= golem.mins then
            golem.y = golem.y + (golem.vts) * dt
        else
            if math.abs(golem.hzs) >= golem.maxs then
               golem.move(false, golem.maxs, dt)
            else
               golem.move(false, golem.mins, dt)
            end
        end

        if math.abs(golem.hzs) < 70 and math.abs(golem.vts) < 70 then
            player.dead()
        end

        if love.keyboard.isDown("r") and player.died then
            golem.x, golem.y = 0, 0
        end

        if golem.duration > 0 then
            golem.duration = golem.duration - 1 * dt
        end
    else

    end

    if golem.duration <= 0 then
        golem.attacking = false
        
        if math.floor(math.random() + 0.5) == 0 and golem.increase then
            golem.chance = golem.chance + 1
            golem.increase = false
        else
            golem.increase = false
        end

        if golem.cooldown > 0 then
            golem.cooldown = golem.cooldown - 1 * dt
        else

            golem.attemptevery = golem.attemptevery - 1 * dt
            if golem.attemptevery <= 0 then
                golem.attemptevery = 1
                if love.math.random(1, 15) < golem.chance then
                    golem.duration = math.random(18, 22) + golem.chance / 2
                    golem.attacking = true
                    golem.x, golem.y = love.graphics.getWidth() / 2, -100
                    
                end
            end
        end
    end
end

function golem.draw()
    if golem.attacking then
        love.graphics.setColor(1, 1, 1)
        love.graphics.draw(golem.img, golem.x - 127, golem.y - 92, 0, 0.5)
        love.graphics.setColor(0, 0.3, 0.5, 0.2)
        love.graphics.circle("fill", golem.x, golem.y, golem.r)
    end

--[[    love.graphics.setColor(1, 1, 1)
    love.graphics.print(golem.duration)
    love.graphics.print(golem.cooldown, 0, 15)
    love.graphics.print(golem.attemptevery, 0, 30)
    love.graphics.print(golem.chance, 0, 45)
    ]]
    
end

return golem