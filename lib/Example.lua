-- WeedLib by agarv
-- WeedUI is the script hub, WeedLib is the library used, seperate things

local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/agarv-wtf/WeedUI/main/lib/source.lua"))()

local Options = Library.Options

local Window = Library:CreateWindow({
    Title = WeedUI,
    Version = "v1.0",

    -- Set Resizeable to false if you don't want to have in-game resizeable window
    -- Set Draggable to false if you don't want the menu to be draggable
    -- Set AlwaysOnTop to false if you don't want the menu to render above Roblox core blur (executor only)
    -- Set ShowCounter to false if you want to hide the counter on the top-right
    -- Set AddShadow to false if you don't want the menu to cast shadows
    -- Position, Size and AnchorPoint are also valid options, AnchorPoint is default at UDim.new(0.5, 0.5)
})

Window:AddToggle("Toggle1", {
    Text = "Toggle",
    Tooltip = "This is a tooltip",

    -- Everything below is optional, if not used in your script then it uses the settings right now
    Visible = true,
    Default = false,
    Risky = false,
})
