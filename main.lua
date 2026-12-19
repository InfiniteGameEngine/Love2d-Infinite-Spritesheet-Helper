-- Next steps:
-- NOW I will handle the offsets GUI!

io.stdout:setvbuf("no") -- Forces terminal output to show up instantly
require("easy-custom-functions")
Object = require("classic")



igeSpritesheetHelper = require("igeSpritesheetHelper")




function love.load()
    -- Here is a simple tutorial on how to use my igeSpritesheetHelper class
    MySpritesheet = igeSpritesheetHelper{"spritesheet-background-q.png", disclaimer="This spritesheet is not pirated and I have explicit legal permission to use it"}
    -- Here are some example commands. I've commented a lot out that aren't that important, 
    -- but you can still use them.

    -- This one at the top adds a background to the spritesheet, but why 
    -- would you wanna do this? I didn't put much work into this, like custom
    -- names, because why should I care?
    --MySpritesheet:AddBackground()

    -- You can also add a custom background like this. But why would you want to?
    --MySpritesheet:AddBackground{background={255,0,0}}

    -- NOW you can also delete the background like this!
    -- You don't have to supply a background color. The program can find the background
    -- By checking the most plentiful side color and deleting it across the image:
    MySpritesheet:DeleteBackgrounds()

    -- You can also delete multiple backgrounds like this
    --MySpritesheet:DeleteBackgrounds{backgrounds={{0, 255, 0}, {255,0,0}}}

    -- Now to create a json file, finding every single sprite! This is complicated
    -- padding, means how far away the images are from each other in pixels
    -- GuideColors are powerful, if an sprite is accidentally being split into two sprites
    -- you can draw a rectangle around the image in a specific color, and the program
    -- will now treat the two "individual sprites" as the same sprite.
    -- MinimumWidth and MinimumHeight are the minimum boundaries for the sprite
    -- if a sprite is below these boundaries, it is automatically tagged onto the next 
    -- closest sprite
    MySpritesheet:CreateJson{padding=1, GuideColors={{255, 0, 255}, {255, 0, 0}}, MinimumWidth=6, MinimumHeight=6}
    
    -- You don't NEED GuideColors to do this:
    --MySpritesheet:CreateJson{padding=1, MinimumWidth=6, MinimumHeight=6}

    -- You can export sprites to a folder like this! I used this to make sure everything
    -- worked as it should:
    MySpritesheet:ExportSprites()

    -- You can also load an entire folder of sprites, like this. All you need to do is remove
    -- the png ending. If the path doesn't end with .png it's treated like a folder:
    MySpritesheetFolder = igeSpritesheetHelper{"folder of sprites-background", disclaimer="This spritesheet is not pirated and I have explicit legal permission to use it"}

    -- You can also add a background to your folder of sprites! But again, why would you
    -- want to? I just did this for debugging and demonstration purposes:
    --MySpritesheetFolder:AddBackground()


    -- Crop the images in the sprite sheet folder with this. This deletes the background
    -- and crops the images:
    MySpritesheetFolder:CropImages()

    -- You can also specify multiple backgrounds like this:
    --MySpritesheetFolder:CropImages{backgrounds={{0,255,0},{255,0,0}}}
    
    -- You can turn a folder into a sprite sheet with this:
    MySpritesheetFolder:ExportSpritesheetFolder()

    -- You do not need to create the json because it does it automatically
    --MySpritesheetFolder:CreateJson()
    --myImage = love.graphics.newImage("spritesheet.png")
    
    -- Call my manual with this:
    --MySpritesheet:help()

    -- or print the entire object with this:
    --sprint(MySpritesheet)
end

function love.draw()
    -- Draw the image at position (x = 100, y = 100)
    --love.graphics.draw(myImage, 100, 100)
end

