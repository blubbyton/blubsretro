-- detectedretro — full cooldown bypass for Classic Trowel, Swords, Rocket Launcher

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
	Enabled = true,
	FireInterval = 0.01,
	ScanInterval = 0.05,
	Burst = 4,
	ClockSpeed = 60,
	BypassClock = true,
	BypassRemote = true,
	BypassReloadWait = true,
	Keybind = "B",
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
		"timer", "delay", "lasttick", "lasttime", "lastactivate", "throttle",
		"reload", "reloading", "reloadtime", "nextreload", "lastreload",
	},
	BlockedWords = {
		"reloading", "isreloading", "reload", "oncooldown", "cooling",
		"cooldownactive", "busy", "locked", "disabled",
	},
	ReadyWords = {
		"reloaded", "reloadcomplete", "reloadfinished", "loaded", "ready",
		"canfire", "canshoot", "canattack", "canuse", "canreload", "full",
	},
}

local genv = getgenv()
genv.detectedretro = CFG

if shared.detectedretrostop then
	pcall(shared.detectedretrostop)
end

if shared.detectedretrocleanup then
	pcall(shared.detectedretrocleanup)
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
	if type(fn) ~= "function" or depth > 5 or not debug or not debug.getupvalue then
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
	if type(tbl) ~= "table" or depth > 5 then
		return
	end

	if visited[tbl] then
		return
	end
	visited[tbl] = true

	for key, value in pairs(tbl) do
		if isCooldownName(key) and type(value) == "number" then
			tbl[key] = 0
		elseif isBlockedStateName(key) and type(value) == "boolean" then
			tbl[key] = false
		elseif isReadyStateName(key) and type(value) == "boolean" then
			tbl[key] = true
		end

		if type(value) == "function" then
			scrubFunction(value, visited, depth + 1)
		elseif type(value) == "table" then
			scrubTable(value, visited, depth + 1)
		end
	end
end

local function matchesAny(name, words)
	if type(name) ~= "string" then
		return false
	end

	local lower = string.lower(name)
	for _, word in ipairs(words) do
		if string.find(lower, word, 1, true) then
			return true
		end
	end

	return false
end

local function isReadyStateName(name)
	return matchesAny(name, CFG.ReadyWords)
end

local function isBlockedStateName(name)
	if isReadyStateName(name) then
		return false
	end

	return matchesAny(name, CFG.BlockedWords)
end

local function zeroCooldownProps(inst)
	if not inst then
		return
	end

	pcall(function()
		for _, attribute in ipairs(inst:GetAttributes()) do
			local value = inst:GetAttribute(attribute)
			if isCooldownName(attribute) and type(value) == "number" then
				inst:SetAttribute(attribute, 0)
			elseif isBlockedStateName(attribute) and type(value) == "boolean" then
				inst:SetAttribute(attribute, false)
			elseif isReadyStateName(attribute) and type(value) == "boolean" then
				inst:SetAttribute(attribute, true)
			end
		end
	end)

	pcall(function()
		for _, child in ipairs(inst:GetChildren()) do
			if child:IsA("ValueBase") then
				if isCooldownName(child.Name) and typeof(child.Value) == "number" then
					child.Value = 0
				elseif isBlockedStateName(child.Name) and typeof(child.Value) == "boolean" then
					child.Value = false
				elseif isReadyStateName(child.Name) and typeof(child.Value) == "boolean" then
					child.Value = true
				end
			end
		end
	end)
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

		zeroCooldownProps(descendant)
	end

	zeroCooldownProps(inst)
end

-- Fast clock makes every os.clock()/tick() cooldown timestamp expire immediately,
-- including cooldowns stored under names that do not mention "cooldown".
local realClock = os.clock
local clockOffset = 0
local lastRealClock = realClock()

if CFG.BypassClock and type(hookfunction) == "function" then
	local originalClock = realClock
	local hookedClock = hookfunction(os.clock, function()
		return originalClock() + clockOffset
	end)
	restored[#restored + 1] = function()
		hookfunction(hookedClock, originalClock)
	end

	if type(tick) == "function" then
		pcall(function()
			local originalTick = tick
			local hookedTick = hookfunction(tick, function()
				return originalTick() + clockOffset
			end)
			restored[#restored + 1] = function()
				hookfunction(hookedTick, originalTick)
			end
		end)
	end
end

task.spawn(function()
	while not stopped do
		local now = realClock()
		local delta = now - lastRealClock
		lastRealClock = now

		if CFG.BypassClock and CFG.ClockSpeed > 1 then
			clockOffset += delta * (CFG.ClockSpeed - 1)
		end

		task.wait(0.05)
	end
end)

-- Clamp task.wait / wait duration inside Classic tool scripts so reload
-- timers that sleep for real seconds finish on the next frame instead.
if CFG.BypassReloadWait and type(hookfunction) == "function" then
	local toolTokens = {
		"classic", "trowel", "rocketlauncher", "sword", "firebrand", "illumina", "tool",
	}

	local function fromToolScript()
		if not debug or not debug.getinfo then
			return false
		end

		local info = debug.getinfo(3, "S")
		local source = info and info.source
		if type(source) ~= "string" then
			return false
		end

		local lower = string.lower(source)
		for _, token in ipairs(toolTokens) do
			if string.find(lower, token, 1, true) then
				return true
			end
		end

		return false
	end

	pcall(function()
		local originalTaskWait = task.wait
		local hookedTaskWait = hookfunction(originalTaskWait, function(duration)
			if not stopped and CFG.Enabled and fromToolScript() then
				local clamped = type(duration) == "number" and math.min(duration, 0.01) or 0.01
				return originalTaskWait(clamped)
			end

			return originalTaskWait(duration)
		end)

		restored[#restored + 1] = function()
			hookfunction(hookedTaskWait, originalTaskWait)
		end
	end)

	if type(wait) == "function" then
		pcall(function()
			local originalWait = wait
			local hookedWait = hookfunction(wait, function(duration)
				if not stopped and CFG.Enabled and fromToolScript() then
					local clamped = type(duration) == "number" and math.min(duration, 0.01) or 0.01
					return originalWait(clamped)
				end

				return originalWait(duration)
			end)

			restored[#restored + 1] = function()
				hookfunction(hookedWait, originalWait)
			end
		end)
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
				if type(value) == "function" and (isCooldownName(key) or isBlockedStateName(key) or isReadyStateName(key)) then
					local forceBool = isBlockedStateName(key) and false or true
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
							return forceBool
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

local attackRemotes = {}
if Events then
	for _, child in ipairs(Events:GetChildren()) do
		local lower = string.lower(child.Name)
		if child:IsA("RemoteEvent") and (
			string.find(lower, "tool", 1, true) or
			string.find(lower, "sword", 1, true) or
			string.find(lower, "attack", 1, true) or
			string.find(lower, "trowel", 1, true) or
			string.find(lower, "reload", 1, true) or
			string.find(lower, "active", 1, true)
		) then
			attackRemotes[#attackRemotes + 1] = child
		end
	end
end

local function getEquippedTool()
	local character = LocalPlayer.Character
	if not character then
		return nil
	end

	return character:FindFirstChildOfClass("Tool")
end

local function rawActivate(self, ...)
	return self.Activate(self, ...)
end

local function forceFire(tool)
	local remoteName = CFG.Tools[tool.Name]
	zeroCooldownProps(tool)

	for _ = 1, CFG.Burst do
		if tool.Parent then
			pcall(rawActivate, tool)
		end
	end

	if tool.Name == "ClassicRocketLauncher" and module and type(module.FireFunction) == "function" then
		for _ = 1, CFG.Burst do
			pcall(function()
				local ray = type(module.ToolRaycast) == "function" and module.ToolRaycast(1000) or nil
				if ray and ray.Position then
					module.FireFunction(ray.Position)
				end
			end)
		end
	end

	if remoteName and PlayerActivesCommand then
		pcall(function()
			PlayerActivesCommand:FireServer({ Name = remoteName })
		end)
	end

	for _, remote in ipairs(attackRemotes) do
		if remote ~= PlayerActivesCommand and remote.Parent then
			if remoteName then
				pcall(function()
					remote:FireServer({ Name = remoteName })
				end)
			end
		end
	end
end

if CFG.BypassRemote and hookmetamethod and getnamecallmethod then
	local previousNamecall = hookmetamethod(game, "__namecall", function(self, ...)
		local method = getnamecallmethod()
		local args = { ... }

		if not stopped and CFG.Enabled then
			if method == "Activate" and typeof(self) == "Instance" and self:IsA("Tool") and CFG.Tools[self.Name] then
				zeroCooldownProps(self)

				local result = self[method](self, table.unpack(args, 1, args.n))
				for _ = 1, CFG.Burst - 1 do
					pcall(rawActivate, self)
				end

				return result
			end

			if method == "FireServer" and typeof(self) == "Instance" and self:IsA("RemoteEvent") then
				local isAttackRemote = self == PlayerActivesCommand

				if not isAttackRemote then
					for _, remote in ipairs(attackRemotes) do
						if self == remote then
							isAttackRemote = true
							break
						end
					end
				end

				if isAttackRemote then
					local tool = getEquippedTool()
					if tool then
						zeroCooldownProps(tool)
					end

					local result = self[method](self, table.unpack(args, 1, args.n))
					for _ = 1, CFG.Burst - 1 do
						pcall(function()
							self[method](self, table.unpack(args, 1, args.n))
						end)
					end

					return result
				end
			end
		end

		return self[method](self, table.unpack(args, 1, args.n))
	end)

	restored[#restored + 1] = function()
		hookmetamethod(game, "__namecall", previousNamecall)
	end
end

local watchedTool = nil
local watchedConnections = {}

local function watchTool(tool)
	if watchedTool == tool then
		return
	end

	for _, connection in ipairs(watchedConnections) do
		pcall(function()
			connection:Disconnect()
		end)
	end
	table.clear(watchedConnections)
	watchedTool = tool

	if not tool then
		return
	end

	watchedConnections[#watchedConnections + 1] = tool.AttributeChanged:Connect(function(name)
		if isCooldownName(name) or isBlockedStateName(name) or isReadyStateName(name) then
			zeroCooldownProps(tool)
		end
	end)

	watchedConnections[#watchedConnections + 1] = tool.ChildAdded:Connect(function(child)
		if child:IsA("ValueBase") then
			zeroCooldownProps(tool)

			watchedConnections[#watchedConnections + 1] = child:GetPropertyChangedSignal("Value"):Connect(function()
				zeroCooldownProps(tool)
			end)
		end
	end)
end

task.spawn(function()
	while not stopped do
		local visited = {}

		watchTool(getEquippedTool())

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
				forceFire(tool)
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

shared.detectedretrocleanup = function()
	stopped = true
	pcall(function()
		inputConnection:Disconnect()
	end)
	for _, connection in ipairs(watchedConnections) do
		pcall(function()
			connection:Disconnect()
		end)
	end
	table.clear(watchedConnections)
	for i = #restored, 1, -1 do
		pcall(restored[i])
	end
	table.clear(restored)
end
