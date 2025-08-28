
-- CONFIGURATIONS

local scene1 = {
    sceneTexts = { -- Scene texts for consecutive Frames
        "This is my sample frame 1",
        "This is my sample frame 2"
    },
    folder = "scenes/scene1/", -- Folder path for scene images
    type = ".png", -- Image type ( All images must use the same type )
    nextScene = "scene2", -- Next scene ( Use nil if no next scene )
}
local scn = scene1 -- Change this to the scene name


-- DO NOT CONFIGURE BELOW UNLESS YOU'RE AWARE

function scn:load()
    self.scenes = {}
    self.currentIndex = 1
    self.timer = 0
    self.fadeTimer = 0
    for i = 1, 2 do
        self.scenes[i] = lg.newImage(self.folder .. i .. self.type)
    end
end

function scn:update(dt)
    self.timer = self.timer + dt
    if self.fadeTimer < 1 then
        self.fadeTimer = self.fadeTimer + (.5 * dt)
    end
end

function scn:draw()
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

function scn:keypressed(key)
    self:inputReceived()
end

function scn:gamepadpressed(joystick, button)
    self:inputReceived()
end

function scn:mousepressed(x, y, button)
    self:inputReceived()
end

function scn:inputReceived()
    if self.currentIndex < #self.sceneTexts then
        self.currentIndex = self.currentIndex + 1
        self.timer = 0
        self.fadeTimer = 0
    else
        if self.nextScene then
            scn.setScene(self.nextScene)
        end
    end
end

return scn
