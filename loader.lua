local repo = "https://raw.githubusercontent.com/agarv-wtf/WeedUI/main/"

local games = {
    ["Criminal_Simulator"] = {GameId = {10769851460}},
}

local cloneref = (cloneref or clonereference or function(instance: any)
	return instance
end)
local supported = false
for gamename, id in games do
    if table.find(id.PlaceId or {}, game.PlaceId) or table.find(id.GameId or {}, game.GameId) then
        supported = true
        local success = pcall(function()
            loadstring(game:HttpGet(repo.."games/"..gamename..".lua"))()
        end)
        if not success then
            local Library = loadstring(game:HttpGet(repo.."WeedLib/source.lua"))()
            Library:Notify({
                Title = "Error",
		        Description = "Failed to load WeedUI, please try again",
		        BigIcon = "rbxassetid://10709753149", 
		        Time = 10, 
		        Closable = true,
            })
        end
        break
    end
end

if not supported then
    local Library = loadstring(game:HttpGet(repo.."WeedLib/source.lua"))()
    Library:Notify({
        Title = "Failed",
	    Description = "Unable to find the script for the game, "..cloneref(game:GetService("MarketplaceService")):GetProductInfo(game.PlaceId).Name,
        BigIcon = "rbxassetid://10709753149", 
		Time = 10, 
		Closable = true,
    })
end
