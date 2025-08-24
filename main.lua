local SceneryInit = require("src.libs.scenery")

lg = love.graphics
paragraph = love.graphics.newFont("bitmap.ttf", 24)

local scenery = SceneryInit(
    { path = "src.menu", key = "scene1", },
    { path = "src.game", key = "game", default = "true" }
)

scenery:hook(love)
