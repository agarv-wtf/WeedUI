-- WeedLib by agarv
-- WeedUI is the script hub, WeedLib is the library used, seperate things
-- I USED AI TO MAKE THE EXAMPLE SCRIPT SO DONT GET MAD IF ITS UNCLEAR

local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/agarv-wtf/WeedUI/main/lib/source.lua"))()

local Options = Library.Options
local Toggles = Options.Toggles

local Window = Library:CreateWindow({
    Title = "WeedUI",
    Version = "v1.0",
    AccentColor = Color3.fromRGB(5, 101, 255),

    -- Set Resizeable to false if you don't want to have in-game resizeable window
    -- Set Draggable to false if you don't want the menu to be draggable
    -- Set ShowCounter to false if you want to hide the counter on the top-right
    -- Set AddShadow to false if you don't want the menu to cast shadows
    -- Scale, CornerRadius, Position, Size and AnchorPoint are also valid options
    -- AnchorPoint defaults to Vector2.new(0.5, 0.5)
})

-- You can call every Add function on Window (the first page) or on any page you make
-- The first argument is the index, used to get the element later from Library.Options

-- Page:AddPage(Index, Options)
local Main = Window:AddPage("Main", {
    Text = "Main",
    Tooltip = "Opens the main page",
})

local Settings = Window:AddPage("Settings", {
    Text = "Settings",
})

-- Page:AddToggle(Index, Options)
Main:AddToggle("Toggle1", {
    Text = "Toggle",
    Tooltip = "This is a tooltip",

    -- Everything below is optional
    Visible = true,
    Default = false,
    Risky = false, -- Makes the text red
    Image = "rbxassetid://10709790644", -- Icon next to the text

    -- Also runs once when the toggle is created
    Callback = function(State)
        print("Toggle1:", State)
    end,
})

-- OnChanged adds another function, the original Callback still runs
Toggles.Toggle1:OnChanged(function(State)
    print("Toggle1 changed:", State)
end)

Toggles.Toggle1:SetValue(true) -- Pass true as the second argument to skip the callbacks
Toggles.Toggle1:Toggle() -- Flips it
print(Toggles.Toggle1.State)

-- Page:AddButton(Index, Options)
local Button = Main:AddButton("Button1", {
    Text = "Button",
    Tooltip = "Click me",
    Callback = function()
        print("Clicked")
    end,
})

-- Replaces the function the button runs
Button:SetCallback(function()
    print("New callback")
end)

-- Page:AddDivider(Index, Options)
Main:AddDivider("Divider1", {
    Text = "Divider",
    -- Color = Color3.fromRGB(255, 0, 0), -- Follows the accent color if not set
})

Options.Dividers.Divider1:SetText("Elements")

-- Page:AddLabel(Text, DoesWrap, Index)
Main:AddLabel("This is a label")
Main:AddLabel("This is a long label that wraps onto more than one line", true, "Label1")

Options.Labels.Label1:SetText("Labels support <b>rich text</b>")

-- Page:AddSlider(Index, Options)
Main:AddSlider("Slider1", {
    Text = "Slider",
    Min = 0,
    Max = 100,
    Default = 50,
    Increment = 1,
    Decimals = 0,
    Format = "{value}/{max}", -- {value}, {min}, {max} and {percent} work

    Callback = function(Value)
        print("Slider1:", Value)
    end,
})

Options.Sliders.Slider1:Set(75) -- Set(Value, Min, Max), Min and Max are optional
print(Options.Sliders.Slider1:Get())

-- Page:AddInput(Index, Options)
Main:AddInput("Input1", {
    Text = "Input",
    Default = "",
    Placeholder = "Type here",
    Numeric = false, -- Only allows digits
    ClearTextOnFocus = true,
    MaxCharacters = 20,

    -- Runs when the box loses focus
    Callback = function(Text)
        print("Input1:", Text)
    end,
})

Options.Inputs.Input1:SetValue("Hello") -- Doesn't run the callback
print(Options.Inputs.Input1:Get())

-- Page:AddDropdown(Index, Options)
Main:AddDropdown("Dropdown1", {
    Text = "Dropdown",
    Values = {"One", "Two", "Three"},
    Default = "One", -- Must be the value itself, not a number index
    Searchable = false,

    Callback = function(Value)
        print("Dropdown1:", Value)
    end,
})

Options.Dropdowns.Dropdown1:SetValue("Two")

Main:AddDropdown("Dropdown2", {
    Text = "Multi Dropdown",
    Values = {"Red", "Green", "Blue"},
    Default = {"Red", "Blue"},
    Multi = true, -- Get returns a list of the selected values
    Searchable = true,

    Callback = function(Values)
        print("Dropdown2:", table.concat(Values, ", "))
    end,
})

-- Page:AddColorPicker(Index, Options)
Settings:AddColorPicker("AccentPicker", {
    Text = "Accent Color",
    Default = Color3.fromRGB(5, 101, 255),

    -- Runs when apply is pressed or SetValue is used
    Callback = function(Color)
        Window:SetAccentColor(Color)
    end,
})

print(Options.ColorPickers.AccentPicker:Get())



-- Every element and page can be hidden or shown with Visible
Button:Visible(false)
Button:Visible(true)


-- WAYS TO USE ELEMENTS

-- 1. Save what Add returns
local Page = Window:AddPage("Guide", {Text = "Guide"})

local Toggle = Page:AddToggle("GuideToggle", {Text = "Guide Toggle"})
Toggle:SetValue(true)

-- 2. Get it from the Options table by its index, from anywhere in your script
Library.Options.Toggles.GuideToggle:SetValue(false)

-- Window.Options is the same table
Window.Options.Toggles.GuideToggle:Toggle()

-- 3. Shorten the path with a local
local Sliders = Library.Options.Sliders
Page:AddSlider("GuideSlider", {Text = "Guide Slider"})
Sliders.GuideSlider:Set(25)

-- Every table inside Library.Options:
-- Pages, Toggles, Buttons, Dividers, Labels, Sliders, Inputs, Dropdowns, ColorPickers

-- Indexes must be unique per type, reusing one replaces the old entry in the table
-- Use brackets for indexes with spaces
Page:AddToggle("Kill All", {Text = "Kill All"})
Library.Options.Toggles["Kill All"]:SetValue(true)

-- PAGES

-- Pages are stored in Options too, so you can add to them later
Library.Options.Pages.Guide:AddButton("GuideButton", {Text = "Added Later"})

-- Pages can go inside other pages
local SubPage = Page:AddPage("GuideSub", {Text = "Sub Page"})
SubPage:AddLabel("This page is inside Guide")

-- Hides or shows the row that opens the page
SubPage:Visible(false)
SubPage:Visible(true)

-- READING VALUES

print(Library.Options.Toggles.GuideToggle.State) -- true / false
print(Sliders.GuideSlider:Get()) -- number

-- Inputs:    Options.Inputs.Index:Get()        string
-- Dropdowns: Options.Dropdowns.Index:Get()     value, or a list if Multi
-- Colors:    Options.ColorPickers.Index:Get()  Color3

-- USING VALUES IN A LOOP

Page:AddToggle("GuideLoop", {Text = "Loop"})

task.spawn(function()
    while Library.ScreenGui.Parent do
        if Library.Options.Toggles.GuideLoop.State then
            print(Sliders.GuideSlider:Get())
        end
        task.wait(1)
    end
end)

-- CALLBACK OR ONCHANGED

-- Callback is set when you create the element
-- OnChanged adds another function later, so UI and logic can be kept apart
-- Works on Toggles, Sliders, Inputs, Dropdowns and ColorPickers
Sliders.GuideSlider:OnChanged(function(Value)
    print("Slider is now", Value)
end)




Settings:AddButton("Unload", {
    Text = "Unload",
    Risky = true,
    Callback = function()
        Library.ScreenGui:Destroy()
    end,
})
