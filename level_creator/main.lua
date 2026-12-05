    wf = require "windfield"
function love.load()
love.graphics.setDefaultFilter("nearest", "nearest") 
song = love.audio.newSource("Kubbi-UpInMyJam.mp3","static")
   world = wf.newWorld(100,100, true)
    world:addCollisionClass("blockup")
    world:addCollisionClass("blockdown")
     back = love.graphics.newImage('back.png')
   
       text = {}
text.default = love.graphics.newFont("fonts/PixelifySans.ttf",30)
love.graphics.setFont(text.default) 

block = {}
block.sprite = love.graphics.newImage("block.png")
block.hover = love.graphics.newImage("hover.png")

block.hitboxupn = {}
block.hitboxdownn = {} 
creatorTools = {}
creatorTools.regularizer = 0.002
creatorTools.blockID = 0
creatorTools.spriteID = 0
decorX = {}
decorY = {}
creatorTools.regularizer = 0.002
btbdX = 0 --bout' to be drawn X
-- this, while using creator tools decorating mode, defines the position of the blocks you see
btbdY = 0 --bout' to be drawn Y
hitboxfile = io.open("hitboxes.txt","w")
graphicsfile = io.open("graphics.txt","w")
xSpam = 0.0001
song:play()
ID = 0
end

function love.update(dt)

 if not song:isPlaying() then
song:play()
end

    if love.keyboard.isDown("escape") then
love.event.quit()
    end
      if creatorTools.regularizer <= 0 and not love.keyboard.isDown("lshift") then
    creatorTools.regularizer = 0.002
  end


mPosX,mPosY = love.mouse.getPosition()

if love.keyboard.isDown("lshift") and creatorTools.regularizer >= 0 then -- level building script, originally human made, but was remade by AI (gemini); i hate doing this; but it was requiring 900+ lines of code to work
    local colWidth = 60
    local rowHeight = 25
    local startX = 180
    local startY = 140

    for j = 0, 6 do
        for i = 0, 6 do
            local x = startX + (j * colWidth)
            local y = startY + (i * rowHeight)

            if mPosX >= x and mPosX < x + colWidth and mPosY >= y and mPosY < y + rowHeight then
                ID = ID + 1
                creatorTools.blockID = creatorTools.blockID + 1
                creatorTools.spriteID = creatorTools.spriteID + 1

                creatorTools.regularizer = creatorTools.regularizer - dt
                --Saving
               hitboxfile:write(tostring('block.hitboxupn'.. creatorTools.blockID..'= world:newRectangleCollider('..x..','..y..' - 5, 60, 10))'))
               hitboxfile:write("\n")
               hitboxfile:write(tostring('block.hitboxupn'..creatorTools.blockID..':setCollisionClass("blockup")'))
               hitboxfile:write("\n")
               hitboxfile:write(tostring('block.hitboxupn'..creatorTools.blockID..':setType("static")'))
               hitboxfile:write("\n")
               hitboxfile:write(tostring('block.hitboxdownn'..creatorTools.blockID..' = world:newRectangleCollider('..x..','..y..' + 5, 60, 10))'))
                hitboxfile:write("\n")
                hitboxfile:write(tostring('block.hitboxdownn'..creatorTools.blockID..':setCollisionClass("blockdown")'))
                hitboxfile:write("\n")
                hitboxfile:write(tostring('block.hitboxdownn'..creatorTools.blockID..':setType("static")'))
                hitboxfile:write("\n")
                --Displaying
   
                 block.hitboxupn[creatorTools.blockID] = world:newRectangleCollider(x, y - 5, colWidth, 10)
                block.hitboxupn[creatorTools.blockID]:setCollisionClass("blockup")
                block.hitboxupn[creatorTools.blockID]:setType("static")
                
                block.hitboxdownn[creatorTools.blockID] = world:newRectangleCollider(x, y + 5, colWidth, 10)
                block.hitboxdownn[creatorTools.blockID]:setCollisionClass("blockdown")
                block.hitboxdownn[creatorTools.blockID]:setType("static")
   

decorX[creatorTools.spriteID] = x
decorY[creatorTools.spriteID] = y
                
                
                --Printing
                print("block.hitboxupn" .. creatorTools.blockID .. " = world:newRectangleCollider(" .. x .. ", " .. y .. "-5, 60, 10)")
                print("block.hitboxupn" .. creatorTools.blockID .. ":setCollisionClass('blockup')")
                print("block.hitboxupn" .. creatorTools.blockID .. ":setType('static')")
                print("block.hitboxdownn" .. creatorTools.blockID .. " = world:newRectangleCollider(" .. x .. ", " .. y .. "+5, 60, 10)")
                print("block.hitboxdownn" .. creatorTools.blockID .. ":setCollisionClass('blockdown')")
                print("block.hitboxdownn" .. creatorTools.blockID .. ":setType('static')")
                
graphicsfile:write(tostring('if i == '.. creatorTools.blockID .. ' then'))
graphicsfile:write("\n")
graphicsfile:write(tostring('love.graphics.draw(block.sprite,'..x..',' ..y..',0,1,1)'))
graphicsfile:write("\n")
graphicsfile:write(tostring('end'))
graphicsfile:write("\n")

                print("if i == " .. creatorTools.blockID .. " then")
                print("love.graphics.draw(block.sprite,"..x.."," ..y..",0,1,1)")
                print("end")
                break 
            end
        end
    end
end

end

function love.draw()
    
    love.graphics.draw(back,0,0,0,10,10)
    local cWidth = 60
    local rHeight = 25
    local stX = 180
    local stY = 140

for p = 1, creatorTools.spriteID do -- decorX & Y was asisted by AI (grok), althought most of this was humanmade
    love.graphics.draw(block.sprite, decorX[p], decorY[p], 0, 1, 1)
end
    for z = 0, 6 do
        for u = 0, 6 do
            local x = stX + (z * cWidth)
            local y = stY + (u * rHeight)

            if mPosX >= x and mPosX < x + cWidth and mPosY >= y and mPosY < y + rHeight then
            love.graphics.draw(block.hover,x,y,0)
                break 
            end
        end
    end

--world:draw()

love.graphics.print("ID "..ID,15,560)
love.graphics.print("Press lshift to place blocks on the designated area",220,560,0,0.4)

end