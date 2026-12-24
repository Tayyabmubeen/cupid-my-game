local es={}
function es.draw()
  love.graphics.setFont(titlefont)
  love.graphics.printf("You Have Saved "..score.. " Balls",0,200,800,"center")
  love.graphics.setFont(textfont)
  love.graphics.printf("To Play More, Press Enter ",1,300,800,"center")
end

return es
