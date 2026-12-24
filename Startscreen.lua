local ss = {}
function ss.draw()
  love.graphics.setFont(titlefont)
  love.graphics.printf("Save The Balls", 0,100,800,"center")
  love.graphics.setFont(textfont)
  love.graphics.printf("Press Enter To Start ",0,200,800,"center")
end

return ss
