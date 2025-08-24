local SceneryInit = require("src.libs.scenery")

lg = love.graphics

local scenery = SceneryInit(
    { path = "src.menu", key = "scene1", },
    { path = "src.game", key = "game", default = "true" }
)

scenery:hook(love)
