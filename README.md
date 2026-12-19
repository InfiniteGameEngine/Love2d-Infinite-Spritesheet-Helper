# Love2d-Infinite-Spritesheet-Helper
This is an add on for love2d. It deletes the background of sprite sheets, creates a JSON when one does not exist automatically, severely assists with offset values, basically makes sprite sheets way easier. I haven't seen this created yet. AND OBVIOUSLY DON'T USE SPRITE SHEETS YOU DON'T OWN OR HAVE PERMISSION FOR BLAH BLAH BLAH...

I have not finished this yet.

I looked up a sprite sheet splitter for love2d, and was shocked one doesn't already exist. Like, this would be a GREAT thing, why hasn't somebody made this already? It's just part of your basic toolkit. So I used a bunch of algorithms to run through a sprite sheet and find all the sprites.

Also about the custom license, I'm really sorry I couldn't upload this under the MIT license. I really wanted to make it open source, but there is a SPECIFIC GROUP THAT KEEPS TAKING DOWN MY FAVORITE PROJECTS! So I made this as legally safe as I possibly could! HOWEVER the FULL source code is available!

# LICENSE
Copyright (c) 2026 Infinite Game Engine

CUSTOM LICENSE

(SUMMARY: This license is modeled after the MIT Open Source license. The ONLY
TWO DIFFERENCES are conditions you are NOT ALLOWED TO USE THIS SOFTWARE FOR
ILLEGAL INFRINGING OF COPYRIGHT, OR WEAKENING PROTECTIONS TO INFRINGE
COPYRIGHT! You are also NOT allowed to sell the base software with no
additional add ons! You may sell a modified copy that adds new features though,
and are allowed to sell any animations/games/or anything else you make with it)

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software [almost] without restriction, including without limitation
[EXCEPT the ones following below] the rights to use, copy, modify, merge, publish,
distribute, [and/or] sublicense, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

[1.] The above copyright notice and this permission notice, [and the REST of this
license text] shall be included in all copies or substantial portions of the
Software.

[2. You are NOT ALLOWED to use this software to use COPYRIGHTED ASSETS, YOU DO NOT
HAVE EXPLICIT LEGAL PERMISSION TO USE!!! You are NOT allowed to use this software
for copyright infringement, piracy, "fan games" containing assets from other games
YOU DON'T HAVE PERMISSION TO COPY THEIR ASSETS **OR ANYTHING ELSE ILLEGAL FOR THAT
MATTER!!!**]

[3. You ARE allowed to use, copy, modify, merge, publish, distribute, and/or
sublicense the software, almost without restriction, UNLESS you are trying to
REMOVE the anti-piracy protections! You are NOT allowed to bypass the
restrictions created to prevent illegal infringement!]

[4. You are NOT allowed to SELL this software!! This is supposed to be FREE!
HOWEVER, any games or movies or animations made with this software CAN be sold!
Don't make money off my team's free work! BUT if you make modifications to the
software, and add new features, you CAN monetize those, BUT NOT THE BASE SOFTWARE
ITSELF!]

[5. There might be code attached to this LICENSE file. YOU ARE NOT ALLOWED TO EDIT
THAT CODE (unless you're making stronger legal protections)! This code is to STOP
piracy, and copyright infringement, and must be included with the license! It will
be updated over time to provide more and more stronger protections against copyright
infringement! You are allowed to edit ANY OTHER CODE, EXCEPT THE ANTI-PIRACY CODE!
(again, unless you're making stronger legal protections)]

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS
FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR
COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER
IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN
CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.

# Manual:
(open main.lua and run it with love2d in order to use the program and have a tutorial)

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

# sources
(For the demonstration sprite sheet. I'll try to make my own eventually)
https://www.pngfind.com/download/xxJJJR_stick-man-sprite-sheet-png-download-stickman-sprite/
