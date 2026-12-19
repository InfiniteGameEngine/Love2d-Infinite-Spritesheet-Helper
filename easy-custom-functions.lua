--[[
Functions syntax:
print(repeatMessage("string", 5))
out: string string string string string

print(stype(variable))
An advanced debugging tool that allows you to determine the type of any variable
returns object, function, list, dictionary, and the typical string, number, boolean,
It's basically super type with an s.

print(len(TableOrString))
This returns the length of a table or string. But be warned, it's slower than #TableOrString
Because this handles edge cases. Do not use unless the built in method fails
 
print(TableToString(MyTable))
Allows you to print tables that actually work. Lua cannot print tables without this.

local MyList = split("1,2,3,4", ",")
Allows you to split a string into a list.

print(join({"Hello", "world"}, " "))
Allows you to join a list into a string

sprint(AddTables({"1", "2"},{"3", "4", "5"}))
Output: {"1", "2", "3", "4", "5"}
Allows you to combine tables into one easily. Also works for dictionaries.

print(GetAverage{1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
Gets the average number, simple. output 5.5

sprint(literally_anything, "this too is fine", another_variable, "connects them all", even_tables)
The most powerful debug function, it's slow, but it can debug any problem in games.
Even prints tables, lists, dictionaries, objects, anything.

local r, g, b, a = getPixel255(imageData, 0, 0)
returns 0-255 numbers of any image data and x and y coordinates. r,g,b,a

setPixel255(imageData, x, y, r, g, b, a)
This goes back to the easy old days of using 255 instead of 0-1

SaveImage(ImageData, ImagePath)
Saves image data to your main.lua directory and then a sub directory, assuming you're
still in development.

local key, value = getHighestPair({1, 2, 3, 4, 50000, 6, 7, 8})
sprint(key, ", ", value)
Gets the highest value and key in a table

SaveJson(myTable, filepath)
Same as save image from above, except with tables. Saves to main.lua directory.

local myTable = LoadJson(filepath)
The exact opposite of SaveJson

CreateDirectory("folderName")
Creates a directory in the main.lua root folder. May be a bit dangerous because it executes
system commands

local MyBoolean = TablesEqual(t1, t2)
Returns true or false for if the values of two tables are equal. Not necessarily the exact 
same table in memory

local MyBoolean = endswith("image.png", ".png")
Returns true or false depending on if the text inputted ends with the ending.
Based on python's endswith

local MyList = getAllFiles("directory")
Gets a list of all the files in the directory of main.lua

print(replace("Hello There!", "There", "World"))
output: Hello World!
This function replaces text within a string. gsub is being weird.


local overlapping = rectsOverlap(r1x1, r1y1, r1x2, r1y2, r2x1, r2y1, r2x2, r2y2)
print("Overlapping:", overlapping) -- true for these coordinates
This function tells if the hitboxes are overlapping.

--]]


io.stdout:setvbuf("no") -- Forces terminal output to show up instantly
json = require("dkjson")


function repeatMessage(text, count)
    local result = ""
    
    for i = 1, count do
        result = result .. text .. " "
    -- We use .. to concatenate strings in Lua
    end
    
    -- Return the final result
    return result
end

--This function returns a value based on if the table is a List or a Dictionary:
function stype(MyThing)
    TypeOfMyThing = type(MyThing)
    if TypeOfMyThing == "table" then
        if type(MyThing.new or (getmetatable(MyThing) and getmetatable(MyThing).new)) == "function" then
            if type(MyThing.stype or (getmetatable(MyThing) and getmetatable(MyThing).stype)) == "function" then
                return MyThing:stype()
            else
                return "[Unnamed Object, missing \"function MyThing:stype()\"]"
            end
        else
            local tracker = 0
            local result = "list"
            for key, value in pairs(MyThing) do
                tracker = tracker + 1
                if tracker ~= key then
                    result = "dictionary"
                    break
                end
            end
            return result
        end
    elseif TypeOfMyThing == "Object" then
        return "object"
    elseif TypeOfMyThing == "string" then
        return "string"
    elseif TypeOfMyThing == "number" then
        return "number"
    elseif TypeOfMyThing == "boolean" then
        return "boolean"
    elseif TypeOfMyThing == "function" then
        return "function"
    elseif TypeOfMyThing == "userdata" then
        return TypeOfMyThing
    end
end

function len(MyVariable)
    local LengthOfVariable = 0
    if type(MyVariable) == "table" then
        for key, value in pairs(MyVariable) do
            LengthOfVariable = LengthOfVariable + 1
        end
        return LengthOfVariable
    elseif type(MyVariable) == "string" then
        return #MyVariable
    end
end

function TableToString(MyTable)
    local TableString = "{"
    if type(MyTable) == "table" then
        local TableType = stype(MyTable)
        local MyTableLength = len(MyTable)
        if TableType == "list" then            
            for key, value in pairs(MyTable) do
                local AddValue = ""
                if type(value) == "string" then
                    AddValue = '"' .. value .. '"'
                elseif type(value) == "number" then
                    AddValue = value
                elseif type(value) == "boolean" then
                    if value then
                        AddValue = "true"
                    else 
                        AddValue = "false"
                    end
                elseif type(value) == "table" then
                    AddValue = TableToString(value)
                elseif type(value) == "userdata" then
                    AddValue = tostring(value)
                else
                    print("UNKNOWN TYPE: " .. type(value))
                end

                if key < MyTableLength then
                    TableString = TableString .. AddValue .. ", "
                else
                    TableString = TableString .. AddValue
                end
            end
            TableString = TableString .. "}"
            return TableString
        elseif TableType == "dictionary" then
            local AllKeys = {}
            -- Sort the keys first.
            for key, value in pairs(MyTable) do
                table.insert(AllKeys, key)
            end
            table.sort(AllKeys)
            local tracker = 0
            for key, value in pairs(AllKeys) do
                tracker = tracker + 1
                local TypeKey = type(value)
                local TypeValue = type(MyTable[value])
                local AddKey
                local AddValue
                if TypeKey == "string" then
                    AddKey = '["' .. value .. '"]'
                elseif TypeKey == "number" then
                    AddKey = value
                elseif TypeKey == "table" then
                    AddKey = TableToString(value)
                end

                if TypeValue == "string" then
                    AddValue = '"' .. MyTable[value] .. '"'
                elseif TypeValue == "number" then
                    AddValue = MyTable[value]
                elseif TypeValue == "boolean" then
                    if MyTable[value] then
                        AddValue = "true"
                    else 
                        AddValue = "false"
                    end
                elseif TypeValue == "table" then
                    AddValue = TableToString(MyTable[value])
                elseif type(value) == "userdata" then
                    AddValue = tostring(MyTable[value])
                else
                    print("UNKNOWN TYPE: " .. TypeValue)
                end

                if tracker < MyTableLength then
                    TableString = TableString .. AddKey .. " = " .. AddValue .. ", "
                else
                    TableString = TableString .. AddKey .. " = " .. AddValue
                end
            end
            TableString = TableString .. "}"
            return TableString
        elseif TableType:lower():find("object", 1, true) then
            local ReturnString2 = ""
            if type(MyTable.ReturnString or (getmetatable(MyTable) and getmetatable(MyTable).ReturnString)) == "function" then
                ReturnString2 = MyTable:ReturnString()
            else
                ReturnString2 = "[[ERROR: this object has no function named ReturnString().]]"
            end
            return ReturnString2
        end
    else
        print()
        print()
        print()
        print()
        print("ERROR: this isn't a table at all. It's " .. type(MyTable) .. " Returning error.")
        print()
        return "ERROR: this isn't a table at all. It's " .. type(MyTable)
    end
end

function split(StringToSplit, SplitValue)
    if StringToSplit ~= nil then
        if SplitValue ~= nil then
            local MyList = {}
            local pattern = "([^" .. SplitValue .. "]+)"    
            for word in string.gmatch(StringToSplit, pattern) do
                table.insert(MyList, word)
            end
            return MyList
        else
            print()
            print()
            print()
            print()
            print("split function ERROR: the 2nd variable SplitValue was empty.")
            print()
            return
        end
    else
        print()
        print()
        print()
        print()
        print("split function ERROR: the 1st variable StringToSplit was empty.")
        print()
        return
    end
end

function join(ListToJoin, JoinValue)
    if ListToJoin ~= nil then
        if JoinValue ~= nil then
            local MyString = ""
            for key, value in pairs(ListToJoin) do
                MyString = MyString .. value .. JoinValue
            end
            return MyString
        else
            print()
            print()
            print()
            print()
            print("join function ERROR: the 2nd variable JoinValue was empty.")
            print()
            return
        end
    else
        print()
        print()
        print()
        print()
        print("join function ERROR: the 1st variable ListToJoin was empty.")
        print()
        return
    end 
end

-- This function adds two tables together:
function AddTables(table1, table2)
    if stype(table2) == "list" then
        for key, value in pairs(table2) do
            table.insert(table1,value)
        end
    else
        for key, value in pairs(table2) do
            if type(value) == "table" and type(table1[key]) == "table" then
                -- Optional: If you want a deep merge (merge nested tables)
                AddTables(table1[key], value)
            else
                table1[key] = value
            end
        end
    end
    return table1
end

function GetAverage(numbers)
    -- Handle empty table to avoid dividing by 0
    if #numbers == 0 then return 0 end

    local sum = 0
    for _, num in ipairs(numbers) do
        sum = sum + num
    end

    return sum / #numbers
end


function sprint(s1, s2, s3, s4, s5, s6, s7, s8, s9, s10, s11, s12, s13, s14, s15, s16, s17, s18, s19, s20, s21, s22, s23, s24, s25, s26, s27, s28, s29, s30, s31, s32, s33, s34, s35, s36, s37, s38, s39, s40, s41, s42, s43, s44, s45, s46, s47, s48, s49, s50, s51, s52, s53, s54, s55, s56, s57, s58, s59, s60, s61, s62, s63, s64, s65, s66, s67, s68, s69, s70, s71, s72, s73, s74, s75, s76, s77, s78, s79, s80, s81, s82, s83, s84, s85, s86, s87, s88, s89, s90, s91, s92, s93, s94, s95, s96, s97, s98, s99, s100)
    args = {s1, s2, s3, s4, s5, s6, s7, s8, s9, s10, s11, s12, s13, s14, s15, s16, s17, s18, s19, s20, s21, s22, s23, s24, s25, s26, s27, s28, s29, s30, s31, s32, s33, s34, s35, s36, s37, s38, s39, s40, s41, s42, s43, s44, s45, s46, s47, s48, s49, s50, s51, s52, s53, s54, s55, s56, s57, s58, s59, s60, s61, s62, s63, s64, s65, s66, s67, s68, s69, s70, s71, s72, s73, s74, s75, s76, s77, s78, s79, s80, s81, s82, s83, s84, s85, s86, s87, s88, s89, s90, s91, s92, s93, s94, s95, s96, s97, s98, s99, s100}
    FinalPrintString = ""
    for key, value in pairs(args) do
        local TypeOfValue = stype(value)
        if TypeOfValue == "string" then
            FinalPrintString = FinalPrintString .. value
        elseif TypeOfValue == "list" or TypeOfValue == "dictionary" or TypeOfValue == "object" then
            FinalPrintString = FinalPrintString .. TableToString(value)
        elseif TypeOfValue == "number" then
            FinalPrintString = FinalPrintString .. tostring(value)
        elseif TypeOfValue == "boolean" then
            if value then
                FinalPrintString = FinalPrintString .. "true"
            else
                FinalPrintString = FinalPrintString .. "false"
            end
        elseif TypeOfValue == "userdata" then
            FinalPrintString = FinalPrintString .. tostring(value)
        elseif string.find(TypeOfValue, "Object", 1, true) then
            if type(value.ReturnString or (getmetatable(value) and getmetatable(value).ReturnString)) == "function" then
                FinalPrintString = FinalPrintString .. value:ReturnString()
            else
                FinalPrintString = FinalPrintString .. "[[ERROR: " .. TypeOfValue .. " does not contain the function \"MyThing:ReturnString()\" we cannot print the string of the object.]]"
            end
        end
    end
    print(FinalPrintString)
end


-- Usage:
--local r, g, b, a = getPixel255(imageData, 0, 0)
function getPixel255(imageData, x, y)
    local r, g, b, a = imageData:getPixel(x, y)
    return math.floor(r * 255 + 0.5), 
           math.floor(g * 255 + 0.5), 
           math.floor(b * 255 + 0.5), 
           math.floor(a * 255 + 0.5),
           r,
           g,
           b,
           a
end

function setPixel255(imageData, x, y, r, g, b, a)
    imageData:setPixel(x, y, r / 255, g / 255, b / 255, (a or 255) / 255)
end

function SaveImage(ImageData, ImagePath)
    if ImageData then
        local fileData = ImageData:encode("png")
        local binaryString = fileData:getString()
        
        -- 2. Dynamically get the CURRENT directory
        local projectDir = love.filesystem.getSource()
        local targetPath = projectDir .. ImagePath
        
        -- 3. Write the file
        local file = io.open(targetPath, "wb")
        if file then
            file:write(binaryString)
            file:close()
        else
            local folderPath = ImagePath:match("^(.*)/")
            CreateDirectory(folderPath)
            local file2 = io.open(targetPath, "wb")
            if file2 then
                file2:write(binaryString)
                file2:close()
            else
                print("Error: Could not write to or create folder:" .. targetPath)
            end
            
        end
    else
        print("\nERROR in SaveImage: The provided first parameter, ImageData, the image we're trying to save, is a nil value, meaning most likely your variable was typed incorrectly, because it doesn't exist.\n")
        error("\nERROR in SaveImage: The provided first parameter, ImageData, the image we're trying to save, is a nil value, meaning most likely your variable was typed incorrectly, because it doesn't exist.")
    end
end

function getHighestPair(tbl)
    local maxKey = nil
    local maxValue = -math.huge -- Start with the lowest possible number

    for key, value in pairs(tbl) do
        if value > maxValue then
            maxValue = value
            maxKey = key
        end
    end

    return maxKey, maxValue
end

function SaveJson(myData, filepath)
    local jsonString = json.encode(myData, { indent = true })
    local filepath = love.filesystem.getSource() .. filepath
    local file, err = io.open(filepath, "w")
    if file then
        file:write(jsonString)
        file:close()
    else
        print("Failed to write file:", err)
    end
end

function LoadJson(filepath)
    local fullPath = love.filesystem.getSource() .. filepath
    local file, err = io.open(fullPath, "r")
    
    if file then
        local contents = file:read("*a") -- Read the entire file
        file:close()
        
        -- Decode JSON string back into a Lua table
        local data, pos, jsonErr = json.decode(contents)
        if jsonErr then
            print("Failed to parse JSON:", jsonErr)
            return nil
        end
        
        return data
    else
        print("Failed to open file for reading:", err)
        return nil
    end
end

function CreateDirectory(folderName)
    local fullPath = love.filesystem.getSource() .. folderName
    -- Detect OS and use appropriate command
    local cmd
    if love.system.getOS() == "Windows" then
        -- Windows uses backslashes and "mkdir"
        fullPath = fullPath:gsub("/", "\\")
        cmd = 'mkdir "' .. fullPath .. '"'
    else
        -- macOS / Linux
        cmd = 'mkdir -p "' .. fullPath .. '"'
    end

    local success, exitType, code = os.execute(cmd)
    if not success then
        print("Failed to create directory.")
    end
end

function TablesEqual(t1, t2)
    if type(t1) ~= 'table' or type(t2) ~= 'table' then
        return false
    end

    for key, value in pairs(t1) do
        if type(value) ~= "table" then
            if t2[key] ~= value then
                return false
            end
        else
            if not TablesEqual(t2[key], value) then
                return false
            end
        end
    end

    for key, value in pairs(t2) do
        if type(value) ~= "table" then
            if t1[key] ~= value then
                return false
            end
        else
            if not TablesEqual(t1[key], value) then
                return false
            end
        end
    end

    return true
end

function endswith(MyString, ending)
    if type(MyString) == "string" then
        return ending == "" or MyString:sub(-#ending) == ending
    else
        print("ERROR: In the function endswith(MyString, ending) you called, you placed a NON string value into MyString")
        error("ERROR: In the function endswith(MyString, ending) you called, you placed a NON string value into MyString. Crashing now:")
    end
end


function getAllFiles(dir, filesList)
    local filesList = filesList or {}
    local items = love.filesystem.getDirectoryItems(dir)
    for _, item in ipairs(items) do
        local fullPath = (dir == "" or dir == ".") and item or (dir .. "/" .. item)
        local info = love.filesystem.getInfo(fullPath)

        if info then
            if info.type == "directory" then
                getAllFiles(fullPath, filesList)
            elseif info.type == "file" then
                table.insert(filesList, fullPath)
            end
        end
    end

    return filesList
end

function replace(MainString, OriginalSubstring, SubstringReplaceWith)
    -- Escape Lua pattern characters so OriginalSubstring is matched literally.
    local pattern = OriginalSubstring:gsub("([%^$%(%)%%%.%[%]%*%+%-%?])", "%%%1")

    -- Escape % so the replacement is inserted literally.
    local replacement = SubstringReplaceWith:gsub("%%", "%%%%")

    return (MainString:gsub(pattern, replacement))
end


function rectsOverlap(ax1, ay1, ax2, ay2, bx1, by1, bx2, by2)
    return ax1 <= bx2 and ax2 >= bx1 and ay1 <= by2 and ay2 >= by1
end

