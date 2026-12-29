-- WeedLib by agarv
-- WeedLib is the UI library, WeedUI is the script hub that uses it
-- this example is ai gen but i fixed like 4 or 5 parts that the ai didnt explain well

local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/agarv-wtf/WeedUI/main/WeedLib/source.lua"))()
local Options = Library.Options

local Window = Library:CreateWindow({
    Title = "WeedUI",
    Version = "v1.0",
    AccentColor = Color3.fromRGB(5, 101, 255),
    -- Size, Position, AnchorPoint, CornerRadius, Scale
    -- Resizeable, Draggable, ShowCounter, AddShadow (all true by default)
})

-- Elements are Page:AddX(Index, Options), Window is the first page
-- Use the returned object, or Library.Options.<Type>.<Index>
-- When using Library.Options.<Type>.<Index>, always add a 's' after the Type so like:
-- Library.Options.Toggles.MyToggle
-- Most rows take Text, Tooltip, Image, Risky and Visible
-- Every element has :Visible(bool)

local Main = Window:AddPage("Main", {Text = "Main"})
local Extra = Main:AddPage("Extra", {Text = "Extra"}) -- Pages can be nested

local Toggle = Main:AddToggle("Toggle1", {
    Text = "Toggle",
    Default = false,
    Callback = function(State) -- Also runs on creation
        print(State)
    end,
})
Toggle:SetValue(true) -- Second argument true = silent
Options.Toggles.Toggle1:Toggle() -- You can use the Options table also
print(Toggle.State)

local Button = Main:AddButton("Button1", {
    Text = "Button",
    Callback = function()
        print("Clicked")
    end,
})
Button:SetCallback(function()
    print("New function")
end)

local Divider = Main:AddDivider("Divider1", {Text = "Values"}) -- Color is optional
Divider:SetText("Settings")
Divider:SetColor(Color3.fromRGB(0, 255, 0))

local Label = Main:AddLabel("Label text", true, "Label1") -- Text, DoesWrap, Index
Label:SetText("<b>Rich text</b> works")
Label:DoesWrap(false)

local Slider = Main:AddSlider("Slider1", {
    Text = "Slider",
    Min = 0,
    Max = 10,
    Default = 5,
    Increment = 0.5,
    Decimals = 1, -- Needed for decimal increments
    Format = "{value}/{max}", -- Also {min} and {percent}
    Callback = print,
})
Slider:Set(7.5) -- Value, Min, Max
print(Slider:Get())

local Input = Main:AddInput("Input1", {
    Text = "Input",
    Placeholder = "Type here",
    ClearTextOnFocus = false,
    Numeric = false, -- Digits only
    MaxCharacters = 20,
    Callback = print, -- Runs on focus lost
})
Input:SetValue("Hello") -- Silent
print(Input:Get())

local Dropdown = Main:AddDropdown("Dropdown1", {
    Text = "Dropdown",
    Values = {"One", "Two", "Three"},
    Default = "One", -- Value, not index
    Searchable = false,
    Multi = false, -- true makes Get and SetValue use lists
    Callback = print,
})
Dropdown:SetValue("Two")
print(Dropdown:Get())

local Picker = Main:AddColorPicker("Color1", {
    Text = "Accent",
    Default = Color3.fromRGB(5, 101, 255),
    Callback = function(Color) -- Runs on apply or SetValue
        Window:SetAccentColor(Color)
    end,
})
Picker:SetValue(Color3.fromRGB(255, 0, 0))
print(Picker:Get())

-- OnChanged works on toggles, sliders, inputs, dropdowns and color pickers
Slider:OnChanged(function(Value)
    print("Also", Value)
end)

Library:Connect(game:GetService("Players").PlayerAdded, print) -- Disconnects on unload

task.spawn(function()
    while not Library.Unloaded do
        if Options.Toggles.Toggle1.State then
            print(Options.Sliders.Slider1:Get())
        end
        task.wait(1)
    end
end)

Library:OnUnload(function()
    Toggle:SetValue(false)
end)

Window:AddButton("Unload", {
    Text = "Unload",
    Risky = true,
    Callback = function()
        Library:Unload()
    end,
})
