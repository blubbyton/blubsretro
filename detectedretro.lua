-- detectedretro — no-cooldown retrofit for Classic Trowel, Swords, Rocket Launcher

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer

repeat
	task.wait()
until LocalPlayer

if not game:IsLoaded() then
	game.Loaded:Wait()
end

if game.PlaceId == 1537690962 then
	game:GetService("TeleportService"):Teleport(17579226768)
	return
end

local CFG = {
	FireInterval = 0.05,
	ScanInterval = 0.5,
	Keybind = "B",
	Enabled = true,
	Tools = {
		ClassicTrowel = "Trowel",
		ClassicSword = "Sword",
		ClassicFirebrand = "Firebrand",
		ClassicIllumina = "Illumina",
		ClassicRocketLauncher = "Rocket Launcher",
	},
	CooldownWords = {
		"cooldown", "cd", "debounce", "lastuse", "lastattack", "lastswing",
		"lastfire", "lastplace", "readyat", "nextuse", "nextfire", "nextattack",
		"timer", "delay", "lasttick", "lasttime",
	},
}

local genv = getgenv()
genv.detectedretro = CFG

if shared.detectedretrostop then
	pcall(shared.detectedretrostop)
end

if shared.detectedretroui then
	pcall(function()
		shared.detectedretroui:Destroy()
	end)
end

local stopped = false
local restored = {}

shared.detectedretrostop = function()
	stopped = true
	for i = #restored, 1, -1 do
		pcall(restored[i])
	end
	table.clear(restored)
end

local function isCooldownName(name)
	if type(name) ~= "string" then
		return false
	end

	local lower = string.lower(name)
	for _, word in ipairs(CFG.CooldownWords) do
		if string.find(lower, word, 1, true) then
			return true
		end
	end

	return false
end

local function scrubFunction(fn, visited, depth)
	if type(fn) ~= "function" or depth > 4 or not debug or not debug.getupvalue then
		return
	end

	if visited[fn] then
		return
	end
	visited[fn] = true

	for index = 1, 256 do
		local name, value = debug.getupvalue(fn, index)
		if name == nil then
			break
		end

		if isCooldownName(name) and type(value) == "number" then
			pcall(function()
				debug.setupvalue(fn, index, 0)
			end)
		elseif type(value) == "table" then
			scrubTable(value, visited, depth + 1)
		elseif type(value) == "function" then
			scrubFunction(value, visited, depth + 1)
		end
	end
end

function scrubTable(tbl, visited, depth)
	if type(tbl) ~= "table" or depth > 4 then
		return
	end

	if visited[tbl] then
		return
	end
	visited[tbl] = true

	for key, value in pairs(tbl) do
		if isCooldownName(key) and type(value) == "number" then
			tbl[key] = 0
		end

		if type(value) == "function" then
			scrubFunction(value, visited, depth + 1)
		elseif type(value) == "table" then
			scrubTable(value, visited, depth + 1)
		end
	end
end

local function scrubInstance(inst, visited)
	if not inst then
		return
	end

	for _, descendant in ipairs(inst:GetDescendants()) do
		if descendant:IsA("LocalScript") or descendant:IsA("ModuleScript") then
			local ok, result = pcall(function()
				return require(descendant)
			end)

			if ok and type(result) == "table" then
				scrubTable(result, visited, 0)
			end
		end

		if descendant:IsA("ValueBase") and isCooldownName(descendant.Name) then
			pcall(function()
				if typeof(descendant.Value) == "number" then
					descendant.Value = 0
				end
			end)
		end
	end

	pcall(function()
		for _, attribute in ipairs(inst:GetAttributes()) do
			if isCooldownName(attribute) and type(inst:GetAttribute(attribute)) == "number" then
				inst:SetAttribute(attribute, 0)
			end
		end
	end)
end

local function scrubTool(tool, visited)
	if not tool then
		return
	end

	scrubInstance(tool, visited)

	pcall(function()
		for _, attribute in ipairs(tool:GetAttributes()) do
			if isCooldownName(attribute) and type(tool:GetAttribute(attribute)) == "number" then
				tool:SetAttribute(attribute, 0)
			end
		end
	end)

	for _, child in ipairs(tool:GetChildren()) do
		if child:IsA("ValueBase") and isCooldownName(child.Name) then
			pcall(function()
				if typeof(child.Value) == "number" then
					child.Value = 0
				end
			end)
		end
	end
end

local Utils = ReplicatedStorage:FindFirstChild("Utils")
local ClassicUtils = Utils and Utils:FindFirstChild("LocalClassicMinigameUtils")
local module = nil

if ClassicUtils then
	local ok, result = pcall(require, ClassicUtils)
	if ok and type(result) == "table" then
		module = result
		scrubTable(module, {}, 0)

		if type(hookfunction) == "function" then
			for key, value in pairs(module) do
				if type(value) == "function" and isCooldownName(key) then
					local original = value
					local hooked = hookfunction(original, function(...)
						local args = { ... }
						local ok2, ret = pcall(original, table.unpack(args, 1, args.n))

						if not ok2 then
							error(ret, 2)
						end

						if type(ret) == "number" then
							return 0
						end

						if type(ret) == "boolean" then
							return true
						end

						return ret
					end)

					restored[#restored + 1] = function()
						hookfunction(hooked, original)
					end
				end
			end
		end
	end
end

local Events = ReplicatedStorage:FindFirstChild("Events")
local PlayerActivesCommand = Events and Events:FindFirstChild("PlayerActivesCommand")

local function getEquippedTool()
	local character = LocalPlayer.Character
	if not character then
		return nil
	end

	return character:FindFirstChildOfClass("Tool")
end

local function fireTool(tool)
	local remoteName = CFG.Tools[tool.Name]
	if not remoteName then
		return
	end

	scrubTool(tool, {})

	if tool.Name == "ClassicRocketLauncher" and module and type(module.FireFunction) == "function" then
		pcall(function()
			local ray = type(module.ToolRaycast) == "function" and module.ToolRaycast(1000) or nil
			if ray and ray.Position then
				module.FireFunction(ray.Position)
			end
		end)
	end

	pcall(function()
		tool:Activate()
	end)

	if PlayerActivesCommand then
		pcall(function()
			PlayerActivesCommand:FireServer({ Name = remoteName })
		end)
	end
end

task.spawn(function()
	while not stopped do
		local visited = {}
		local character = LocalPlayer.Character

		if character then
			scrubInstance(character, visited)
		end

		local backpack = LocalPlayer:FindFirstChildOfClass("Backpack")
		if backpack then
			scrubInstance(backpack, visited)
		end

		if module then
			scrubTable(module, visited, 0)
		end

		task.wait(CFG.ScanInterval)
	end
end)

task.spawn(function()
	while not stopped do
		if CFG.Enabled then
			local tool = getEquippedTool()
			if tool and CFG.Tools[tool.Name] then
				fireTool(tool)
			end
		end

		task.wait(CFG.FireInterval)
	end
end)

local inputConnection = UserInputService.InputBegan:Connect(function(input, processed)
	if processed or input.UserInputType ~= Enum.UserInputType.Keyboard then
		return
	end

	if string.lower(input.KeyCode.Name) == string.lower(CFG.Keybind) then
		CFG.Enabled = not CFG.Enabled
	end
end)

local attributeConnection
if hookmetamethod and getnamecallmethod then
	attributeConnection = hookmetamethod(game, "__namecall", function(self, ...)
		local method = getnamecallmethod()
		local args = { ... }

		if not stopped and CFG.Enabled and method == "FireServer" and self == PlayerActivesCommand then
			local payload = args[1]
			if type(payload) == "table" and type(payload.Name) == "string" then
				for _, remoteName in pairs(CFG.Tools) do
					if payload.Name == remoteName then
						local tool = getEquippedTool()
						if tool then
							scrubTool(tool, {})
						end
						break
					end
				end
			end
		end

		return self[method](self, table.unpack(args, 1, args.n))
	end)
end

shared.detectedretrocleanup = function()
	stopped = true
	pcall(function()
		inputConnection:Disconnect()
	end)
	if attributeConnection then
		pcall(function()
			hookmetamethod(game, "__namecall", attributeConnection)
		end)
	end
	for i = #restored, 1, -1 do
		pcall(restored[i])
	end
	table.clear(restored)
end
