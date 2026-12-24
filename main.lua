local ss = require("Startscreen")
local es = require("endscreen")

-- The editor makes sfx/sound-effect.wav again from sfx/sound-effect.sfx whenever you save.
local soundEffect = love.audio.newSource("sfx/sound-effect.wav", "static")

-- Play a copy of the sound, so that it can overlap with itself:



function love.load()
    titlefont = love.graphics.newFont(48)
    textfont = love.graphics.newFont(20)
    love.graphics.setColor (1,1,1)
    Start = "start"
    resetGame()

end

function resetGame()
    lives = 3
    msg = "Score Doubles"
    f = true
    initial={x=350,y=570,width=100,height=10,speed=400}
    ballstart = {x=love.math.random(10,790),y = 0, radius = 10, speed=350}
    largeball = {x=love.math.random(10,790),y = 0, radius = 20, speed=400}
    flag = true
    score = 0
    Timeleft = 60
    wait = 0.1
    show = 1

end
function love.keypressed(key)
  print("you pressed: "..key)
  if (key == "return" or key == "kpenter" )and Start ~= "Play" then
    resetGame()
    love.graphics.setColor (1,1,1)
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
    ballstart.speed = ballstart.speed+ballstart.speed*dt/100
  end

  local c = ballstart.y+ballstart.radius>=initial.y and ballstart.x> initial.x and ballstart.x<= initial.x+initial.width
  local g = largeball.y+largeball.radius>=initial.y and largeball.x> initial.x and largeball.x<= initial.x+initial.width
  -- local m = love.math.random(1,2)
  if c then
    score = score+1
    soundEffect:clone():play()
  elseif ballstart.y>600 then
    lives = lives-1
  end
  if g and show>=0 then
    show = show - dt
  end

  if g then
    f = false
    largeball.x = largeball.x+5000
    if love.math.random(1,2)==1 then
      msg = "Speed Increase"
      ballstart.speed = ballstart.speed+100
    else
      score = score*2
    end
  end

  if 30>=Timeleft and flag then
    largeball.y = largeball.y+largeball.speed*dt
  end
  if 27>=Timeleft and flag then
    flag = false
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
  if not f and show>0 then
    love.graphics.print(" "..msg,270,60)
  end

  love.graphics.print("Lives: "..lives,720,10)
  love.graphics.rectangle ("fill",initial.x,initial.y,initial.width,initial.height)
  love.graphics.circle("fill",ballstart.x,ballstart.y,ballstart.radius,ballstart.speed)
  love.graphics.print("Time: ".. math.ceil(Timeleft),10, 10)
  love.graphics.print("score " ..score,200,10)

  if 30>=Timeleft and flag then
    love.graphics.setColor(0,1,0)
    love.graphics.circle("fill",largeball.x,largeball.y,largeball.radius,largeball.speed)
    love.graphics.setColor(1,1,1)
  end


  if Start=="over" then
    es.draw()
    return
  end
end
