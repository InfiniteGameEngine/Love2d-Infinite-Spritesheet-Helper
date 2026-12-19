io.stdout:setvbuf("no") -- Forces terminal output to show up instantly
require("easy-custom-functions")

function love.conf(t)
    t.window.title = "igeSpritesheetHelper"
    t.window.width = 600    -- Default starting width
    t.window.height = 600    -- Default starting height
    t.window.resizable = true
    -- Optional: set minimum boundaries
    --t.window.minwidth = 1
    --t.window.minheight = 1
end
