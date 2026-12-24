local ss = require("Startscreen")
local es = require("endscreen")
function love.load()
    titlefont = love.graphics.newFont(48)
    textfont = love.graphics.newFont(20)
    Start = "start"
    resetGame()

end

function resetGame()
    lives = 3
    initial={x=350,y=570,width=100,height=10,speed=400}
    ballstart = {x=love.math.random(10,790),y = 0, radius = 10, speed=350 }
    score = 0
    Timeleft = 10
    wait = 0.1

end
function love.keypressed(key)
  print("you pressed: "..key)
  if (key == "return" or key == "kpenter" )and Start ~= "Play" then
    resetGame()
    Start = "Play"
  end
end

function love.update(dt)
  if Start~="Play" then
    return
  end

  if love.keyboard.isDown("right") then
    initial.x = initial.x+initial.speed*dt
  elseif love.keyboard.isDown("left") then
    initial.x = initial.x-initial.speed*dt
  end

  if initial.x<0 then
    initial.x=0
  end
  if initial.x>700 then
    initial.x = 700
  end

  Timeleft= Timeleft-dt
  if Timeleft<=0 or lives==0 then
    Timeleft=0
    Start= "over"
    return
  end

  if wait>0 then
    wait = wait - dt
  else
    ballstart.y = ballstart.y + ballstart.speed*dt
  end

  local c = ballstart.y+ballstart.radius>=initial.y and ballstart.x> initial.x and ballstart.x<= initial.x+initial.width

  if c then
    score = score+1
  elseif ballstart.y>600 then
    lives = lives-1
  end

  if c or ballstart.y>600 then
    ballstart.y = 0
    ballstart.x = love.math.random(10,790)

  end
end


function love.draw()
  if Start == "start" then
    ss.draw()
    return
  end
  love.graphics.print("Lives: "..lives,720,10)
  love.graphics.rectangle ("fill",initial.x,initial.y,initial.width,initial.height)
  love.graphics.circle("fill",ballstart.x,ballstart.y,ballstart.radius,ballstart.speed)
  love.graphics.print("Time: ".. math.ceil(Timeleft),10, 10)
  love.graphics.print("score " ..score,200,10)

  if Start=="over" then
    es.draw()
    return
  end
end
