local WeedLib = loadstring(game:HttpGet("https://raw.githubusercontent.com/agarv-wtf/WeedUI/main/WeedLib/source.lua"))()
local Options = WeedLib.Options
local Pages = Options.Pages
local Window = WeedLib:CreateWindow({
	Title = "WeedUI",
	Version = WeedLib.WeedUI.Version,
	AddSettingsTemplate = true,
})
local cloneref = (cloneref or clonereference or function(instance: any) return instance end)
local Players = cloneref(game:GetService("Players"))
local Workspace = cloneref(game:GetService("Workspace"))
local ReplicatedStorage = cloneref(game:GetService("ReplicatedStorage"))
local ReplicatedFirst = cloneref(game:GetService("ReplicatedFirst"))
local RunService = cloneref(game:GetService("RunService"))
local UserInputService = cloneref(game:GetService("UserInputService"))
local ContextActionService = cloneref(game:GetService("ContextActionService"))
local TweenService = cloneref(game:GetService("TweenService"))
local GuiService = cloneref(game:GetService("GuiService"))
local StarterGui = cloneref(game:GetService("StarterGui"))
local StarterPack = cloneref(game:GetService("StarterPack"))
local StarterPlayer = cloneref(game:GetService("StarterPlayer"))
local CoreGui = cloneref(game:GetService("CoreGui"))
local Lighting = cloneref(game:GetService("Lighting"))
local Teams = cloneref(game:GetService("Teams"))
local CollectionService = cloneref(game:GetService("CollectionService"))
local PathfindingService = cloneref(game:GetService("PathfindingService"))
local PhysicsService = cloneref(game:GetService("PhysicsService"))
local ProximityPromptService = cloneref(game:GetService("ProximityPromptService"))
local TextChatService = cloneref(game:GetService("TextChatService"))
local TextService = cloneref(game:GetService("TextService"))
local TeleportService = cloneref(game:GetService("TeleportService"))
local HttpService = cloneref(game:GetService("HttpService"))
local MarketplaceService = cloneref(game:GetService("MarketplaceService"))
local LocalizationService = cloneref(game:GetService("LocalizationService"))
local SoundService = cloneref(game:GetService("SoundService"))
local Debris = cloneref(game:GetService("Debris"))
local Stats = cloneref(game:GetService("Stats"))
local LogService = cloneref(game:GetService("LogService"))
local RbxAnalyticsService = cloneref(game:GetService("RbxAnalyticsService"))
local VirtualUser = cloneref(game:GetService("VirtualUser"))
local VirtualInputManager = cloneref(game:GetService("VirtualInputManager"))
local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local HRP = Character:WaitForChild("HumanoidRootPart")
local Humanoid = Character:WaitForChild("Humanoid")
LocalPlayer.CharacterAdded:Connect(function(NewCharacter)
	Character = NewCharacter
	HRP = NewCharacter:WaitForChild("HumanoidRootPart")
	Humanoid = NewCharacter:WaitForChild("Humanoid")
end)
local function inst(_Class, _Props)
	local _Obj = Instance.new(_Class)
	for __Property, __Value in _Props do
		_Obj[__Property] = __Value
	end
	return _Obj
end
local function tween(_Object, _Duration, _Style, _Direction, _Properties)
	local _Tween = TweenService:Create(_Object, TweenInfo.new(
		_Duration or 0.3,
		_Style and (Enum.EasingStyle[_Style] :: Enum.EasingStyle) or Enum.EasingStyle.Quad,
		_Direction and (Enum.EasingDirection[_Direction] :: Enum.EasingDirection) or Enum.EasingDirection.Out),
		_Properties)
		_Tween:Play()
	return _Tween
end
WeedLib:OnUnload(function()
	for _, Toggle in Options.Toggles do
		Toggle:SetValue(false)
	end
end)




local rfolder = ReplicatedStorage.Remotes
local remotes = {
	lootrelease = rfolder.LootRelease,
	breathing = rfolder.Breathing,
	lootgrab = rfolder.LootGrab,
	stash = rfolder.Hotbar,
}
local hotbarui = LocalPlayer.PlayerGui.Hotbar
local hotbarcount = 0
local function updatehotbarslotscount()
	local _count = 0
	for _, slot in hotbarui.Slots:GetChildren() do
		if slot.ClassName == "TextButton" then
			_count = _count + 1
		end
	end
	hotbarcount = _count
end
updatehotbarslotscount()
hotbarui.Slots.ChildAdded:Connect(updatehotbarslotscount)
hotbarui.Slots.ChildRemoved:Connect(updatehotbarslotscount)
local function slotsleft()
	local _count = 0
	for _, slot in hotbarui.Slots:GetChildren() do
		if slot.ClassName == "TextButton" then
			if not slot.JournalBook.Visible and not slot.MapScroll.Visible and not slot.MoneyBag.Visible and not slot.View.Visible then
				_count = _count + 1
			end
		end
	end
	return _count
end

local function getinrangeloot()
	local loot = {}
	local hrp = game.Players.LocalPlayer.Character.HumanoidRootPart
	for _, item in Workspace.Loot:GetChildren() do
		local mag = (hrp.Position - item:GetPivot().Position).Magnitude
		if mag <= 12 then
			table.insert(loot, {
				Item = item,
				Distance = mag
			})
		end
	end
	table.sort(loot, function(a, b)
		return a.Distance < b.Distance
	end)
	local sorted = {}
	for _, v in loot do
		table.insert(sorted, v.Item)
	end
	return sorted, #sorted
end



Window:AddPage("ESP", {Text = "ESP"})




local AutoStashLoot = false
local StashingLoot = {}

Window:AddToggle("2", {
    Text = "Auto Stash Loot",
    Tooltip = "Automatically stashes loot nearby. (12 stud range)",
    Callback = function(state)
        AutoStashLoot = state

        if state then
            task.spawn(function()
                while AutoStashLoot do
                    if slotsleft() > 0 then
                        local items = getinrangeloot()
                        local item = items[1]

                        if item and not StashingLoot[item]
                        and item.Parent == Workspace.Loot
                        and item:GetAttribute("Value") >= Options.Sliders.AutoStashLimit.Value
                        and item:GetAttribute("Weight") == 1
                        and item.Name ~= "Stone" then

                            StashingLoot[item] = true

                            local iteminfo = {
                                DisplayName = item:GetAttribute("DisplayName"),
                                Value = tostring(item:GetAttribute("Value")),
                            }

                            remotes.lootgrab:FireServer(item)

                            local start = os.clock()

                            repeat
                                if slotsleft() <= 0 then break end
                                remotes.stash:FireServer("Stash")
                                task.wait(0.01)
                            until item.Parent ~= Workspace.Loot
                                or not AutoStashLoot
                                or os.clock() - start > 1

                            if item.Parent ~= Workspace.Loot then
                                WeedLib:Notify({
                                    Title = "Auto Stash Tool",
                                    Description = "Stashed "..iteminfo.DisplayName..", $"..iteminfo.Value
                                })
                            end

                            StashingLoot[item] = nil
                        else
                            task.wait(0.05)
                        end
                    else
                        task.wait(0.05)
                    end
                end
            end)
        end
    end
})
Window:AddSlider("AutoStashLimit", {
	Text = "Auto Stash Minim Value",
	Max = 1000,
	Tooltip = "The minimum value Auto Stash Loot stashes."
})






Window:AddButton("DropAllLoots", {
	Text = "Drop all Loot",
	Tooltip = "Automatically drops all loot in your hotbar.",
	Callback = function()
		for _, item in LocalPlayer.Backpack:GetChildren() do
			if item:GetAttribute("Item_Stolen") then
				repeat
					if item.Parent == LocalPlayer.Backpack then
						Humanoid:EquipTool(item)
						task.wait(0.04)
					end
					remotes.lootrelease:FireServer()
					task.wait(0.01)
				until item.Parent ~= Humanoid.Parent and item.Parent ~= LocalPlayer.Backpack
			end
		end
	end,
})






local AutoPromptInteract = false
local APIConnection
Window:AddToggle("5", {
    Text = "Instant Interact",
    Tooltip = "Automatically triggers prompts when you interact. Pick Lock doesn't work for some reason.",
    Callback = function(state)
        AutoPromptInteract = state

        if APIConnection then
            APIConnection:Disconnect()
            APIConnection = nil
        end

        if state then
            APIConnection = ProximityPromptService.PromptButtonHoldBegan:Connect(function(prompt)
				if prompt.ObjectText == "Lock" and prompt.ActionText == "Pick Lock" then return end
                fireproximityprompt(prompt)
            end)
        end
    end
})
local FastSneak = false
Window:AddToggle("FastSneak", {
	Text = "Fast Sneak",
	Tooltip = "Makes your movement speed, while sneaking, faster.",
	Callback = function(state)
		FastSneak = state
	end
})

WeedLib:Connect(RunService.Heartbeat, function(Delta)
	if not FastSneak or not Character or not Humanoid then return end
	if Character:GetAttribute("Sneaking") ~= true then return end
	Character:PivotTo(Character:GetPivot() + Humanoid.MoveDirection * 14 * Delta)
end)


































Pages.ESP:AddDivider("101", {Text = "ESP"})

local ESPNPCs = false
local ESPGuards = false
local ESPLoot = false
local ESPPolice = false
local ShowLootValue = false


Pages.ESP:AddToggle("ESPNPCs", {
	Text = "Highlight NPCs",
	Tooltip = "Shows all NPCs through walls.",
	Callback = function(state)
		ESPNPCs = state

	end,
})
Pages.ESP:AddToggle("ESPGuards", {
	Text = "Highlight Guards",
	Tooltip = "Shows all Guards through walls.",
	Callback = function(state)
		ESPGuards = state
	end,
})
Pages.ESP:AddToggle("ESPPolice", {
	Text = "Highlight Police",
	Tooltip = "Shows all Police through walls.",
	Callback = function(state)
		ESPPolice = state
	end,
})
Pages.ESP:AddToggle("ESPLoot", {
	Text = "Highlight Loot",
	Tooltip = "Shows all Loot through walls.",
	Callback = function(state)
		ESPLoot = state
	end,
})
Pages.ESP:AddToggle("ShowLootValue", {
	Text = "Show Loot Value",
	Tooltip = "Shows the value of the loot in text.",
	Callback = function(state)
		ShowLootValue = state
	end,
})




Pages.ESP:AddDivider("6767", {Text = "Colors"})
Pages.ESP:AddColorPicker("ESPNPCsColor", {Text = "NPCs Color", Default = Color3.fromRGB(255, 255, 255)})
Pages.ESP:AddColorPicker("ESPGuardsColor", {Text = "Guards Color", Default = Color3.fromRGB(255, 0, 0)})
Pages.ESP:AddColorPicker("ESPPoliceColor", {Text = "Police Color", Default = Color3.fromRGB(0, 0, 255)})
Pages.ESP:AddColorPicker("ESPLootColor", {Text = "Loot Color", Default = Color3.fromRGB(0, 255, 0)})


local function addhighlight(obj, color)
	inst("Highlight", {
		FillColor = color,
		FillTransparency = 0.8,
		OutlineTransparency = 0.5,
		OutlineColor = color,
		Parent = obj,
	})
end

local Highlights = {}

local function UpdateEsp(Folder, Enabled, Color, Range)
	for _, Obj in Folder:GetChildren() do
		if Obj.Name == "Stone" then continue end
		local Show = Enabled
		if Show and Range then
			Show = Character ~= nil and (Character:GetPivot().Position - Obj:GetPivot().Position).Magnitude <= Range
		end

		local Highlight = Highlights[Obj]
		if Show then
			if not Highlight or Highlight.Parent ~= Obj then
				addhighlight(Obj, Color)
				Highlight = Obj:FindFirstChildOfClass("Highlight")
				Highlights[Obj] = Highlight
			end
			Highlight.FillColor = Color
			Highlight.OutlineColor = Color
		elseif Highlight then
			Highlight:Destroy()
			Highlights[Obj] = nil
		end
	end
end

task.spawn(function()
	while not WeedLib.Unloaded do
		UpdateEsp(Workspace.Npcs, ESPNPCs, Options.ColorPickers.ESPNPCsColor.Value)
		UpdateEsp(Workspace.Guards, ESPGuards, Options.ColorPickers.ESPGuardsColor.Value)
		UpdateEsp(Workspace.Police, ESPPolice, Options.ColorPickers.ESPPoliceColor.Value)
		UpdateEsp(Workspace.Loot, ESPLoot, Options.ColorPickers.ESPLootColor.Value, 150)
		for Obj, Highlight in Highlights do
			if not Obj:IsDescendantOf(Workspace) then
				Highlight:Destroy()
				Highlights[Obj] = nil
			end
		end
		task.wait(0.5)
	end
	for _, Highlight in Highlights do
		Highlight:Destroy()
	end
	table.clear(Highlights)
end)



local Labels = {}

local function RemoveLabel(Obj)
	if Labels[Obj] then
		Labels[Obj]:Destroy()
		Labels[Obj] = nil
	end
end

WeedLib:Connect(RunService.RenderStepped, function()
	local Character = LocalPlayer.Character

	for Obj in Labels do
		if not ShowLootValue or Obj.Parent ~= Workspace.Loot then
			RemoveLabel(Obj)
		end
	end

	if not ShowLootValue or not Character then return end

	for _, Loot in Workspace.Loot:GetChildren() do
		if Loot.Name == "Stone" then continue end
		local Position = Loot:GetPivot().Position
		local Point, OnScreen = Workspace.CurrentCamera:WorldToViewportPoint(Position)

		if OnScreen and (Character:GetPivot().Position - Position).Magnitude <= 150 then
			local Label = Labels[Loot]
			if not Label then
				Label = Drawing.new("Text")
				Label.Size = 14
				Label.Center = true
				Label.Outline = true
				Labels[Loot] = Label
			end
			Label.Text = tostring(Loot:GetAttribute("Value"))
			Label.Position = Vector2.new(Point.X, Point.Y - 7)
			Label.Color = Options.ColorPickers.ESPLootColor.Value
			Label.Visible = true
		else
			RemoveLabel(Loot)
		end
	end
end)

WeedLib:OnUnload(function()
	for Obj in Labels do
		RemoveLabel(Obj)
	end
end)
