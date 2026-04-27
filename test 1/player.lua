local player = {}

function player.load()
    player.jumpamt = 2
    player.jumping = false
    player.o_x, player.o_y = 0, 0
    player.x, player.y = 100, 420
    player.speed = 0
    player.gravity = 0
    player.previousx = 0
    player.canslam = false
    player.flutter = false
    player.died = false
    player.width, player.height = 50, 80
    player.floors = floor_y - player.height
end

function player.dead()
    player.died = true
end

function player.jump(dt, mult)
    if player.jumpamt >= 0 and player.y == player.floors then
    player.gravity = player.gravity - 900 * dt
        player.jumpamt = player.jumpamt - 1
    elseif player.jumpamt < 2 and player.jumpamt >= 0 and player.y <= player.floors and not player.flutter then
        player.gravity = player.gravity + mult * dt
    elseif not player.flutter then
        player.gravity = 0
        player.y = player.floors
        player.jumpamt = 2
        player.jumping = false
        player.canslam = false
    end
end

function player.movement(dt)

    if love.keyboard.isDown("space") and player.y < player.floors then
        player.flutter = true
        player.gravity = 50 * dt
    else
        player.flutter = false
    end

    if love.keyboard.isDown("lshift") then
        if player.speed <= 910 then
            player.speed = player.speed + 350 * dt
        end
    else
        player.speed = 300
    end
    if love.keyboard.isDown("up") then
        player.jumping = true
    end
    if love.keyboard.isDown("right") and not love.keyboard.isDown("left") then
        player.x = player.x + player.speed * dt
    elseif love.keyboard.isDown("left") and not love.keyboard.isDown("right") then
        player.x = player.x - player.speed * dt
    end
    if player.x - player.previousx == 0 then
        player.speed = 300
    end

end

function player.update(dt)


    if player.jumping == true then
        player.canslam = true
        player.jump(dt, 40)
        if love.keyboard.isDown("down") and player.canslam == true then
            player.jump(dt, 120)
            player.canslam = false
        end
    end

    if not player.died then
        player.movement(dt)
    else
        if love.keyboard.isDown("r") then
            player.died = false
        end
    end

    player.previousx = player.x
    player.y = player.y + player.gravity
    player.o_x = player.x + (player.width / 2)
    player.o_y = player.y + (player.height / 2)

    if player.x >= love.graphics.getWidth() then
        player.x = -49
    elseif player.x <= -50 then
        player.x = love.graphics.getWidth() - 1
    end

    if player.y <= 0 then
        player.y = 0
        player.gravity = 0
    end
end

function player.draw()
    if player.died == false then
        love.graphics.setColor(1, 0.2, 0.2)
    else
        love.graphics.setColor(0.2, 0, 0)
    end

    love.graphics.rectangle("line", player.x, player.y, player.width, player.height)
end

return player