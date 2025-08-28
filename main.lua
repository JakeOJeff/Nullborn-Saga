local SceneryInit = require("scenery")

lg = love.graphics
paragraph = love.graphics.newFont("bitmap.ttf", 46)
wW, wH = love.graphics.getDimensions()

local scenery = SceneryInit(
    { path = "scenes.scene1", key = "scene1", }
)

scenery:hook(love)
