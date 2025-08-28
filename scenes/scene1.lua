local scene1 = {
    scenes = {},
    sceneTexts = { 
        "This is my sample frame 1",
        "This is my sample frame 2"
    },
    folder = "scenes/scene1/",
    type = ".png",
    currentIndex = 1,
    timer = 0,
    fadeTimer = 0
}

function scene1:load()
    for i = 1, 2 do
        self.scenes[i] = lg.newImage(self.folder .. i .. self.type)
    end
end

function scene1:update(dt)
    self.timer = self.timer + dt
    if self.fadeTimer < 1 then
        self.fadeTimer = self.fadeTimer + (.5 * dt)
    end
end

function scene1:draw()
    lg.setColor(1, 1, 1, self.fadeTimer)
    if self.scenes[self.currentIndex] then
        lg.push()
        lg.draw(self.scenes[self.currentIndex])
        lg.pop()
    end

    -- Draw text
    local text = self.sceneTexts[self.currentIndex]
    local textWidth = paragraph:getWidth(text)
    local textHeight = paragraph:getHeight()

    lg.setFont(paragraph)

    lg.setColor(0, 0, 0, (self.fadeTimer / 0.6))
    lg.print(text, ((wW - textWidth) / 2) + 4, (wH - textHeight - 50))
    lg.print(text, ((wW - textWidth) / 2), (wH - textHeight - 50) + 4)
    lg.print(text, ((wW - textWidth) / 2) - 4, (wH - textHeight - 50))
    lg.print(text, ((wW - textWidth) / 2), (wH - textHeight - 50) - 4)

    lg.setColor(1, 1, 1, (self.fadeTimer / 0.6))
    lg.print(text, (wW - textWidth) / 2, wH - textHeight - 50)
    

end

function scene1:keypressed(key)
    self:inputReceived()
end

function scene1:gamepadpressed(joystic, button)
    self:inputReceived()
end

function scene1:mousepressed(x, y, button)
    self:inputReceived()
end

function scene1:inputReceived()
    if self.currentIndex < #self.sceneTexts then
        self.currentIndex = self.currentIndex + 1
        self.timer = 0
        self.fadeTimer = 0
    else
        scene1.setScene("scene2")
    end
end

return scene1
