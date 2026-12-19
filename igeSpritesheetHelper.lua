-- Next steps:
-- NOW I will handle the offsets GUI!

io.stdout:setvbuf("no") -- Forces terminal output to show up instantly
require("easy-custom-functions")
Object = require("classic")


igeSpritesheetHelper = Object:extend()
function igeSpritesheetHelper:new(args, disclaimer)
    -- normalize data
    local t = type(args) == "table" and args or {}

    --assign variables
    local disclaimer = t.disclaimer or t[2] or disclaimer or "ERROR: DEVELOPER IS SUSPECTED OF PIRATING A SPRITESHEET! YES THIS IS ACTUALLY SERIOUS UNLIKE THE CAMERA! PROBABLY SERIOUS! BECAUSE THIS IS HOW CHARACTERS ARE PIRATED!"
    if disclaimer ~= "This spritesheet is not pirated and I have explicit legal permission to use it" then
        print([[ERROR: YOU ARE HEREBY UNDER OFFICIAL INVESTIGATION BY THIS SOFTWARE
THAT HAS NO LEGAL AUTHORITY UNDER SUSPECTION OF PIRATING A SPRITESHEET!!!

How do we suspect you've done this!?

You have gone to Google and typed in [a legally questionable 
website I don't think I'm at liberty to name]!!!!

HOW DARE YOU!!! (Yes that is actually illegal, I'm not kidding there.
It is illegal to use spritesheets owned by other companies to make video games
because they're for research purposes only, not breaking copyright
laws by making "fan games"
AND you are not allowed to make "your own art" YOU DO NOT OWN THE CHARACTER!)

WHY DO WE SUSPECT IT!?

YOU HAVE NOT EXPLICITLY MADE THIS OBJECT WITH THE DISCLAIMER!!!
YOU MUST MAKE AN OBJECT SOMETHING LIKE THIS!:

MySpritesheet = igeSpritesheetHelper{filepath="spritesheet.png", disclaimer="This spritesheet is not pirated and I have explicit legal permission to use it"}
MySpritesheet = igeSpritesheetHelper{"spritesheet.png", "This spritesheet is not pirated and I have explicit legal permission to use it"}
MySpritesheet = igeSpritesheetHelper("spritesheet.png", "This spritesheet is not pirated and I have explicit legal permission to use it")

YOU MUST EXPLICITLY TELL THE PROGRAM:

disclaimer="This spritesheet is not pirated and I have explicit legal permission to use it"

Because otherwise we think you might be trying to create an 
ILLEGAL CHARACTER FROM [an illegal website I don't think I'm allowed to name]!!!

DO YOU KNOW HOW DANGEROUS THAT IS DEVELOPER!?!?

THIS IS WHERE FAN GAMES ARE CREATED! DO YOU KNOW WHAT A FAN GAME IS!?
THAT IS *takes a deep breath*

PIIIIIIIIIIIIIIIRAAAAAAAAAAAACYYYYYYYYYYYYYYYYY!!!!!!!!!!!!

WE DO NOT SUPPORT PIRACY YOU EVIL CRIMINAL DEVELOPER!!!

YOU HAVE BEEN REPORTED TO THE ANTI PIRACY DEPARTMENT!

YOU HAVE BEEN CRIMINALLY CHARGED BY THE ANTI PIRACY COURT!

THE ANTI PIRACY COURT DOES NOT ACTUALLY EXIST, BUT THAT'S BESIDES THE POINT!

**YOU ACTUALLY COULD BE SUED FOR THIS, AND PEOPLE HAVE BEEN SUED!!!**

POCKET PAIR FOR ONE HAS ACTUALLY BEEN SUED BY NINTENDO!

(Nintendo lost the lawsuit, because Pocket Pair didn't use [that specific website 
that might be illegal], but that's besides the point!)

OKAY, NEVERMIND, HERE'S A TIME PEOPLE ACTUALLY WERE SUED AND LOST:

Jesse Keighin ("EveryGameGuru") who streamed pirated games and paid $17,500 in damages

James C. Williams ("Archbox") helped people pirate Nintendo Switch games on reddit,
having to pay $4.5 MILLION

ModdedHardware (September 2025) who helped people install pirated games on their switch!

AND ONE TIME THEY SUED A REAL FAN GAME AND WON! MariCar a REAL LIFE Mario Kart tournament
using ACTUAL real world karts, costing $450,000 USD!! SO THIS IS EXTREMELY 
SERIOUS BUSINESS, YOU WILL BE SUED!!! I AM NOT BEING FUNNY!!!

THE POINT IS, THAT USING [that website or ANY website that contains 
copyrighted sprite sheets] TO MAKE "FAN GAMES" IS *HIGHLY ILLEGAL!!!*

AND YOU'RE NOT ALLOWED TO DO IT!!!

DISCLAIMER (1): This software warning does not constitute legal advice

DISCLAIMER TO THE DISCLAIMER (2): THAT DOESN'T MEAN YOU'RE ALLOWED TO PIRATE!

DISCLAIMER TO THAT DISCLAIMER (3): IT MEANS THAT THE LAW IS SO ABSURD, I DON'T KNOW WHAT TO WRITE

DISCLAIMER TO THAT DISCLAIMER (4): JUST DON'T MAKE GAMES USING COPYRIGHTED MATERIAL! 
I'M FAIRLY CERTAIN THAT'S ILLEGAL EVERYWHERE!

DISCLAIMER TO THAT DISCLAIMER (5): WHY ARE THERE SO MANY DISCLAIMERS!?

FINAL DISCLAIMER (hopefully) KNOWINGLY TYPING A FALSE ALLEGATION DOES NOT GIVE YOU
PERMISSION TO USE THE SPRITE SHEET!!!

DID YOU PIRATE THE SPRITE SHEET!?

**YES OR NO!?!?!?**

Make an igeSpritesheetHelper object like this please:

MySpritesheet = igeSpritesheetHelper{filepath="spritesheet.png", disclaimer="This spritesheet is not pirated and I have explicit legal permission to use it"}
]])
        error("Phew that was a close one! Developer almost pirated a character! THAT'S VERY BAD!")
    end
    self.filepath = t.filepath or t[1] or args or "ERROR: cannot continue, variable \"filepath\" was not given."
    if self.filepath == "ERROR: cannot continue, variable \"filepath\" was not given." then
        error(self.filepath)
    end
    self.StageOfSpritesheet = 0
    if endswith(self.filepath, ".png") then
        -- This takes off the .png at the end... I don't know how it works either I used AI.
        self.numberfilename = self.filepath:match("([^/\\]+)%.[^/%.]+$")
        self.basefilename = self.numberfilename:gsub("%-%d+$", "")
        self.spritesheet = love.image.newImageData(self.filepath)
        -- Or get both in a single call
        self.SpritesheetWidth, self.SpritesheetHeight = self.spritesheet:getDimensions()

        -- Find the file that exists, IF there is one:
        if love.filesystem.getInfo(self.basefilename .. ".json") then
            self.JsonData = LoadJson(self.basefilename .. ".json")
        elseif love.filesystem.getInfo(self.basefilename .. "-2.json") then
            self.JsonData = LoadJson(self.basefilename .. "-2.json")
        elseif love.filesystem.getInfo(self.basefilename .. "-1.json") then
            self.JsonData = LoadJson(self.basefilename .. "-1.json")
        end

        if not self.JsonData then
            print("WARNING: No Json file found. You may not have created one. To create a Json file")
            print("run the command:")
            print("MySpritesheet:CreateJson{padding = 1, MinimumWidth = 4, MinimumHeight = 4}")
            print("Make sure to make the background completely transparent! I have a command to do that as well:")
            print("MySpritesheet:DeleteBackgrounds{{100, 100, 100}, {255, 0, 0}, {0, 255, 0}}")
            print("Or whatever the background colors are. Then create the Json!")
        else
            self.NameSprites = self.JsonData["NameSprites"]
            self.NumberSprites = self.JsonData["NumberSprites"]
            self.NumbersToNames = self.JsonData["NumbersToNames"]
            self.NamesToNumbers = self.JsonData["NamesToNumbers"]
        end
    else
        print("Your inputted file does NOT have a .png ending, treating it like a folder:")
        local allFiles = getAllFiles(self.filepath)
        self.AllImages = {}
        for _, filepath2 in ipairs(allFiles) do
            if endswith(filepath2, ".png") then
                table.insert(self.AllImages, filepath2)
            end
        end

        if love.filesystem.getInfo(self.filepath .. ".png") then
            self.spritesheet = love.image.newImageData(self.filepath .. ".png")
        end
        if love.filesystem.getInfo(self.filepath .. ".json") then
            self.JsonData = LoadJson(self.filepath .. ".json")
        elseif love.filesystem.getInfo(self.filepath .. "-2.json") then
            self.JsonData = LoadJson(self.filepath .. "-2.json")
        elseif love.filesystem.getInfo(self.filepath .. "-1.json") then
            self.JsonData = LoadJson(self.filepath .. "-1.json")
        end
        if not self.JsonData then
            print("WARNING: No Json file found. You may not have created one. To create a Json file")
            print("run the command:")
            print("MySpritesheet:ExportSpritesheetFolder{padding=2}")
            print("Make sure to make the background completely transparent! I have a command to do that as well:")
            print("MySpritesheet:DeleteBackgrounds{{100, 100, 100}, {255, 0, 0}, {0, 255, 0}}")
            print("Or whatever the background colors are. Then create the Json!")
        else
            self.NameSprites = self.JsonData["NameSprites"]
            self.NumberSprites = self.JsonData["NumberSprites"]
            self.NumbersToNames = self.JsonData["NumbersToNames"]
            self.NamesToNumbers = self.JsonData["NamesToNumbers"]
        end


    end
end
function igeSpritesheetHelper:CreateJson(args, padding, GuideColors, MinimumWidth, MinimumHeight)
    print("Creating Json automatically from the sprite sheet. Please be patient, this takes an ENORMOUSLY long time with no updates on progress. Maybe like 10 minutes...")
    -- normalize data
    local t = type(args) == "table" and args or {}

    -- Assign Variables
    local savefilepath
    local savefilebasename
    local savefilenumbername
    if type(args) == "table" then
        savefilepath = t.savefilepath or t[1]
    else
        savefilepath = args
    end
    if savefilepath == nil then
        savefilepath = self.basefilename .. "-2.json"
    else
        if not endswith(savefilepath, ".json") then
            savefilepath = savefilepath .. ".json"
        end
    end
    local savefilebasename = savefilepath:gsub("%-?%d*%.json$", "")
    local savefilenumbername = replace(savefilepath, ".json", "")


    local padding = t.padding or t[2] or padding or 1
    local GuideColors = t.GuideColors or t[3] or GuideColors or nil
    local MinimumWidth = t.MinimumWidth or t[4] or MinimumWidth or 4
    local MinimumHeight = t.MinimumHeight or t[5] or MinimumHeight or 4
    
    local SpritePositionsFound = {}

    -- Go through the entire image:
    local y = 0
    local ContinueWhileLoops = true
    while y < self.SpritesheetHeight and ContinueWhileLoops do
        local x = 0
        while x < self.SpritesheetWidth and ContinueWhileLoops do
            local SkipThisTime = false
            for key, SpriteTable in ipairs(SpritePositionsFound) do
                if SpriteTable[4] >= y and y >= SpriteTable[2] and SpriteTable[3] >= x and x >= SpriteTable[1] then
                    x = SpriteTable[3] + 1
                    if x >= self.SpritesheetWidth then
                        x = 0
                        y = y + 1
                        if y >= self.SpritesheetHeight then
                            ContinueWhileLoops = false
                        end
                    end
                end
            end
            if not SkipThisTime and ContinueWhileLoops then
                local r, g, b, a = self.spritesheet:getPixel(x, y)
                -- If the pixel is NOT part of the background:
                if r ~= 0 or g ~= 0 or b ~= 0 or a ~= 0 then
                    -- NOW it's time for the crazy math! First we map the original pixel's
                    -- position, at both Maximum and Minimum values.
                    -- We're going to go around in circles around that point, trying to find NEW values.
                    -- If we find a new point that's not a background, we'll increase the maximum or 
                    -- decrease the minimum. Circles! That's how it works!
                    local MinimumX = x 
                    local MinimumY = y 
                    local MaximumX = x 
                    local MaximumY = y 
                    -- NOW we have to set a tracker to see if we found a single matching pixel:
                    local NotFoundTracker = 0
                    while NotFoundTracker < padding do
                        local FoundPixel = false
                        -- Now we set the values to go around in a circle:
                        local StartingX = MinimumX -1 -NotFoundTracker
                        local StartingY = MinimumY -1 -NotFoundTracker
                        local EndingX = MaximumX +1 +NotFoundTracker
                        local EndingY = MaximumY +1 +NotFoundTracker
                        if StartingX <= -1 and StartingY <= -1 and EndingX >= self.SpritesheetWidth and EndingY >= self.SpritesheetHeight then
                            print("ERROR: You have probably ran the CreateJson function on a png that DOESN'T have a transparent background!")
                            print("Make sure to run MySpritesheet:DeleteBackgrounds{backgrounds={{255, 0, 0}}} or MySpritesheet:DeleteBackgrounds()")
                            print("To get a transparent background first.")
                            print("We will now terminate the program.")
                            error("ERROR: You have probably ran the CreateJson function on a png that DOESN'T have a transparent background!")
                        end
                        -- And the next x2 and y2:
                        local x2 = StartingX
                        local y2 = StartingY
                        --Go all the way to the right:
                        while x2 <= EndingX do
                            if x2 < self.SpritesheetWidth and y2 < self.SpritesheetHeight and x2 >= 0 and y2 >= 0 then
                                r2, g2, b2, a2 = self.spritesheet:getPixel(x2, y2)
                            else
                                r2 = 0
                                g2 = 0
                                b2 = 0
                                a2 = 0
                            end
                            -- If we find a non background color, update the mins and maxs:
                            if r2 ~= 0 or g2 ~= 0 or b2 ~= 0 or a2 ~= 0 then
                                FoundPixel = true
                                NotFoundTracker = 0
                                if MinimumX > x2 then
                                    MinimumX = x2
                                end
                                if MinimumY > y2 then
                                    MinimumY = y2
                                end
                                if MaximumX < x2 then
                                    MaximumX = x2
                                end
                                if MaximumY < y2 then
                                    MaximumY = y2
                                end
                            end
                            x2 = x2 + 1
                        end
                        x2 = x2 - 1
                        -- Now go all the way down.
                        while y2 <= EndingY do
                            if x2 < self.SpritesheetWidth and y2 < self.SpritesheetHeight and x2 >= 0 and y2 >= 0 then
                                r2, g2, b2, a2 = self.spritesheet:getPixel(x2, y2)
                            else
                                r2 = 0
                                g2 = 0
                                b2 = 0
                                a2 = 0
                            end
                            -- If we find a non background color, update the mins and maxs:
                            if r2 ~= 0 or g2 ~= 0 or b2 ~= 0 or a2 ~= 0 then
                                FoundPixel = true
                                NotFoundTracker = 0
                                if MinimumX > x2 then
                                    MinimumX = x2
                                end
                                if MinimumY > y2 then
                                    MinimumY = y2
                                end
                                if MaximumX < x2 then
                                    MaximumX = x2
                                end
                                if MaximumY < y2 then
                                    MaximumY = y2
                                end
                            end
                            y2 = y2 + 1
                        end
                        y2 = y2 - 1
                        -- Back to the left!
                        while x2 >= StartingX do
                            if x2 < self.SpritesheetWidth and y2 < self.SpritesheetHeight and x2 >= 0 and y2 >= 0 then
                                r2, g2, b2, a2 = self.spritesheet:getPixel(x2, y2)
                            else
                                r2 = 0
                                g2 = 0
                                b2 = 0
                                a2 = 0
                            end
                            -- If we find a non background color, update the mins and maxs:
                            if r2 ~= 0 or g2 ~= 0 or b2 ~= 0 or a2 ~= 0 then
                                FoundPixel = true
                                NotFoundTracker = 0
                                if MinimumX > x2 then
                                    MinimumX = x2
                                end
                                if MinimumY > y2 then
                                    MinimumY = y2
                                end
                                if MaximumX < x2 then
                                    MaximumX = x2
                                end
                                if MaximumY < y2 then
                                    MaximumY = y2
                                end
                            end
                            x2 = x2 - 1
                        end
                        x2 = x2 + 1
                        -- And all the way up back to the starting point!
                        while y2 >= StartingY do
                            if x2 < self.SpritesheetWidth and y2 < self.SpritesheetHeight and x2 >= 0 and y2 >= 0 then
                                r2, g2, b2, a2 = self.spritesheet:getPixel(x2, y2)
                            else
                                r2 = 0
                                g2 = 0
                                b2 = 0
                                a2 = 0
                            end
                            -- If we find a non background color, update the mins and maxs:
                            if r2 ~= 0 or g2 ~= 0 or b2 ~= 0 or a2 ~= 0 then
                                FoundPixel = true
                                NotFoundTracker = 0
                                if MinimumX > x2 then
                                    MinimumX = x2
                                end
                                if MinimumY > y2 then
                                    MinimumY = y2
                                end
                                if MaximumX < x2 then
                                    MaximumX = x2
                                end
                                if MaximumY < y2 then
                                    MaximumY = y2
                                end
                            end
                            y2 = y2 - 1
                        end
                        y2 = y2 + 1
                        -- If we did not find a pixel, increase the not found tracker by 1:
                        if not FoundPixel then
                            NotFoundTracker = NotFoundTracker + 1
                        end
                    end
                    table.insert(SpritePositionsFound, {MinimumX, MinimumY, MaximumX, MaximumY})
                end
            end
            x = x + 1
        end
        y = y + 1
    end

    print("FIRST loop complete!")
    if GuideColors ~= nil then
        print("Now for the second loop we'll go through the GuideColors and crop the image! Also deleting the GuideColors in the process.")
        self:DeleteBackgrounds{savefilepath=savefilebasename .. "-2", backgrounds=GuideColors}
        -- NOTE: the 5 is actually 4 because of my sorting function at the very end.
        for key, value in ipairs(SpritePositionsFound) do
            x = SpritePositionsFound[key][1]
            y = SpritePositionsFound[key][2]
            local ContinueWhileLoop = true
            while x <= SpritePositionsFound[key][3] and ContinueWhileLoop do
                y = SpritePositionsFound[key][2]
                while y <= SpritePositionsFound[key][4] and ContinueWhileLoop do
                    local r, g, b, a = self.spritesheet:getPixel(x, y)
                    if r ~= 0 or g ~= 0 or b ~= 0 or a ~= 0 then
                        SpritePositionsFound[key][1] = x
                        ContinueWhileLoop = false
                        break
                    end
                    y = y + 1
                end
                x = x + 1
            end
            x = SpritePositionsFound[key][1]
            y = SpritePositionsFound[key][2]
            local ContinueWhileLoop = true
            while y <= SpritePositionsFound[key][4] and ContinueWhileLoop do
                x = SpritePositionsFound[key][1]
                while x <= SpritePositionsFound[key][3] and ContinueWhileLoop do
                    local r, g, b, a = self.spritesheet:getPixel(x, y)
                    if r ~= 0 or g ~= 0 or b ~= 0 or a ~= 0 then
                        SpritePositionsFound[key][2] = y
                        ContinueWhileLoop = false
                        break
                    end
                    x = x + 1
                end
                y = y + 1
            end
            x = SpritePositionsFound[key][3]
            y = SpritePositionsFound[key][4]
            local ContinueWhileLoop = true
            while x >= SpritePositionsFound[key][1] and ContinueWhileLoop do
                y = SpritePositionsFound[key][4]
                while y >= SpritePositionsFound[key][2] and ContinueWhileLoop do
                    local r, g, b, a = self.spritesheet:getPixel(x, y)
                    if r ~= 0 or g ~= 0 or b ~= 0 or a ~= 0 then
                        SpritePositionsFound[key][3] = x
                        ContinueWhileLoop = false
                        break
                    end
                    y = y - 1
                end
                x = x - 1
            end
            x = SpritePositionsFound[key][3]
            y = SpritePositionsFound[key][4]
            local ContinueWhileLoop = true
            while y >= SpritePositionsFound[key][2] and ContinueWhileLoop do
                x = SpritePositionsFound[key][3]
                while x >= SpritePositionsFound[key][1] and ContinueWhileLoop do
                    local r, g, b, a = self.spritesheet:getPixel(x, y)
                    if r ~= 0 or g ~= 0 or b ~= 0 or a ~= 0 then
                        SpritePositionsFound[key][4] = y
                        ContinueWhileLoop = false
                        break
                    end
                    x = x - 1
                end
                y = y - 1
            end
        end
    else
        print("No GuideColors specified so we're SKIPPING the second loop.")
        self.numberfilename = savefilenumbername
    end
    print("SECOND loop complete! Searching for stragglers under the minimum length and width!")

    -- OKAY! Now that we did that, it's time to go through the minimum sizes allowed!
    -- How do we do that?
    -- First of all, we we need to loop through that entire dictionary, find a sprite
    -- that is UNDER the minimums, and copy the values! Then REMOVE it from the original list!
    -- After that, go through a SECOND loop that scans for the CLOSEST sprite, and adds the
    -- minimum sprite to the closest sprite!
    -- RESTART the loop at 0 and DO IT ALL AGAIN UNTIL NOT ONE REMAINS!!!
    local MinimumX = 0
    local MinimumY = 0
    local MaximumX = 0
    local MaximumY = 0
    local i = 1
    while i <= #SpritePositionsFound do -- {571, 176, 571, 181}
        -- If we find one that is not matching our minimums:
        if SpritePositionsFound[i][3] - SpritePositionsFound[i][1] < MinimumWidth and SpritePositionsFound[i][4] - SpritePositionsFound[i][2] < MinimumHeight then
            -- Now search for the next closest sprite:
            local SmallestDistance = 9999999999999999999999999999999999
            local ClosestSprite = {}
            local i2 = 1
            -- Go through ALL of them again
            while i2 <= #SpritePositionsFound do
                -- Check the distance between... every single sprite...
                local distance = self:_CheckDistance(SpritePositionsFound[i], SpritePositionsFound[i2])
                -- ONLY keep the closest distance:
                if distance < SmallestDistance and not TablesEqual(SpritePositionsFound[i], SpritePositionsFound[i2]) then
                    SmallestDistance = distance
                    ClosestSprite = SpritePositionsFound[i2]
                end
                i2 = i2 + 1
            end

            -- NOW that we got the two closest sprites, find the NEW minimum and maximum values:
            local NewMinimumX, NewMinimumY, NewMaximumX, NewMaximumY
            if SpritePositionsFound[i][1] < ClosestSprite[1] then
                NewMinimumX = SpritePositionsFound[i][1]
            else
                NewMinimumX = ClosestSprite[1]
            end
            if SpritePositionsFound[i][2] < ClosestSprite[2] then
                NewMinimumY = SpritePositionsFound[i][2]
            else
                NewMinimumY = ClosestSprite[2]
            end
            if SpritePositionsFound[i][3] > ClosestSprite[3] then
                NewMaximumX = SpritePositionsFound[i][3]
            else
                NewMaximumX = ClosestSprite[3]
            end
            if SpritePositionsFound[i][4] > ClosestSprite[4] then
                NewMaximumY = SpritePositionsFound[i][4]
            else
                NewMaximumY = ClosestSprite[4]
            end

            -- DO NOT remove the original first value. REPLACE it with the updated sprite location:
            SpritePositionsFound[i] = {NewMinimumX, NewMinimumY, NewMaximumX, NewMaximumY}

            -- Remove the second value from the original sprite sheet
            for index, value in ipairs(SpritePositionsFound) do
                if value == ClosestSprite then
                    table.remove(SpritePositionsFound, index)
                    break -- Stop looping once the item is found and removed
                end
            end

            -- Go all the way back to the beginning and start over. We
            -- start at 0, because it immediately sets it back to 1:
            i = 0
        end
        i = i + 1
    end

    print("FINISHED finding all the sprites, now we'll export the json and save the tables!")

    -- OKAY, so what we do now is sort the values:
    SpritePositionsFound = self:_sortSpritesIntoRows(SpritePositionsFound)

    -- NOW let's create our values!
    self.NumberSprites = {}
    self.NumbersToNames = {}
    self.NamesToNumbers = {}
    self.NameSprites = {}
    for key, value in ipairs(SpritePositionsFound) do
        -- First we record the X, then Y, then Width+1, then Height+1, then default offset values of 0 for X and 0 for Y
        table.insert(self.NumberSprites, {value[1], value[2], (value[3]-value[1])+1, (value[4]-value[2])+1, 0, 0})
        table.insert(self.NumbersToNames, self.numberfilename .. "-" .. key)
        self.NamesToNumbers[self.numberfilename .. "-" .. key] = key
        self.NameSprites[self.numberfilename .. "-" .. key] = {value[1], value[2], (value[3]-value[1])+1, (value[4]-value[2])+1, 0, 0}
    end
    -- NOW it's time to save it!
    self.JsonData = {
        ["NameSprites"] = self.NameSprites,
        ["NumberSprites"] = self.NumberSprites,
        ["NumbersToNames"] = self.NumbersToNames,
        ["NamesToNumbers"] = self.NamesToNumbers,
    }
    SaveJson(self.JsonData, savefilepath)
end
function igeSpritesheetHelper:_CheckDistance(Sprite1, Sprite2)
    local distance = 999999999999999999999999999999999999999999999999999
    -- Go through the ENTIRE all pixels and compare each pixel, BUT 
    -- make sure it's not a background
    local y = Sprite1[2]
    while y <= Sprite1[4] do
        local x = Sprite1[1]
        while x <= Sprite1[3] do
            local r1, g1, b1, a1 = self.spritesheet:getPixel(x, y)
            if r1 > 0 and g1 > 0 and b1 > 0 and a1 > 0 then
                local y2 = Sprite2[2]
                while y2 <= Sprite2[4] do
                    local x2 = Sprite2[1]
                    while x2 <= Sprite2[3] do
                        -- DO NOT check the distance first! Make sure the pixel is NOT the 
                        -- background first!!!:
                        local r2, g2, b2, a2 = self.spritesheet:getPixel(x2, y2)
                        if r2 > 0 and g2 > 0 and b2 > 0 and a2 > 0 then
                            local TestDistance = math.abs(y-y2)+math.abs(x-x2)
                            if distance > TestDistance then
                                distance = TestDistance
                            end
                        end
                        x2 = x2 + 1
                    end
                    y2 = y2 + 1
                end
            end
            x = x + 1
        end
        y = y + 1
    end
    return distance
end
function igeSpritesheetHelper:DeleteBackgrounds(args, backgrounds, ReplaceSpritesheet)
    -- normalize data
    local t = type(args) == "table" and args or {}

    -- Assign Variables
    local savefilepath
    if type(args) == "table" then
        savefilepath = t.savefilepath or t[1]
    else
        savefilepath = args
    end

    local backgrounds = t.backgrounds or t[2] or backgrounds

    if ReplaceSpritesheet == nil then
        ReplaceSpritesheet = t.ReplaceSpritesheet
        if ReplaceSpritesheet == nil then
            ReplaceSpritesheet = t[3]
            if ReplaceSpritesheet == nil then
                ReplaceSpritesheet = true
            end
        end
    end
    
    if endswith(self.filepath, ".png") then
        self.StageOfSpritesheet = self.StageOfSpritesheet + 1
        if savefilepath ~= nil then
            if not endswith(savefilepath, ".png") then
                savefilepath = savefilepath .. ".png"
            end
        end

        if backgrounds == nil then
            local PotentialBackgrounds = {}
            local CorrectBackgroundString = ""
            local x = 0
            local y = 0
            while x < self.SpritesheetWidth do
                local r255, g255, b255, a255 = getPixel255(self.spritesheet, x, y)
                local ColorString = r255 .. "," .. g255 .. "," .. b255
                if PotentialBackgrounds[ColorString] == nil then
                    PotentialBackgrounds[ColorString] = 1
                else
                    PotentialBackgrounds[ColorString] = PotentialBackgrounds[ColorString]+1
                end
                x = x + 1
            end
            x = x - 1
            while y < self.SpritesheetHeight do
                local r255, g255, b255, a255 = getPixel255(self.spritesheet, x, y)
                local ColorString = r255 .. "," .. g255 .. "," .. b255
                if PotentialBackgrounds[ColorString] == nil then
                    PotentialBackgrounds[ColorString] = 1
                else
                    PotentialBackgrounds[ColorString] = PotentialBackgrounds[ColorString]+1
                end
                y = y + 1
            end
            y = y - 1
            while x > 0 do
                local r255, g255, b255, a255 = getPixel255(self.spritesheet, x, y)
                local ColorString = r255 .. "," .. g255 .. "," .. b255
                if PotentialBackgrounds[ColorString] == nil then
                    PotentialBackgrounds[ColorString] = 1
                else
                    PotentialBackgrounds[ColorString] = PotentialBackgrounds[ColorString]+1
                end
                x = x - 1
            end
            while y > 0 do
                local r255, g255, b255, a255 = getPixel255(self.spritesheet, x, y)
                local ColorString = r255 .. "," .. g255 .. "," .. b255
                if PotentialBackgrounds[ColorString] == nil then
                    PotentialBackgrounds[ColorString] = 1
                else
                    PotentialBackgrounds[ColorString] = PotentialBackgrounds[ColorString]+1
                end
                y = y - 1
            end
            CorrectBackgroundString =  getHighestPair(PotentialBackgrounds)
            local OriginalCorrectBackground = split(CorrectBackgroundString, ",")
            for i = 1, #OriginalCorrectBackground do
                OriginalCorrectBackground[i] = tonumber(OriginalCorrectBackground[i])
            end
            backgrounds = {OriginalCorrectBackground}
        end

        local TransparentSpritesheet = love.image.newImageData(self.SpritesheetWidth, self.SpritesheetHeight)
        local y = 0
        while y < self.SpritesheetHeight do
            local x = 0
            while x < self.SpritesheetWidth do
                local r255, g255, b255, a255, r, g, b, a = getPixel255(self.spritesheet, x, y)
                local CopyPixel = true
                for key, color in ipairs(backgrounds) do
                    BR = color[1]
                    BG = color[2]
                    BB = color[3]
                    BA = color[4]
                    if BA ~= nil then
                        if BR == r255 and BG == g255 and BB == b255 and BA == a255 then
                            CopyPixel = false
                        end
                    else
                        if BR == r255 and BG == g255 and BB == b255 then
                            CopyPixel = false
                        end
                    end
                end
                if CopyPixel then
                    TransparentSpritesheet:setPixel(x, y, r, g, b, a)
                end
                x = x + 1
            end
            y = y + 1
        end
        if savefilepath == nil then
            self.transparentfilepath = self.basefilename .. "-" .. self.StageOfSpritesheet .. ".png"
        else
            self.transparentfilepath = savefilepath
        end
        SaveImage(TransparentSpritesheet, self.transparentfilepath)
        if ReplaceSpritesheet then
            self.spritesheet = TransparentSpritesheet
            self.numberfilename = self.transparentfilepath:match("([^/\\]+)%.[^/%.]+$")
        end
        print("NOTE: Successfully deleted the background! Yay!")
    else
        local backgrounds = backgrounds
        local SkipBackgroundRemoving = false
        if backgrounds == nil then
            print("backgrounds is blank so we're finding one")
            backgrounds = {}
            local AllEdgeColors = {}
            -- Loading this image first:
            for key = 1, #self.AllImages do
                local sourceData = love.image.newImageData(self.AllImages[key])
                local width, height = sourceData:getDimensions()
                -- Go through all the edges of the image:
                local x = 0
                local y = 0
                -- Go through the top edge:
                while x < width do
                    -- Get the x and y colors of the pixel
                    local r, g, b, a = getPixel255(sourceData, x, y)
                    -- Add to that color by 1:
                    if AllEdgeColors[r..","..g..","..b..","..a] == nil then
                        AllEdgeColors[r..","..g..","..b..","..a] = 1
                    else
                        AllEdgeColors[r..","..g..","..b..","..a] = AllEdgeColors[r..","..g..","..b..","..a] + 1
                    end
                    x = x + 1
                end
                x = x - 1
                -- Go through the right edge:
                while y < height do
                    -- Get the x and y colors of the pixel
                    local r, g, b, a = getPixel255(sourceData, x, y)
                    -- Add to that color by 1:
                    if AllEdgeColors[r..","..g..","..b..","..a] == nil then
                        AllEdgeColors[r..","..g..","..b..","..a] = 1
                    else
                        AllEdgeColors[r..","..g..","..b..","..a] = AllEdgeColors[r..","..g..","..b..","..a] + 1
                    end
                    y = y + 1
                end
                y = y - 1
                -- Go through the bottom edge:
                while x >= 0 do
                    -- Get the x and y colors of the pixel
                    local r, g, b, a = getPixel255(sourceData, x, y)
                    -- Add to that color by 1:
                    if AllEdgeColors[r..","..g..","..b..","..a] == nil then
                        AllEdgeColors[r..","..g..","..b..","..a] = 1
                    else
                        AllEdgeColors[r..","..g..","..b..","..a] = AllEdgeColors[r..","..g..","..b..","..a] + 1
                    end
                    x = x - 1
                end
                x = x + 1
                -- Go through left edge:
                while y >= 0 do
                    -- Get the x and y colors of the pixel
                    local r, g, b, a = getPixel255(sourceData, x, y)
                    -- Add to that color by 1:
                    if AllEdgeColors[r..","..g..","..b..","..a] == nil then
                        AllEdgeColors[r..","..g..","..b..","..a] = 1
                    else
                        AllEdgeColors[r..","..g..","..b..","..a] = AllEdgeColors[r..","..g..","..b..","..a] + 1
                    end
                    y = y - 1
                end
                y = y + 1
            end
            local key, value = getHighestPair(AllEdgeColors)
            local TempList = split(key, ",")
            r = tonumber(TempList[1])
            g = tonumber(TempList[2])
            b = tonumber(TempList[3])
            a = tonumber(TempList[4])
            table.insert(backgrounds, {r,g,b,a})
            print("INFO: Found background:" .. TableToString(backgrounds))
        end
        if not TablesEqual(backgrounds, {{0, 0, 0, 0}}) then
            self.StageOfSpritesheet = self.StageOfSpritesheet + 1
            if savefilepath == nil then
                savefilepath = self.filepath .. "-" .. self.StageOfSpritesheet
            end
            local NewImagePaths = {}
            for key = 1, #self.AllImages do
                -- First we load the image:
                local sourceData = love.image.newImageData(self.AllImages[key])
                local width, height = sourceData:getDimensions()
                -- Now create a brand new image exactly the same dimensions as the other one
                local TransparentImage = love.image.newImageData(width, height)
                -- Start x and y at 0,0
                local x = 0
                local y = 0
                while y < height do
                    x = 0
                    while x < width do
                        -- Get the pixel colors of x,y
                        local r255, g255, b255, a255 = getPixel255(sourceData,x,y)
                        --Create a variable to check if we found the color:
                        local DrawPixel = true
                        -- Go through every single color in backgrounds
                        for key, color in ipairs(backgrounds) do
                            if color[4] == nil then
                                if r255 == color[1] and g255 == color[2] and b255 == color[3] then
                                    DrawPixel = false
                                end
                            else
                                if r255 == color[1] and g255 == color[2] and b255 == color[3] and a255 == color[4] then
                                    DrawPixel = false
                                end
                            end
                        end
                        -- Draw the pixel if we didn't find it in backgrounds
                        if DrawPixel then
                            setPixel255(TransparentImage,x,y,r255,g255,b255,a255)
                        end
                        x = x + 1
                    end
                    y = y + 1
                end
                -- Now we save the image to the CORRECT path
                local NewPath = replace(self.AllImages[key], self.filepath, savefilepath)
                SaveImage(TransparentImage,NewPath)
                table.insert(NewImagePaths, NewPath)
            end
            self.AllImages = NewImagePaths
            print("SUCCESS: We removed the backgrounds and added a -1 to your folder!")
        else
            print("WARNING: WOAH! Somehow the background looks transparent! We're skipping removing it.")
        end
    end
end
function igeSpritesheetHelper:ExportSprites()
    print("WARNING: You have called ExportSprites() function. This is highly slow for")
    print("games. Sprite sheets are MUCH faster for games. Do not use individual images")
    print("to create a character. I am making this easier with another class object.")
    print("I honestly don't think this function serves a purpose.")
    -- 5. Construct full OS path
    CreateDirectory(self.numberfilename)
    for key, value in pairs(self.NameSprites) do
        self:_ExportSprite(value[1], value[2], value[3], value[4], key .. ".png")
    end
end
function igeSpritesheetHelper:_ExportSprite(quadX, quadY, sliceWidth, sliceHeight, outputFilename)
    -- 2. Create target slice container
    local sliceData = love.image.newImageData(sliceWidth, sliceHeight)
    sliceData:paste(self.spritesheet, 0, 0, quadX, quadY, sliceWidth, sliceHeight)
    
    -- 3. Encode to PNG
    local fileData = sliceData:encode("png")
    -- 4. Get the directory path where main.lua resides
    local dir = love.filesystem.getSource()
    local fullPath = dir .. self.numberfilename .. "/" .. outputFilename
    -- 6. Save using standard Lua file I/O (NOT love.filesystem)
    local file, err = io.open(fullPath, "wb")
    if file then
        file:write(fileData:getString())
        file:close()
    else
        error("Failed to write PNG: " .. tostring(err))
    end
end
function igeSpritesheetHelper:_sortSpritesIntoRows(sprites)
    -- 1. Sort a copy of the list by StartY top-to-bottom first to group vertically
    local sortedList = {}
    for _, sprite in ipairs(sprites) do
        table.insert(sortedList, sprite)
    end
    
    table.sort(sortedList, function(a, b)
        return a[2] < b[2]
    end)

    -- 2. Group sprites into rows based on vertical overlap / proximity
    local rows = {}
    
    for _, sprite in ipairs(sprites) do
        local startX, startY, endX, endY = sprite[1], sprite[2], sprite[3], sprite[4]
        local placed = false

        -- Check existing rows to see if this sprite fits into one of them
        for _, row in ipairs(rows) do
            -- If the sprite's vertical range overlaps significantly with the row's vertical span
            if startY <= row.maxY and endY >= row.minY then
                table.insert(row.sprites, sprite)
                -- Expand the row's vertical boundaries if needed
                row.minY = math.min(row.minY, startY)
                row.maxY = math.max(row.maxY, endY)
                placed = true
                break
            end
        end

        -- If it doesn't fit any existing row, create a new row
        if not placed then
            table.insert(rows, {
                minY = startY,
                maxY = endY,
                sprites = { sprite }
            })
        end
    end

    -- 3. Sort each individual row strictly from left to right by StartX
    for _, row in ipairs(rows) do
        table.sort(row.sprites, function(a, b)
            return a[1] < b[1]
        end)
    end

    -- 4. Flatten the rows back into your original table (or a new sorted list)
    local finalSorted = {}
    -- Sort the rows themselves top-to-bottom by their minY
    table.sort(rows, function(a, b)
        return a.minY < b.minY
    end)

    for _, row in ipairs(rows) do
        for _, sprite in ipairs(row.sprites) do
            table.insert(finalSorted, sprite)
        end
    end

    return finalSorted
end
function igeSpritesheetHelper:AddBackground(args)
    -- This function will be my debugging function that adds a background just so I
    -- can remove it. No purpose.
    -- normalize data
    local t = type(args) == "table" and args or {}
    local background
    if type(args) ~= "nil" then
        if type(args[1]) == "table" then
            background = args[1]
        elseif type(args.background) == "table" then
            background = args.background
        else
            background = args
        end
    else
        background = {0,255,0,255}
    end
    if background[4] == nil then
        background[4] = 255
    end
    if endswith(self.filepath, ".png") then
        print("ADDING BACKGROUND TO SINGLE PNG SPRITESHEET!")
        local y = 0
        while y < self.SpritesheetHeight do
            local x = 0
            while x < self.SpritesheetWidth do
                local r,g,b,a = self.spritesheet:getPixel(x,y)
                if r == 0 and g == 0 and b == 0 and a == 0 then
                    setPixel255(self.spritesheet, x, y, background[1], background[2], background[3], background[4])
                end
                x = x + 1
            end
            y = y + 1
        end
        SaveImage(self.spritesheet, "spritesheet-background.png")
    else
        -- Okay, now that I did one image, I'll go through them all:
        for key = 1, #self.AllImages do
            -- First we load the image:
            local sourceData = love.image.newImageData(self.AllImages[key])
            local width, height = sourceData:getDimensions()
            -- Then paste the image into our new image data:
            local NewImageData = love.image.newImageData(width + 6, height + 6)
            NewImageData:paste(sourceData, 3, 3, 0, 0, width, height)
            -- NOW we go through every single X and Y position
            -- Considering the width and height of the NewImageData
            local x = 0
            local y = 0
            local NewImageWidth, NewImageHeight = NewImageData:getDimensions()
            while y < NewImageHeight do
                x = 0
                while x < NewImageWidth do
                    -- NOW get the pixels of x and y
                    local r, g, b, a = NewImageData:getPixel(x, y)
                    if r == 0 and g == 0 and b == 0 and a == 0 then
                        setPixel255(NewImageData, x, y, background[1], background[2], background[3], background[4])
                    end
                    x = x + 1
                end
                y = y + 1
            end
            local SavePath = replace(self.AllImages[key], self.filepath, self.filepath .. "-background")
            local TempList = split(SavePath, "/")
            table.remove(TempList)
            local DirectoryPath = join(TempList, "/")
            CreateDirectory(DirectoryPath)
            SaveImage(NewImageData, SavePath)
        end
    end
end
function igeSpritesheetHelper:CropImages(args)
    -- This function can only be used on a folder of images.
    -- It is used to crop every single image. This WILL destroy the offsets, but 
    -- don't worry too much. I'm also building a way to restore those offsets.
    local t = type(args) == "table" and args or {}
    local backgrounds = {}
    if args ~= nil and len(args) > 0 then
        if args["backgrounds"] ~= nil then
            backgrounds = args["backgrounds"]
        elseif type(args[1][1]) == "table" then
            backgrounds = args[1]
        elseif type(args[1][1]) == "number" then
            backgrounds = args
        end
    end
    if backgrounds[1] ~= nil then
        sprint("backgrounds1: ", backgrounds)
        self:DeleteBackgrounds{backgrounds=backgrounds}
    else
        print("WARNING: You did not supply a background color. Guessing the background color in Backgrounds()")
        self:DeleteBackgrounds()
    end
    -- Save the number we're on now.
    self.StageOfSpritesheet = self.StageOfSpritesheet + 1
    -- NOW that we deleted the backgrounds, it's time to actually crop the 
    -- images! Go through each image in a for loop
    print("NOW that we deleted the backgrounds, it's time to actually crop the images!")
    local NewImagePaths = {}
    for key = 1, #self.AllImages do
        -- First we load the image:
        local sourceData = love.image.newImageData(self.AllImages[key])
        local width, height = sourceData:getDimensions()
        -- Create placeholder variables for the crop data:
        local LeftX, RightX, TopY, BottomY
        -- Now we find the leftmost X value to crop to:
        local ContinueWhileLoops = true
        -- start x and y at 0, 0
        x = 0
        y = 0
        while x < width and ContinueWhileLoops do
            y = 0
            while y < height and ContinueWhileLoops do
                -- Get the color and check if it's not all zeros.
                local r, g, b, a = sourceData:getPixel(x,y)
                if r > 0 or g > 0 or b > 0 or a > 0 then
                    ContinueWhileLoops = false
                    LeftX = x
                    break
                end
                y = y + 1
            end
            x = x + 1
        end
        -- Now we find the topmost y value to crop to:
        local ContinueWhileLoops = true
        -- start x and y at 0, 0
        x = 0
        y = 0
        while y < height and ContinueWhileLoops do
            x = 0
            while x < width and ContinueWhileLoops do
                -- Get the color and check if it's not all zeros.
                local r, g, b, a = sourceData:getPixel(x,y)
                if r > 0 or g > 0 or b > 0 or a > 0 then
                    ContinueWhileLoops = false
                    TopY = y
                    break
                end
                x = x + 1
            end
            y = y + 1
        end
        -- Now we find the rightmost x value to crop to:
        local ContinueWhileLoops = true
        -- start x and y at the right bottom
        x = width-1
        y = height-1
        while x > 0 and ContinueWhileLoops do
            y = height-1
            while y > 0 and ContinueWhileLoops do
                -- Get the color and check if it's not all zeros.
                local r, g, b, a = sourceData:getPixel(x,y)
                if r > 0 or g > 0 or b > 0 or a > 0 then
                    ContinueWhileLoops = false
                    RightX = x
                    break
                end
                y = y - 1
            end
            x = x - 1
        end
        -- Now we find the bottommost y value to crop to:
        local ContinueWhileLoops = true
        -- start x and y at the right bottom
        x = width-1
        y = height-1
        while y > 0 and ContinueWhileLoops do
            x = width-1
            while x > 0 and ContinueWhileLoops do
                -- Get the color and check if it's not all zeros.
                local r, g, b, a = sourceData:getPixel(x,y)
                if r > 0 or g > 0 or b > 0 or a > 0 then
                    ContinueWhileLoops = false
                    BottomY = y
                    break
                end
                x = x - 1
            end
            y = y - 1
        end
        -- NOW that that is all over, we crop the image to those values!
        local cropWidth  = RightX - LeftX + 1
        local cropHeight = BottomY - TopY + 1
        local croppedData = love.image.newImageData(cropWidth, cropHeight)
        croppedData:paste(sourceData, 0, 0, LeftX, TopY, cropWidth, cropHeight)
        local ImagePath = replace(self.AllImages[key], self.filepath .. "-" .. self.StageOfSpritesheet-1, self.filepath .. "-" .. self.StageOfSpritesheet)
        SaveImage(croppedData, ImagePath)
        table.insert(NewImagePaths, ImagePath)
    end
    self.AllImages = NewImagePaths
end
function igeSpritesheetHelper:ExportSpritesheetFolder(args, filename, style)
    -- padding
    -- NOTE: this is NOT the evenly exporting spritesheet to use in other game
    -- engines like Godot! That one will require me creating another function
    -- to line up the images! This simply packs the images haphazardly into a 
    -- basic sprite sheet. NOT EVEN YET! BUT I'M GETTING THERE!
    -- Normalize all data passed
    local t = type(args) == "table" and args or {}
    -- Assign values provided
    -- padding is how much separation you want there to be between images
    local padding = t.padding or t[1] or args or 2
    
    local filename = t.filename or t[2] or filename or (self.filepath .. ".png")
    -- style means how should the images be organized?
    -- 1 is nice and ordered in rows
    -- 2 is messy but using the minimal space we can find.
    local style = t.style or t[3] or style or 1

    -- The first thing we're gonna do is load ALL the images into memory, because we
    -- will never need their absolute paths again!
    print("Loading images into memory:...")
    local TempImages = {}
    for key = 1, #self.AllImages do
        local sourceData = love.image.newImageData(self.AllImages[key])
        local width, height = sourceData:getDimensions()
        -- Add the padding here so we can set it and forget it!
        -- Also I added this on at the end, the filepath, which we will add to the json
        local StoreFilepath = replace(self.AllImages[key],self.filepath.."/","")
        table.insert(TempImages, {sourceData, width+padding, height+padding, StoreFilepath})
    end
    -- NOW that we loaded all the images into memory, it's time to find the MINIMUM 
    -- size we need to cram all these onto a sprite sheet
    -- In order to do that, we'll get the sizes of all of these images, add them together
    print("calculating minimal SquareSize:...")
    local MinimalArea = 0
    for key = 1, #TempImages do
        local area = (TempImages[key][2]+padding)*(TempImages[key][3]+padding)
        MinimalArea = MinimalArea + area
    end
    -- Okay! That took forever, now, we'll need to get the minimal square size
    -- Which will become the width and height for our new sprite sheet!
    local SquareSize = 0
    while SquareSize^2 < MinimalArea do
        SquareSize = SquareSize + 1
    end
    print("Minimal SquareSize="..SquareSize)
    -- NOW that we got the minimum sizes (these might change) we start pasting images!
    -- (or not the EXACT images yet, but the Top Left, Bottom Right values)
    -- This is the trickiest part yet! Placing the images onto our spritesheet!
    print("NOW! we're running an algorithm to place all the sprites in the minimal area possible!")
    local ImageLocations = {}
    local index = 1
    local x = padding
    local y = padding
    local BreakAllWhileLoops = false
    local StartOver = false
    -- KEEP INCREASING X AND Y until we find a place to put it we haven't used before!
    -- We do NOT need the padding because earlier we factored padding into the image sizes.
    if style == 2 then
        while y < SquareSize and not BreakAllWhileLoops do
            local x = padding
            -- If the SquareSize is not big enough, we'll start all the way over!
            if StartOver == true then
                -- NOW we reset everything and start all the way over!
                ImageLocations = {}
                index = 1
                x = padding
                y = padding
                StartOver = false
            end
            while x < SquareSize and not BreakAllWhileLoops do
                local SkipThisTime = false
                local y2
                local x2
                -- If our images are all complete then:
                if index > #TempImages then
                    BreakAllWhileLoops = true
                    SkipThisTime = true
                    break
                -- Assuming the above didn't trigger:
                else
                    y2 = y+TempImages[index][3]
                    x2 = x+TempImages[index][2]
                    -- Go through all of our previous images, making sure none overlap:
                    for index2, value in pairs(ImageLocations) do
                        -- Check every single hitbox to see if the images are not overlapping:
                        if rectsOverlap(x, y, x2, y2, ImageLocations[index2][1], ImageLocations[index2][2], ImageLocations[index2][3], ImageLocations[index2][4]) then
                            SkipThisTime = true
                        end
                    end
                    -- NOW check if the image is outside of our x boundary:
                    -- Remember, no padding needed! It's factored into the sizes already!
                    if x2 >= SquareSize then
                        SkipThisTime = true
                    end
                    -- NOW check if the image is outside of our y boundary:
                    -- This one is weird. If we ever hit this, then our SquareSize isn't big enough. 
                    -- We increase the SquareSize by ONE and start over!
                    -- Remember, no padding needed! It's factored into the sizes already!
                    if y2 > SquareSize and index <= #TempImages then
                        print("fit: " .. index .. "/" .. #TempImages .. " With SquareSize:" .. SquareSize)
                        -- NOW we reset everything and start all the way over!
                        ImageLocations = {}
                        index = 1
                        x = padding
                        y = padding
                        StartOver = true
                        SkipThisTime = true
                        SquareSize = SquareSize + 1
                    end
                    if not SkipThisTime then
                        ImageLocations[index] = {x,y,x2,y2}
                        index = index + 1
                        --sprint(ImageLocations)
                    end
                end
                x = x + 1
            end
            y = y + 1
        end
    end

    if style == 1 then
        local NextY = 0
        while not BreakAllWhileLoops do
            -- If the SquareSize is not big enough, we'll start all the way over!
            if StartOver == true then
                -- NOW we reset everything and start all the way over!
                ImageLocations = {}
                index = 1
                x = padding
                y = padding
                NextY = 0
                StartOver = false
            end
            local SkipThisTime = false
            local y2
            local x2
            -- If our images are all complete then:
            if index > #TempImages then
                BreakAllWhileLoops = true
                SkipThisTime = true
                break
            -- Assuming the above didn't trigger:
            else
                y2 = y+TempImages[index][3]
                x2 = x+TempImages[index][2]
                -- Go through all of our previous images, making sure none overlap:
                for index2, value in pairs(ImageLocations) do
                    -- Check every single hitbox to see if the images are not overlapping:
                    if rectsOverlap(x, y, x2, y2, ImageLocations[index2][1], ImageLocations[index2][2], ImageLocations[index2][3], ImageLocations[index2][4]) then
                        SkipThisTime = true
                    end
                end
                -- NOW check if the image is outside of our x boundary:
                -- Remember, no padding needed! It's factored into the sizes already!
                if x2 >= SquareSize then
                    SkipThisTime = true
                    -- If the image is outside our boundary, then:
                    -- First go to the next row:
                    y = NextY
                    -- Restart x, but padding minus 1 because at the bottom it just increases
                    -- by one anyway
                    x = padding-1
                end
                -- NOW check if the image is outside of our y boundary:
                -- This one is weird. If we ever hit this, then our SquareSize isn't big enough. 
                -- We increase the SquareSize by ONE and start over!
                -- Remember, no padding needed! It's factored into the sizes already!
                if y2 > SquareSize and index <= #TempImages then
                    --print("fit: " .. index .. "/" .. #TempImages .. " With SquareSize:" .. SquareSize)
                    -- NOW we reset everything and start all the way over!
                    ImageLocations = {}
                    index = 1
                    x = padding-1
                    y = padding
                    NextY = 0
                    StartOver = true
                    SkipThisTime = true
                    SquareSize = SquareSize + 1
                    --error("OUR DEBUG ERROR WAS HIT 2!")
                end
                if not SkipThisTime then
                    --sprint("index:",index,", x1:",x,", y1:",y,", x2:",x2,", y2:",y2)
                    ImageLocations[index] = {x,y,x2,y2}
                    index = index + 1
                    -- This determines what the next row should be:
                    if y2+1 > NextY then
                        NextY = y2+1
                    end
                    --sprint(ImageLocations)
                end
            end
            x = x + 1
        end
    end

    -- NOW that we have all the image locations, we can't place them onto our sprite sheet yet!
    -- First we have to find the maximum Y height!
    print("Cropping and placing images now!")
    local CutoffY = 0
    for key, value in ipairs(ImageLocations) do
        if CutoffY < value[4] then
            CutoffY = value[4]
        end
    end

    --print("FINAL stage, plugging in the sprites to the sprite sheets!")
    --sprint("TempImages[1]:",TempImages[1])
    --sprint("ImageLocations[1]:",ImageLocations[1])
    self.spritesheet = love.image.newImageData(SquareSize, CutoffY)
    -- MyImageData:paste(sourceData, dx, dy, sx, sy, sw, sh)
    --sourceData: the ImageData you’re copying from.
    --dx, dy: the top-left position in MyImageData where the copied pixels go.
    --sx, sy: the top-left position in sourceData to start copying from.
    --sw, sh: the width and height of the rectangle to copy.
    self.JsonData = {["NameSprites"]={}, ["NumberSprites"]={}, ["NumbersToNames"]={}, ["NamesToNumbers"]={}}
    for key = 1, #TempImages do
        self.spritesheet:paste(TempImages[key][1],ImageLocations[key][1],ImageLocations[key][2],0,0,TempImages[key][2],TempImages[key][3])
        -- Don't forget to generate our regular old json file! Also now we REMOVE the padding from the images!
        self.JsonData["NameSprites"][TempImages[key][4]] = {ImageLocations[key][1], ImageLocations[key][2], TempImages[key][2]-padding, TempImages[key][3]-padding, 0, 0}
        self.JsonData["NamesToNumbers"][TempImages[key][4]] = key
        table.insert(self.JsonData["NumberSprites"],{ImageLocations[key][1], ImageLocations[key][2], TempImages[key][2]-padding, TempImages[key][3]-padding, 0, 0})
        table.insert(self.JsonData["NumbersToNames"],TempImages[key][4])

        -- This is for debugging only:
        --local DebugSpritesheet = love.image.newImageData(SquareSize, CutoffY)
        --DebugSpritesheet:paste(TempImages[key][1],ImageLocations[key][1],ImageLocations[key][2],0,0,TempImages[key][2],TempImages[key][3])
        --SaveImage(DebugSpritesheet,filename.."-"..key)
    end
    SaveImage(self.spritesheet,filename)
    SaveJson(self.JsonData,replace(filename,".png",".json"))
end
function igeSpritesheetHelper:stype()
    return "[igeSpritesheetHelper Object]"
end
function igeSpritesheetHelper:ReturnString()
    if self.JsonData then
        JsonDataLoaded = "true"
    else
        JsonDataLoaded = "false"
    end
    return "[igeSpritesheetHelper Object]: MySpritesheet.filepath=\"" .. self.filepath .. "\", self.JsonData loaded:" .. JsonDataLoaded
end
function igeSpritesheetHelper:help()
ReturnString = [[
This is the help manual for igeSpritesheetHelper. This class is a mostly non GUI
programmatic way to detect sprite locations in an uneven sprite sheet, or 
sprites in a giant folder, and turn the folder into a spritesheet!

Eventually I plan to add a sprite sheet aligner for offsets! This will be a manual thing, 
You'll have to use the arrow keys. It will use minimal GUI. But this isn't finished yet!
This will be useful for other game engines like Godot.

I didn't see any free tool to automatically align sprites out there, or do spritesheet stuff.
So I made my own! Here's what it does and how to use it:


MySpritesheet = igeSpritesheetHelper{filepath="spritesheet.png", disclaimer="This spritesheet is not pirated and I have explicit legal permission to use it"}

This line of code loads a spritesheet png from the same folder your main.lua is in.

You can also load a folder of individual images with this, just take off the .png

MySpritesheet = igeSpritesheetHelper{filepath="spritesheet folder", disclaimer="This spritesheet is not pirated and I have explicit legal permission to use it"}



MySpritesheet:CreateJson{savefilepath="spritesheet.json", padding=1, GuideColors={{255,0,0}, {0,255,0}}, MinimumWidth=6, MinimumHeight=6}
(ALL of these arguments can be ignored. They are just to increase accuracy)

savefilepath means where to save the json file.

padding means the space between sprites to detect separated sprites.

GuideColors means you can draw a rectangle around your sprites if some are being stubborn
and one sprite is split into two or more, then draw a rectangle around them
AND make sure that rectangle is only a single color, put the color here
and it will get the accurate sprite, and delete the color.

MinimumWidth and MinimumHeight means the minimum width and height in pixels for your sprites
if a sprite is UNDER these limits, it will be added to the closest sprite.



MySpritesheet:DeleteBackgrounds{savefilepath="spritesheet-nobackground", backgrounds={{255,0,0},{0,255,0}}}

This function removes the backgrounds of an image or folder of images. If you do not provide a 
background or savefilepath, it will try to guess what the background is.

savefilepath is where the output new file is placed

backgrounds is what backgrounds to remove. This format: {{255,0,0},{0,255,0}}



MySpritesheet:ExportSprites()

This function simply exports all the found sprites to a folder of individual images.



MySpritesheet:CropImages{backgrounds={{255,0,0},{0,255,0}}}

This function crops the images of a folder of images, removing their backgrounds as well.

backgrounds is obviously the backgrounds of the images you want to delete.



MySpritesheet:ExportSpritesheetFolder{padding=2, filename="spritesheet-folder.png", style=1}

This exports the spritesheet folder to a single image with all the sprites in the image. It also
generates a json of all the image locations. 

the padding is obviously the space between the images.

the filename is the output png to save the image to.

style means how should the images be organized?
1: this means the most common. Rows of images. Easily remakeable. pretty. The default.
2: this means as small as possible, little space. Not reccommended because the data is hard
to recreate.

]]
    print(ReturnString)
    return ReturnString
end


return igeSpritesheetHelper
