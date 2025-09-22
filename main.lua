local wf = require "windfield"

local world
local rafa
local block
local onGround = false

function love.load()
    love.window.setMode(800, 600)

    -- Criar o mundo com gravidade
    world = wf.newWorld(0, 800, true)

    -- Definir classes de colisão
    world:addCollisionClass('Player')
    world:addCollisionClass('Ground')

    -- Player
    rafa = world:newRectangleCollider(100, 100, 40, 80, {collision_class = 'Player'})
    rafa:setFixedRotation(true)

    -- Chão
    block = world:newRectangleCollider(-100, 400, 900, 40, {collision_class = 'Ground'})
    block:setType('static')
end

function love.update(dt)
    world:update(dt)

    -- Checar se está no chão
    if rafa:enter('Ground') or rafa:stay('Ground') then
        onGround = true
    else
        onGround = false
    end

    -- Movimento lateral
    local vx, vy = rafa:getLinearVelocity()
    local speed = 200

    if love.keyboard.isDown("d") then
        rafa:setLinearVelocity(speed, vy)
    elseif love.keyboard.isDown("a") then
        rafa:setLinearVelocity(-speed, vy)
    else
        rafa:setLinearVelocity(0, vy)
    end
end

function love.keypressed(key)
    if key == "space" and onGround then
        rafa:setLinearVelocity(0, -450) -- força pra cima
    end
end

function love.draw()
    world:draw()
end
