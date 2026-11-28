local CFrame_ = CFrame
local cFrameNew = CFrame_ and CFrame_.new
local Angles = CFrame_ and CFrame_.Angles

repeat
	task.wait()
until game:GetService("Players").LocalPlayer

if not game:IsLoaded() then
	game.Loaded:Wait()
end

local LocalPlayer = game:GetService("Players").LocalPlayer
local TweenService = game:GetService("TweenService")

if game.PlaceId == 1537690962 then
	game:GetService("TeleportService"):Teleport(17579226768)

	return
end

if game.PlaceId == 17579226768 then
	repeat
		task.wait()
	until LocalPlayer.Character

	task.wait(2)

	local function v6()
		for i = 1, 5 do
			local v8 = workspace:FindFirstChild("Teleporter" .. i)

			if v8 then
				local EnterPart = v8:FindFirstChild("EnterPart")

				if EnterPart and EnterPart:FindFirstChild("TouchInterest") then
					local u10 = false

					pcall(function()
						local Configuration = v8:FindFirstChild("Configuration")

						if Configuration then
							local CurrentPlayers = Configuration:FindFirstChild("CurrentPlayers")
							local MaxPlayers = Configuration:FindFirstChild("MaxPlayers")

							if CurrentPlayers and MaxPlayers and MaxPlayers.Value <= CurrentPlayers.Value then
								u10 = true
							end
						end
					end)

					if not u10 then
						local Character = LocalPlayer.Character
						local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

						if HumanoidRootPart then
							pcall(function()
								firetouchinterest(HumanoidRootPart, EnterPart, 0)
								task.wait()
								firetouchinterest(HumanoidRootPart, EnterPart, 1)
							end)
							task.wait(0.5)

							return true
						end
					end
				end
			end
		end

		return false
	end

	while game.PlaceId == 17579226768 do
		pcall(v6)
		task.wait(1)
	end

	return
end

if game.PlaceId ~= 17579225831 then
	game:GetService("TeleportService"):Teleport(17579226768)

	return
end

repeat
	task.wait()
until LocalPlayer.Character

repeat
	task.wait()
until workspace:FindFirstChild("Camera")

pcall(function()
	setthreadidentity(7)
end)

if shared.retrostop then
	pcall(shared.retrostop)
end

if shared.retroui then
	pcall(function()
		shared.retroui:Destroy()
	end)
end

if shared.retronotif then
	pcall(function()
		shared.retronotif:Destroy()
	end)
end

if shared.retrowebhook then
	pcall(function()
		shared.retrowebhook:Disconnect()
	end)
end

task.wait(0.5)

local u16 = false

shared.retrostop = function()
	u16 = true
end

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

repeat
	task.wait(0.5)
until workspace:FindFirstChild("ClassicMinigame")

local ClassicMinigame = workspace:WaitForChild("ClassicMinigame", 30)

if ClassicMinigame then
	ClassicMinigame:WaitForChild("ClassicBaseplate", 10)
	ClassicMinigame:WaitForChild("TycoonButtons", 10)
end

local ClientStatCache = require(ReplicatedStorage:WaitForChild("ClientStatCache"))
local VirtualUser = game:GetService("VirtualUser")

LocalPlayer.Idled:Connect(function()
	VirtualUser:CaptureController()
	VirtualUser:ClickButton2(Vector2.new())
end)

local genv = getgenv()
local module

pcall(function()
	local Utils = ReplicatedStorage:FindFirstChild("Utils")

	if Utils then
		local LocalClassicMinigameUtils = Utils:FindFirstChild("LocalClassicMinigameUtils")

		if LocalClassicMinigameUtils then
			module = require(LocalClassicMinigameUtils)

			local ToolRaycast = module.ToolRaycast

			module.ToolRaycast = function(p1)
				local Monsters = workspace:FindFirstChild("Monsters")

				if not Monsters then
					local ClassicMinigame2 = workspace:FindFirstChild("ClassicMinigame")

					if ClassicMinigame2 then
						Monsters = ClassicMinigame2:FindFirstChild("Monsters")
					end
				end

				if Monsters then
					local Character = LocalPlayer.Character
					local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

					if HumanoidRootPart then
						local Tool = Character:FindFirstChildOfClass("Tool")
						local v32 = Tool and Tool.Name == "ClassicRocketLauncher" and 500 or 15
						local v33
						local huge = math.huge

						for _, child in pairs(Monsters:GetChildren()) do
							if child:IsA("Model") then
								local Humanoid = child:FindFirstChildOfClass("Humanoid")

								if Humanoid and Humanoid.Health > 0 then
									local HumanoidRootPart2 = child:FindFirstChild("HumanoidRootPart") or child.PrimaryPart

									if HumanoidRootPart2 then
										local Magnitude = (HumanoidRootPart2.Position - HumanoidRootPart.Position).Magnitude

										if Magnitude < huge and Magnitude < v32 then
											huge = Magnitude
											v33 = HumanoidRootPart2
										end
									end
								end
							end
						end

						if v33 then
							return {
								Position = v33.Position - Vector3.new(0, 4, 0),
								Instance = v33
							}
						end
					end
				end

				return ToolRaycast(p1)
			end
		end
	end
end)
genv.enabled = true
genv.autoswing = genv.autoswing == nil and true or genv.autoswing
genv.farmblooms = genv.farmblooms == nil and true or genv.farmblooms
genv.farmtokens = genv.farmtokens == nil and true or genv.farmtokens

if genv.bazooka == nil then
end

genv.bazooka = genv.bazooka
genv.buybees = genv.buybees == nil and true or genv.buybees

if genv.buy100bricks == nil then
end

genv.buy100bricks = genv.buy100bricks

if genv.antilag == nil then
end

genv.antilag = genv.antilag
genv.twnspd = genv.twnspd or 900
genv.autowall = genv.autowall == nil and true or genv.autowall
genv.prewall = genv.prewall == nil and true or genv.prewall
genv.prewalldist = genv.prewalldist or 50
genv.autoprecision = genv.autoprecision == nil and true or genv.autoprecision
genv.autodarkflames = genv.autodarkflames == nil and true or genv.autodarkflames
genv.autotrowel = genv.autotrowel == nil and true or genv.autotrowel
genv.betterfarmblooms = genv.betterfarmblooms == nil and true or genv.betterfarmblooms
genv.keybind = genv.keybind or "B"

local u40 = true
local u41 = false
local u42 = false
local u43
local u44
local n1 = -1

genv.movespd = genv.movespd or 70

local t1 = {}
local t2 = {}
local t3 = {}

local function v49()
	if u43 then
		return
	end

	local ClassicMinigame2 = workspace:FindFirstChild("ClassicMinigame")

	if not ClassicMinigame2 then
		return
	end

	local ClassicBaseplate = ClassicMinigame2:FindFirstChild("ClassicBaseplate")

	if not ClassicBaseplate then
		return
	end

	u44 = ClassicBaseplate.Position.Y + 3
	u43 = ClassicBaseplate.Position.Y + n1
end
local function v52()
	local Character = LocalPlayer.Character

	return Character and Character:FindFirstChild("HumanoidRootPart")
end
local function v54()
	local Character = LocalPlayer.Character

	return Character and Character:FindFirstChildOfClass("Humanoid")
end
local function v56()
	local Character = LocalPlayer.Character

	if not Character then
		return
	end

	for _, descendant in ipairs(Character:GetDescendants()) do
		if descendant:IsA("BasePart") then
			descendant.CanCollide = false
			descendant.AssemblyLinearVelocity = Vector3.zero
			descendant.AssemblyAngularVelocity = Vector3.zero
		end
	end
end
local function v60()
	u41 = false
	u42 = false
	u40 = false
	u43 = nil
	u44 = nil
	task.wait(0.5)

	local v61 = v54()
	local v62 = v52()

	if not v61 or not v62 then
		return
	end

	v61.Sit = false
	v61.PlatformStand = false
	v61.WalkSpeed = genv.movespd

	for _, descendant in ipairs(LocalPlayer.Character:GetDescendants()) do
		if descendant:IsA("BasePart") then
			descendant.CanCollide = true
			descendant.AssemblyLinearVelocity = Vector3.zero
			descendant.AssemblyAngularVelocity = Vector3.zero
		end
	end

	v49()

	if u44 and v61.Parent and v62.Parent then
		v62.CFrame = cFrameNew(v62.Position.X, u44, v62.Position.Z)
		task.wait(0.2)
	end

	if v61.Parent then
		v61:ChangeState(Enum.HumanoidStateType.Running)
	end

	task.wait(0.3)
	u40 = true
end

t1[#t1 + 1] = LocalPlayer.CharacterAdded:Connect(function()
	task.delay(0.5, v60)
end)
task.defer(v60)

local t4 = {}

local function v66(p2)
	if p2 then
		local Terrain = workspace.Terrain

		Terrain.WaterWaveSize = 0
		Terrain.WaterWaveSpeed = 0
		Terrain.WaterReflectance = 0
		Terrain.WaterTransparency = 0

		local Lighting = game:GetService("Lighting")

		Lighting.GlobalShadows = false
		Lighting.FogEnd = 9e9
		Lighting.Brightness = 0
		settings().Rendering.QualityLevel = "Level01"

		for _, descendant in ipairs(game:GetDescendants()) do
			if descendant:IsA("Part") or descendant:IsA("Union") or descendant:IsA("MeshPart") or descendant:IsA("CornerWedgePart") then
				if not table.find(t4, descendant) then
					table.insert(t4, descendant)
				end

				descendant.Material = Enum.Material.Plastic
				descendant.Reflectance = 0
			elseif descendant:IsA("Decal") or descendant:IsA("Texture") then
				if not table.find(t4, descendant) then
					table.insert(t4, descendant)
				end

				descendant.Transparency = 1
			elseif descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") or descendant:IsA("Smoke") or descendant:IsA("Fire") or descendant:IsA("Sparkles") then
				if not table.find(t4, descendant) then
					table.insert(t4, descendant)
				end

				descendant.Enabled = false
			elseif descendant:IsA("Explosion") then
				descendant.BlastPressure = 1
				descendant.BlastRadius = 1
			elseif descendant:IsA("PostEffect") or descendant:IsA("BlurEffect") or descendant:IsA("SunRaysEffect") or descendant:IsA("ColorCorrectionEffect") or descendant:IsA("BloomEffect") then
				if not table.find(t4, descendant) then
					table.insert(t4, descendant)
				end

				descendant.Enabled = false
			end
		end
	else
		local Terrain = workspace.Terrain

		Terrain.WaterWaveSize = 0.05
		Terrain.WaterWaveSpeed = 50
		Terrain.WaterReflectance = 1
		Terrain.WaterTransparency = 0.3

		local Lighting = game:GetService("Lighting")

		Lighting.GlobalShadows = true
		Lighting.FogEnd = 100000
		Lighting.Brightness = 2
		settings().Rendering.QualityLevel = "Automatic"

		for _, v in ipairs(t4) do
			if v and v.Parent then
				if v:IsA("Decal") or v:IsA("Texture") then
					v.Transparency = 0
				elseif v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Smoke") or v:IsA("Fire") or v:IsA("Sparkles") then
					v.Enabled = true
				elseif v:IsA("PostEffect") or v:IsA("BlurEffect") or v:IsA("SunRaysEffect") or v:IsA("ColorCorrectionEffect") or v:IsA("BloomEffect") then
					v.Enabled = true
				end
			end
		end

		t4 = {}
	end
end

local Events = ReplicatedStorage:FindFirstChild("Events")

if Events then
	local ServerBuffEvent = Events:FindFirstChild("ServerBuffEvent")

	if ServerBuffEvent then
		t1[#t1 + 1] = ServerBuffEvent.OnClientEvent:Connect(function(p3, p4)
			if p3 == "Apply" and type(p4) == "string" and (p4 == "Bloxiade" or p4 == "Bloxy Cola" or p4 == "Chez Burger" or p4 == "Pizza") then
				t2[p4] = true
			end
		end)
	end
end

task.spawn(function()
	local ClassicMinigame2 = workspace:WaitForChild("ClassicMinigame")

	for _, child in ipairs(ClassicMinigame2:GetChildren()) do
		if child.Name == "ClassicSpawnerShade" or child.Name == "ClassicSpawnerCaveWall" then
			pcall(function()
				child:Destroy()
			end)
		end
	end
end)

local function v80()
	local v81 = ClientStatCache:Get()

	if v81 and v81.Transient and v81.Transient.ClaimedHive then
		return true
	end

	local HivePlatforms = workspace:FindFirstChild("HivePlatforms")

	if not HivePlatforms then
		return false
	end

	local v83 = v52()
	local v84 = v54()

	if not v83 or not v84 then
		return false
	end

	for i = 1, 10 do
		local t5 = {}

		for _, child in ipairs(HivePlatforms:GetChildren()) do
			local Value

			pcall(function()
				local Hive = child:FindFirstChild("Hive")

				if Hive and Hive.Value then
					local HiveID = Hive.Value:FindFirstChild("HiveID")

					if HiveID then
						Value = HiveID.Value
					end
				end
			end)

			if not Value or Value < 7 or Value > 10 then
			else
				local PlayerRef = child:FindFirstChild("PlayerRef")

				if PlayerRef and PlayerRef.Value then
				else
					table.insert(t5, child)
				end
			end
		end

		for _, v in ipairs(t5) do
			local Value

			pcall(function()
				local Hive = v:FindFirstChild("Hive")

				if Hive and Hive.Value then
					local HiveID = Hive.Value:FindFirstChild("HiveID")

					if HiveID then
						Value = HiveID.Value
					end
				end
			end)

			if not Value then
				continue
			end

			local Platform = v:FindFirstChild("Platform") or v:FindFirstChildWhichIsA("BasePart")

			if not Platform then
				continue
			end

			v84.PlatformStand = true
			v56()

			local v99 = Platform.Position + Vector3.new(0, 5, 0)
			local Magnitude = (v83.Position - v99).Magnitude

			if Magnitude > 5 then
				local v101 = Magnitude / 900

				if v101 < 0.1 then
					v101 = 0.1
				end

				local tween = TweenService:Create(v83, TweenInfo.new(v101, Enum.EasingStyle.Linear), {
					CFrame = cFrameNew(v99)
				})

				tween:Play()
				tween.Completed:Wait()
				tween:Cancel()
			end

			task.wait(0.2)
			pcall(function()
				require(ReplicatedStorage.Events).ClientCall("ClaimHive", Value)
			end)
			task.wait(0.3)
			v84.PlatformStand = false

			for _, descendant in ipairs(LocalPlayer.Character:GetDescendants()) do
				if descendant:IsA("BasePart") then
					descendant.CanCollide = true
				end
			end

			ClientStatCache:Update()

			local v105 = ClientStatCache:Get()

			if not v105 or not v105.Transient or not v105.Transient.ClaimedHive then
				continue
			end

			return true
		end

		task.wait(1)
	end

	return false
end

local v106 = "blubsretro/" .. LocalPlayer.Name .. ".json"
local HttpService = game:GetService("HttpService")

local function v108()
	if not isfolder("blubsretro") then
		makefolder("blubsretro")
	end

	writefile(v106, HttpService:JSONEncode({
		autoswing = genv.autoswing,
		farmblooms = genv.farmblooms,
		farmtokens = genv.farmtokens,
		bazooka = genv.bazooka,
		buybees = genv.buybees,
		buy100bricks = genv.buy100bricks,
		antilag = genv.antilag,
		movespd = genv.movespd,
		twnspd = genv.twnspd,
		mobfocus = genv.mobfocus,
		keybind = genv.keybind,
		webhook = genv.webhook,
		height = n1
	}))
end
local function v109()
	if isfile(v106) then
		local ok, result = pcall(function()
			return HttpService:JSONDecode(readfile(v106))
		end)

		if ok and result then
			if result.autoswing ~= nil then
				genv.autoswing = result.autoswing
			end

			if result.farmblooms ~= nil then
				genv.farmblooms = result.farmblooms
			end

			if result.farmtokens ~= nil then
				genv.farmtokens = result.farmtokens
			end

			if result.bazooka ~= nil then
				genv.bazooka = result.bazooka
			end

			if result.buybees ~= nil then
				genv.buybees = result.buybees
			end

			if result.buy100bricks ~= nil then
				genv.buy100bricks = result.buy100bricks
			end

			if result.antilag ~= nil then
				genv.antilag = result.antilag
				v66(genv.antilag)
			end

			if result.movespd then
				genv.movespd = result.movespd
			end

			if result.twnspd then
				genv.twnspd = result.twnspd
			end

			if result.mobfocus then
				genv.mobfocus = result.mobfocus
			end

			if result.webhook then
				genv.webhook = result.webhook
			end

			if result.keybind then
				genv.keybind = result.keybind
			end

			if result.height then
				n1 = result.height
			end
		end
	end
end

genv.mobfocus = genv.mobfocus or {
	slime = true,
	zombie = true
}
genv.webhook = genv.webhook or ""
v109()

local function v112()
	local t6 = {}
	local ClassicMinigame2 = workspace:FindFirstChild("ClassicMinigame")

	if not ClassicMinigame2 then
		return t6
	end

	local Monsters = ClassicMinigame2:FindFirstChild("Monsters") or workspace:FindFirstChild("Monsters")

	if not Monsters then
		return t6
	end

	for _, child in ipairs(Monsters:GetChildren()) do
		if child:IsA("Model") then
			local Humanoid = child:FindFirstChildOfClass("Humanoid")

			if Humanoid and Humanoid.Health > 0 then
				local v119 = child.Name:lower()
				local pos = v119:find("slime")
				local pos2 = v119:find("zombie")
				local v122 = true

				if pos and not genv.mobfocus.slime then
					v122 = false
				end

				if pos2 and not genv.mobfocus.zombie then
					v122 = false
				end

				if v122 then
					local HumanoidRootPart = child:FindFirstChild("HumanoidRootPart") or child:FindFirstChild("Torso") or child.PrimaryPart

					if HumanoidRootPart then
						table.insert(t6, HumanoidRootPart)
					end
				end
			end
		end
	end

	return t6
end
local function v124()
	local v125 = ClientStatCache:Get()

	if not v125 or not v125.Eggs then
		return false
	end

	if not ((v125.Eggs.ClassicSword or 0) > 0 and (v125.Eggs.ClassicFirebrand or 0) > 0 and (genv.bazooka and (v125.Eggs.ClassicRocketLauncher or 0) > 0 or not genv.bazooka and (v125.Eggs.ClassicIllumina or 0) > 0)) then
		return false
	end

	if not (t2.Pizza and t2["Chez Burger"] and t2["Bloxy Cola"] and t2.Bloxiade) then
		return false
	end

	if genv.buybees and v125.Transient and v125.Transient.RetroChallengeData then
		if (v125.Transient.RetroChallengeData.UnlockedBeeCount or 0) < 50 then
			return false
		end
	end

	return true
end
local function v126(p5)
	local n2 = 10
	local n3

	if p5 < 50 then
		n3 = 1.2
	elseif p5 < 100 then
		n3 = 1.5
	elseif p5 < 250 then
		n3 = 1.75
	elseif p5 < 1000 then
		n3 = 2
	elseif p5 < 2000 then
		n2 *= 2
		n3 = 2
	elseif p5 < 5000 then
		n2 *= 3
		n3 = 2
	else
		n2 *= 4
		n3 = 2
	end

	return math.floor(math.pow(p5, n3) * n2)
end
local function v129(p6)
	local n4 = 0

	for i = 0, 99 do
		n4 += v126(p6 + i)
	end

	return n4
end
local function v132()
	if u41 then
		return
	end

	local v133 = ClientStatCache:Get()

	if not v133 or not v133.Transient or not v133.Transient.ClaimedHive then
		return
	end

	local ClassicMinigame2 = workspace:FindFirstChild("ClassicMinigame")

	if not ClassicMinigame2 then
		return
	end

	local TycoonButtons = ClassicMinigame2:FindFirstChild("TycoonButtons")

	if not TycoonButtons then
		return
	end

	if not v133.Eggs then
		return
	end

	local Buy100BricksButton

	if genv.buy100bricks and v133.Transient and v133.Transient.RetroChallengeData then
		local Honey = v133.Honey or 0

		if v129(v133.Transient.RetroChallengeData.BricksBought or 0) <= Honey then
			Buy100BricksButton = TycoonButtons:FindFirstChild("Buy 100 Bricks Button")
		end
	end

	if Buy100BricksButton then
		local Button = Buy100BricksButton:FindFirstChild("Button")

		if Button then
			u41 = true
			u40 = false
			u42 = false
			task.wait(0.1)

			local v139 = v52()
			local v140 = v54()

			if not v139 or not v140 then
				u41 = false
				u40 = true

				return
			end

			local tween
			local tween2
			local tween3

			v140.PlatformStand = true
			v56()

			local Position = Button.Position
			local v145 = u44 + 30
			local vector3 = Vector3.new(v139.Position.X, v145, v139.Position.Z)
			local Magnitude = (vector3 - v139.Position).Magnitude

			if Magnitude > 2 and not u16 then
				local v148 = Magnitude / 1500

				if v148 < 0.05 then
					v148 = 0.05
				end

				tween = TweenService:Create(v139, TweenInfo.new(v148, Enum.EasingStyle.Linear), {
					CFrame = cFrameNew(vector3)
				})
				tween:Play()
				tween.Completed:Wait()
			end

			if u16 or not v139.Parent then
				if tween then
					tween:Cancel()
				end

				u41 = false
				u40 = true

				return
			end

			v56()
			task.wait(0.05)

			local vector32 = Vector3.new(Position.X, v145, Position.Z)
			local Magnitude2 = (vector32 - v139.Position).Magnitude

			if Magnitude2 > 2 and not u16 then
				local v151 = Magnitude2 / 1500

				if v151 < 0.05 then
					v151 = 0.05
				end

				tween2 = TweenService:Create(v139, TweenInfo.new(v151, Enum.EasingStyle.Linear), {
					CFrame = cFrameNew(vector32)
				})
				tween2:Play()
				tween2.Completed:Wait()
			end

			if u16 or not v139.Parent then
				if tween then
					tween:Cancel()
				end

				if tween2 then
					tween2:Cancel()
				end

				u41 = false
				u40 = true

				return
			end

			v56()
			task.wait(0.05)

			local vector33 = Vector3.new(Position.X, Position.Y + 4, Position.Z)
			local Magnitude3 = (vector33 - v139.Position).Magnitude

			if Magnitude3 > 2 and not u16 then
				local v154 = Magnitude3 / 1500

				if v154 < 0.05 then
					v154 = 0.05
				end

				tween3 = TweenService:Create(v139, TweenInfo.new(v154, Enum.EasingStyle.Linear), {
					CFrame = cFrameNew(vector33)
				})
				tween3:Play()
				tween3.Completed:Wait()
			end

			task.wait(0.1)

			if v140.Parent then
				v140.Jump = true
			end

			task.wait(0.2)

			if tween then
				tween:Cancel()
			end

			if tween2 then
				tween2:Cancel()
			end

			if tween3 then
				tween3:Cancel()
			end

			u40 = true
			u41 = false

			return
		end
	end

	local Brick = v133.Eggs.Brick or 0
	local ClassicSword = v133.Eggs.ClassicSword or 0
	local ClassicFirebrand = v133.Eggs.ClassicFirebrand or 0
	local ClassicIllumina = v133.Eggs.ClassicIllumina or 0
	local ClassicRocketLauncher = v133.Eggs.ClassicRocketLauncher or 0
	local ClassicTrowel = v133.Eggs.ClassicTrowel or 0
	local ClassicSlingshot = v133.Eggs.ClassicSlingshot or 0
	local ClassicTimebomb = v133.Eggs.ClassicTimebomb or 0
	local BuyClassicSword
	local s1

	if ClassicSword == 0 and Brick >= 5 then
		BuyClassicSword = TycoonButtons:FindFirstChild("Buy Classic Sword")
		s1 = "ClassicSword"
	elseif ClassicFirebrand == 0 and Brick >= 300 then
		BuyClassicSword = TycoonButtons:FindFirstChild("Buy Firebrand")
		s1 = "ClassicFirebrand"
	elseif not genv.bazooka and ClassicIllumina == 0 and Brick >= 1500 then
		BuyClassicSword = TycoonButtons:FindFirstChild("Buy Illumina")
		s1 = "ClassicIllumina"
	elseif genv.bazooka and ClassicRocketLauncher == 0 and Brick >= 750 then
		BuyClassicSword = TycoonButtons:FindFirstChild("Buy Rocket Launcher")
		s1 = "ClassicRocketLauncher"
	end

	if ClassicTrowel > 0 or ClassicSlingshot > 0 or ClassicTimebomb > 0 then
		u41 = false
		u40 = true

		return
	end

	local v165 = ClassicSword > 0 and ClassicFirebrand > 0

	v165 = v165 and (genv.bazooka and ClassicRocketLauncher > 0 or not genv.bazooka and ClassicIllumina > 0)

	if not BuyClassicSword and v165 then
		if Brick >= 500 and not t2.Pizza then
			BuyClassicSword = TycoonButtons:FindFirstChild("Buy Pizza")
		elseif Brick >= 300 and not t2["Chez Burger"] then
			BuyClassicSword = TycoonButtons:FindFirstChild("Buy Chez Burger")
		elseif Brick >= 200 and not t2["Bloxy Cola"] then
			BuyClassicSword = TycoonButtons:FindFirstChild("Buy Bloxy Cola")
		elseif Brick >= 100 and not t2.Bloxiade then
			BuyClassicSword = TycoonButtons:FindFirstChild("Buy Bloxiade")
		end
	end

	if not BuyClassicSword and v165 and t2.Pizza and t2["Chez Burger"] and t2["Bloxy Cola"] and t2.Bloxiade and genv.buybees and v133.Transient and v133.Transient.RetroChallengeData then
		local UnlockedBeeCount = v133.Transient.RetroChallengeData.UnlockedBeeCount or 0

		if UnlockedBeeCount < 50 and math.ceil((5 + UnlockedBeeCount * 5 + math.pow(UnlockedBeeCount, 1.25) * 5) / 5) * 5 <= Brick then
			BuyClassicSword = TycoonButtons:FindFirstChild("Unlock Bees Button")
		end
	end

	if not BuyClassicSword then
		return
	end

	local Button = BuyClassicSword:FindFirstChild("Button")

	if not Button then
		return
	end

	u41 = true
	u40 = false
	u42 = false
	task.wait(0.1)

	local v168 = v52()
	local v169 = v54()

	if not v168 or not v169 then
		u41 = false
		u40 = true

		return
	end

	local tween
	local tween2
	local tween3

	v169.PlatformStand = true
	v56()

	local Position = Button.Position
	local v174 = u44 + 30
	local vector3 = Vector3.new(v168.Position.X, v174, v168.Position.Z)
	local Magnitude = (vector3 - v168.Position).Magnitude

	if Magnitude > 2 and not u16 then
		local v177 = Magnitude / 1500

		if v177 < 0.05 then
			v177 = 0.05
		end

		tween = TweenService:Create(v168, TweenInfo.new(v177, Enum.EasingStyle.Linear), {
			CFrame = cFrameNew(vector3)
		})
		tween:Play()
		tween.Completed:Wait()
	end

	if u16 or not v168.Parent then
		if tween then
			tween:Cancel()
		end

		u41 = false
		u40 = true

		return
	end

	v56()
	task.wait(0.05)

	local vector32 = Vector3.new(Position.X, v174, Position.Z)
	local Magnitude2 = (vector32 - v168.Position).Magnitude

	if Magnitude2 > 2 and not u16 then
		local v180 = Magnitude2 / 1500

		if v180 < 0.05 then
			v180 = 0.05
		end

		tween2 = TweenService:Create(v168, TweenInfo.new(v180, Enum.EasingStyle.Linear), {
			CFrame = cFrameNew(vector32)
		})
		tween2:Play()
		tween2.Completed:Wait()
	end

	if u16 or not v168.Parent then
		if tween then
			tween:Cancel()
		end

		if tween2 then
			tween2:Cancel()
		end

		u41 = false
		u40 = true

		return
	end

	v56()
	task.wait(0.05)

	local vector33 = Vector3.new(Position.X, Position.Y + 4, Position.Z)
	local Magnitude3 = (vector33 - v168.Position).Magnitude

	if Magnitude3 > 2 and not u16 then
		local v183 = Magnitude3 / 1500

		if v183 < 0.05 then
			v183 = 0.05
		end

		tween3 = TweenService:Create(v168, TweenInfo.new(v183, Enum.EasingStyle.Linear), {
			CFrame = cFrameNew(vector33)
		})
		tween3:Play()
		tween3.Completed:Wait()
	end

	task.wait(0.1)

	if v169.Parent then
		v169.Jump = true
	end

	task.wait(0.2)

	if BuyClassicSword.Name == "Unlock Bees Button" then
		task.wait(1)

		local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")

		if PlayerGui then
			local ScreenGui = PlayerGui:FindFirstChild("ScreenGui")

			if ScreenGui then
				local MiscPopUpFrame = ScreenGui:FindFirstChild("MiscPopUpFrame")

				if MiscPopUpFrame then
					local BeeSelectScreen = MiscPopUpFrame:FindFirstChild("BeeSelectScreen")

					if BeeSelectScreen then
						local Frame = BeeSelectScreen:FindFirstChild("Frame")

						if Frame then
							local t7 = {}

							for i = 1, 3 do
								local v191 = Frame:FindFirstChild("Choice" .. i)

								if v191 then
									table.insert(t7, v191)
								end
							end

							if #t7 > 0 then
								local Button2 = t7[math.random(1, #t7)]:FindFirstChild("Button")

								if Button2 then
									pcall(function()
										for _, v in ipairs(getconnections(Button2.MouseButton1Click)) do
											v:Fire()
										end
									end)
								end
							end
						end
					end
				end
			end
		end

		task.wait(0.5)
	end

	if tween then
		tween:Cancel()
	end

	if tween2 then
		tween2:Cancel()
	end

	if tween3 then
		tween3:Cancel()
	end

	local v195 = v112()

	if #v195 > 0 and v168.Parent and not u16 then
		v56()
		v169.PlatformStand = true

		local v196 = v195[1]
		local Magnitude4 = (v168.Position - v196.Position).Magnitude

		for _, v in ipairs(v195) do
			local Magnitude5 = (v168.Position - v.Position).Magnitude

			if Magnitude5 < Magnitude4 then
				Magnitude4 = Magnitude5
				v196 = v
			end
		end

		local Position2 = v196.Position
		local vector34 = Vector3.new(Position2.X, u43, Position2.Z)
		local Magnitude5 = (vector34 - v168.Position).Magnitude

		if Magnitude5 > 5 then
			local v204 = Magnitude5 / genv.twnspd

			if v204 < 0.1 then
				v204 = 0.1
			end

			local tween4 = TweenService:Create(v168, TweenInfo.new(v204, Enum.EasingStyle.Linear), {
				CFrame = cFrameNew(vector34)
			})

			tween4:Play()
			tween4.Completed:Wait()
			tween4:Cancel()
		end

		v169.PlatformStand = false
	else
		local ClassicMinigame3 = workspace:FindFirstChild("ClassicMinigame")
		local MobSpawner = ClassicMinigame3 and ClassicMinigame3:FindFirstChild("MobSpawner")

		if MobSpawner and v168.Parent and not u16 then
			v56()
			v169.PlatformStand = true

			local Position2 = MobSpawner.Position
			local vector34 = Vector3.new(Position2.X, u44 + 5, Position2.Z)
			local Magnitude4 = (vector34 - v168.Position).Magnitude

			if Magnitude4 > 5 then
				local v211 = Magnitude4 / 400

				if v211 < 0.1 then
					v211 = 0.1
				end

				local tween4 = TweenService:Create(v168, TweenInfo.new(v211, Enum.EasingStyle.Linear), {
					CFrame = cFrameNew(vector34)
				})

				tween4:Play()
				tween4.Completed:Wait()
				tween4:Cancel()
			end

			v169.PlatformStand = false

			for _, descendant in ipairs(LocalPlayer.Character:GetDescendants()) do
				if descendant:IsA("BasePart") then
					descendant.CanCollide = true
					descendant.AssemblyLinearVelocity = Vector3.zero
					descendant.AssemblyAngularVelocity = Vector3.zero
				end
			end
		end
	end

	if s1 then
		task.wait(0.2)
		ClientStatCache:Update()
		task.wait(0.2)
	end

	u40 = true
	u41 = false
end
local function v215()
	local t8 = {}
	local ClassicMinigame2 = workspace:FindFirstChild("ClassicMinigame")

	if not ClassicMinigame2 then
		return t8
	end

	local ClassicBaseplate = ClassicMinigame2:FindFirstChild("ClassicBaseplate")

	if not ClassicBaseplate then
		return t8
	end

	local Position = ClassicBaseplate.Position
	local Size = ClassicBaseplate.Size
	local v221 = Position.X - Size.X / 2
	local v222 = Position.X + Size.X / 2
	local v223 = Position.Z - Size.Z / 2
	local v224 = Position.Z + Size.Z / 2

	for _, child in ipairs(workspace.Collectibles:GetChildren()) do
		if child:IsA("BasePart") and child.Transparency < 1 and not t3[child] then
			local Position2 = child.Position

			if v221 < Position2.X and Position2.X < v222 and v223 < Position2.Z and Position2.Z < v224 then
				local u228 = false

				pcall(function()
					local FrontDecal = child:FindFirstChild("FrontDecal") or child:FindFirstChild("BackDecal")

					if FrontDecal and FrontDecal.Texture then
						if tostring(FrontDecal.Texture):find("6869119000") then
							u228 = true
						end
					end
				end)

				if u228 then
					table.insert(t8, child)
				end
			end
		end
	end

	return t8
end
local function v230()
	local v231 = v52()
	local v232 = v54()

	if not v231 or not v232 or not u44 or not u43 then
		return
	end

	u42 = true
	v232.PlatformStand = false
	v232.WalkSpeed = genv.movespd

	for _, descendant in ipairs(LocalPlayer.Character:GetDescendants()) do
		if descendant:IsA("BasePart") then
			descendant.CanCollide = true
			descendant.AssemblyLinearVelocity = Vector3.zero
			descendant.AssemblyAngularVelocity = Vector3.zero
		end
	end

	task.wait(0.05)
	v231.CFrame = cFrameNew(v231.Position.X, u44, v231.Position.Z)
	v231.AssemblyLinearVelocity = Vector3.zero
	v231.AssemblyAngularVelocity = Vector3.zero
	task.wait(0.1)

	local t9 = {}

	while genv.enabled and not u41 and #v112() == 0 and not u16 and v232.Parent do
		local t10 = {}

		if u43 then
			local ClassicMinigame2 = workspace:FindFirstChild("ClassicMinigame")

			if ClassicMinigame2 then
				local ClassicBaseplate = ClassicMinigame2:FindFirstChild("ClassicBaseplate")

				if ClassicBaseplate then
					local Position = ClassicBaseplate.Position
					local Size = ClassicBaseplate.Size
					local v241 = Position.X - Size.X / 2
					local v242 = Position.X + Size.X / 2
					local v243 = Position.Z - Size.Z / 2
					local v244 = Position.Z + Size.Z / 2

					for _, child in ipairs(workspace.Collectibles:GetChildren()) do
						if child:IsA("BasePart") then
							if child.Transparency < 1 then
								local Position2 = child.Position

								if v241 < Position2.X and Position2.X < v242 and v243 < Position2.Z and Position2.Z < v244 then
									local u248 = false

									pcall(function()
										local FrontDecal = child:FindFirstChild("FrontDecal")

										if FrontDecal and FrontDecal.Texture then
											local v250 = tostring(FrontDecal.Texture)

											if v250 == "rbxassetid://6869119000" or v250 == "http://www.roblox.com/asset/?id=6869119000" then
												u248 = true
											elseif v250:find("6869119000") then
												u248 = true
											end
										end

										if not u248 then
											local BackDecal = child:FindFirstChild("BackDecal")

											if BackDecal and BackDecal.Texture then
												local v252 = tostring(BackDecal.Texture)

												if v252 == "rbxassetid://6869119000" or v252 == "http://www.roblox.com/asset/?id=6869119000" or v252:find("6869119000") then
													u248 = true
												end
											end
										end
									end)

									if u248 then
										local v253 = tostring(math.floor(Position2.X)) .. "_" .. tostring(math.floor(Position2.Z))

										if not t9[v253] then
											table.insert(t10, {
												p = Position2,
												d = (Vector3.new(v231.Position.X, 0, v231.Position.Z) - Vector3.new(Position2.X, 0, Position2.Z)).Magnitude,
												k = v253,
												obj = child
											})
										end
									end
								end
							end
						end
					end

					if #t10 ~= 0 then
						for _, v in ipairs(t10) do
							v.rd = v.d + math.random(-5, 5)
						end

						table.sort(t10, function(p7, p8)
							return p7.rd < p8.rd
						end)

						local v256 = t10[1]

						if v256.obj and v256.obj.Parent then
							local p = v256.p

							if v256.d < 80 then
								v232:MoveTo(Vector3.new(p.X, u44, p.Z))

								local now = os.clock()
								local v259 = math.min(v256.d / genv.movespd + 0.3, 1.2)

								while os.clock() - now < v259 and v232.Parent and v256.obj and v256.obj.Parent and not ((Vector3.new(v231.Position.X, 0, v231.Position.Z) - Vector3.new(p.X, 0, p.Z)).Magnitude < 3) do
									task.wait(0.05)
								end
							else
								v232.PlatformStand = true
								v56()

								local v260 = v256.d / genv.twnspd

								if v260 < 0.2 then
									v260 = 0.2
								end

								local tween = TweenService:Create(v231, TweenInfo.new(v260, Enum.EasingStyle.Linear), {
									CFrame = cFrameNew(p.X, u44 + 2, p.Z)
								})

								tween:Play()

								local n5 = 0

								while n5 < v260 and not u16 and v256.obj and v256.obj.Parent do
									v56()
									task.wait(0.05)
									n5 += 0.05
								end

								tween:Cancel()
								v232.PlatformStand = false

								for _, descendant in ipairs(LocalPlayer.Character:GetDescendants()) do
									if descendant:IsA("BasePart") then
										descendant.CanCollide = true
										descendant.AssemblyLinearVelocity = Vector3.zero
										descendant.AssemblyAngularVelocity = Vector3.zero
									end
								end
							end

							t9[v256.k] = true

							if v256.obj and v256.obj.Parent then
								t3[v256.obj] = true
							end
						else
							t9[v256.k] = true
							task.wait(0.01)
						end

						task.wait(0.02)

						continue
					end
				end
			end
		end

		break
	end

	u42 = false
	u40 = true

	if #v215() == 0 and #getblooms() == 0 then
		local v265 = v52()
		local v266 = v54()
		local ClassicMinigame2 = workspace:FindFirstChild("ClassicMinigame")
		local MobSpawner = ClassicMinigame2 and ClassicMinigame2:FindFirstChild("MobSpawner")

		if MobSpawner and v265 and v266 and not u16 then
			v266.PlatformStand = true
			v56()

			local vector3 = Vector3.new(MobSpawner.Position.X, u44 + 20, MobSpawner.Position.Z)
			local Magnitude = (vector3 - v265.Position).Magnitude

			if Magnitude > 5 then
				local tween = TweenService:Create(v265, TweenInfo.new(Magnitude / genv.twnspd, Enum.EasingStyle.Linear), {
					CFrame = cFrameNew(vector3)
				})

				tween:Play()
				tween.Completed:Wait()
				tween:Cancel()
			end

			v266.PlatformStand = false

			for _, descendant in ipairs(LocalPlayer.Character:GetDescendants()) do
				if descendant:IsA("BasePart") then
					descendant.CanCollide = true
					descendant.AssemblyLinearVelocity = Vector3.zero
					descendant.AssemblyAngularVelocity = Vector3.zero
				end
			end

			task.wait(0.05)
			v265.CFrame = cFrameNew(v265.Position.X, u44, v265.Position.Z)
		end
	end
end

local t11 = {}
local n6 = 0

local function v276()
	local now = os.clock()

	if now - n6 > 0.1 then
		t11 = v112()
		n6 = now
	end

	return t11
end

local PlayerActivesCommand = ReplicatedStorage:FindFirstChild("Events") and ReplicatedStorage.Events:FindFirstChild("PlayerActivesCommand")
local n7 = 0
local t12 = {
	Sword = "ClassicSword",
	Firebrand = "ClassicFirebrand",
	Illumina = "ClassicIllumina",
	["Rocket Launcher"] = "ClassicRocketLauncher"
}
local t13 = {
	ClassicSword = true,
	ClassicFirebrand = true,
	ClassicIllumina = true,
	ClassicRocketLauncher = true
}
local t14 = {
	ClassicSword = "Sword",
	ClassicFirebrand = "Firebrand",
	ClassicIllumina = "Illumina",
	ClassicRocketLauncher = "Rocket Launcher"
}

local function v283(p9)
	if not PlayerActivesCommand then
		return
	end

	if os.clock() - n7 < 1 then
		return
	end

	local Character = LocalPlayer.Character

	if Character then
		local Tool = Character:FindFirstChildOfClass("Tool")

		if Tool and Tool.Name == t12[p9] then
			return
		end
	end

	n7 = os.clock()
	pcall(function()
		PlayerActivesCommand:FireServer({
			Name = p9
		})
	end)
end
local function v286()
	if not PlayerActivesCommand then
		return
	end

	if os.clock() - n7 < 1 then
		return
	end

	local Character = LocalPlayer.Character

	if not Character then
		return
	end

	local Tool = Character:FindFirstChildOfClass("Tool")

	if not Tool or not t13[Tool.Name] then
		return
	end

	n7 = os.clock()
	pcall(function()
		PlayerActivesCommand:FireServer({
			Name = t14[Tool.Name]
		})
	end)
end
local function v289()
	local v290 = ClientStatCache:Get()

	if not v290 or not v290.Eggs then
		return nil
	end

	if not genv.bazooka then
		if (v290.Eggs.ClassicIllumina or 0) > 0 then
			return "Illumina"
		end
	elseif (v290.Eggs.ClassicRocketLauncher or 0) > 0 then
		return "Rocket Launcher"
	end

	if (v290.Eggs.ClassicFirebrand or 0) > 0 then
		return "Firebrand"
	end

	if (v290.Eggs.ClassicSword or 0) > 0 then
		return "Sword"
	end

	return nil
end
local function v291(p10)
	local huge = math.huge

	pcall(function()
		local Attachment = p10:FindFirstChild("Attachment")

		if not Attachment then
			return
		end

		local Gui = Attachment:FindFirstChild("Gui")

		if not Gui then
			return
		end

		local BarRow = Gui:FindFirstChild("BarRow")

		if not BarRow then
			return
		end

		local Bar = BarRow:FindFirstChild("Bar")

		if not Bar or not Bar:IsA("Frame") then
			return
		end

		for _, child in ipairs(Bar:GetChildren()) do
			if child:IsA("TextLabel") and child.Name == "NumberLabel" then
				if child.Text:match("ðŸŒº") then
					local match = child.Text:match("([%d,]+)")

					if match then
						local tonumber_ = tonumber
						local v301 = match:gsub(",", "")

						huge = tonumber_(v301) or math.huge

						break
					end
				end
			end
		end
	end)

	return huge
end
local function v302()
	local t15 = {}
	local Happenings = workspace:FindFirstChild("Happenings")

	if not Happenings then
		return t15
	end

	local BrickBlooms = Happenings:FindFirstChild("BrickBlooms")

	if not BrickBlooms then
		return t15
	end

	for _, child in ipairs(BrickBlooms:GetChildren()) do
		if child:IsA("Model") and child.Parent then
			local CorePart = child:FindFirstChild("CorePart") or child:FindFirstChild("CenterPart")

			if CorePart then
				t15[#t15 + 1] = {
					m = child,
					p = CorePart,
					pol = v291(CorePart)
				}
			end
		end
	end

	table.sort(t15, function(p11, p12)
		return p11.pol < p12.pol
	end)

	return t15
end
local function v309()
	if v124() then
		return
	end

	local u310 = v52()
	local v311 = v54()

	if not u310 or not v311 or not u44 then
		return
	end

	local v312 = v302()

	if #v312 == 0 then
		return
	end

	local v313 = v312[1]

	if not v313.m or not v313.m.Parent then
		return
	end

	u42 = true
	pcall(function()
		v311.PlatformStand = true
		v56()

		local Position = v313.p.Position
		local vector3 = Vector3.new(Position.X, Position.Y + 5, Position.Z)
		local v316 = (u310.Position - vector3).Magnitude / genv.twnspd

		if v316 < 0.2 then
			v316 = 0.2
		end

		local tween = TweenService:Create(u310, TweenInfo.new(v316, Enum.EasingStyle.Linear), {
			CFrame = cFrameNew(vector3)
		})

		tween:Play()
		tween.Completed:Wait()
		tween:Cancel()
		u310 = v52()

		if u310 then
			u310.CFrame = cFrameNew(u310.Position.X, Position.Y + 5, u310.Position.Z)
			u310.AssemblyLinearVelocity = Vector3.zero
			u310.AssemblyAngularVelocity = Vector3.zero
		end

		task.wait(0.5)
		pcall(function()
			local Events2 = ReplicatedStorage:FindFirstChild("Events")

			if Events2 then
				local PlayerActivesCommand2 = Events2:FindFirstChild("PlayerActivesCommand")

				if PlayerActivesCommand2 then
					PlayerActivesCommand2:FireServer({
						Name = "Sprinkler Builder"
					})
				end
			end
		end)
		v311.PlatformStand = false
		v311.WalkSpeed = genv.movespd

		for _, descendant in ipairs(LocalPlayer.Character:GetDescendants()) do
			if descendant:IsA("BasePart") then
				descendant.CanCollide = true
				descendant.AssemblyLinearVelocity = Vector3.zero
				descendant.AssemblyAngularVelocity = Vector3.zero
			end
		end

		local n8 = 0
		local now = os.clock()
		local now2 = os.clock()
		local now3 = os.clock()

		while genv.enabled and v313.m.Parent and not u16 and not u41 do
			local ok = not (os.clock() - now3 > 0.5)

			if not ok then
				now3 = os.clock()
				ok = not (#v276() > 0)
			end

			if ok then
				if #v215() >= 5 then
					u42 = true

					local v327 = v54()

					if v327 then
						v327.PlatformStand = false
						v327.WalkSpeed = genv.movespd

						for _, descendant in ipairs(LocalPlayer.Character:GetDescendants()) do
							if descendant:IsA("BasePart") then
								descendant.CanCollide = true
							end
						end
					end

					pcall(v230)
					u42 = false
					task.wait(0.2)

					return
				end

				u310 = v52()

				if u310 then
					local v330

					if not (os.clock() - now2 > 0.5) then
						if os.clock() - now > 1 then
							now = os.clock()
							n8 += 90

							if n8 >= 360 then
								n8 = 0
							end

							v330 = math.rad(n8)
							u310.CFrame = cFrameNew(u310.Position) * Angles(0, v330, 0)
						end

						pcall(function()
							require(ReplicatedStorage.Events).ClientCall("ToolCollect")
						end)
						task.wait(0.1)

						continue
					end

					now2 = os.clock()

					local CorePart = v313.m:FindFirstChild("CorePart") or v313.m:FindFirstChild("CenterPart")

					if not CorePart then
						if os.clock() - now > 1 then
							now = os.clock()
							n8 += 90

							if n8 >= 360 then
								n8 = 0
							end

							v330 = math.rad(n8)
							u310.CFrame = cFrameNew(u310.Position) * Angles(0, v330, 0)
						end

						pcall(function()
							require(ReplicatedStorage.Events).ClientCall("ToolCollect")
						end)
						task.wait(0.1)

						continue
					end

					local v332 = v291(CorePart)
					local v333 = v302()

					if not (#v333 > 0) or not (v333[1].pol < v332) then
						if os.clock() - now > 1 then
							now = os.clock()
							n8 += 90

							if n8 >= 360 then
								n8 = 0
							end

							v330 = math.rad(n8)
							u310.CFrame = cFrameNew(u310.Position) * Angles(0, v330, 0)
						end

						pcall(function()
							require(ReplicatedStorage.Events).ClientCall("ToolCollect")
						end)
						task.wait(0.1)

						continue
					end
				end
			end

			break
		end

		task.wait(0.2)
	end)
	u42 = false
	u40 = true

	if genv.enabled and genv.farmblooms and not u41 then
		task.wait(0.1)

		if #v276() == 0 and #v302() > 0 then
			pcall(v309)

			return
		end
	end

	if #v215() > 0 and not u41 then
		local v334 = v52()
		local v335 = v54()

		if v334 and v335 then
			v335.PlatformStand = false
			v335.WalkSpeed = genv.movespd

			for _, descendant in ipairs(LocalPlayer.Character:GetDescendants()) do
				if descendant:IsA("BasePart") then
					descendant.CanCollide = true
				end
			end

			for i = 1, 20 do
				if not (not genv.enabled or #v276() > 0 or u41) then
					local v339 = v215()

					if #v339 ~= 0 then
						table.sort(v339, function(p13, p14)
							return (v334.Position - p13.Position).Magnitude < (v334.Position - p14.Position).Magnitude
						end)

						local v340 = v339[1]

						if v340 and v340.Parent then
							local Position = v340.Position

							v335:MoveTo(Vector3.new(Position.X, u44, Position.Z))

							local now = os.clock()

							while os.clock() - now < 0.8 and v340.Parent and not ((Vector3.new(v334.Position.X, 0, v334.Position.Z) - Vector3.new(Position.X, 0, Position.Z)).Magnitude < 3) do
								task.wait(0.05)
							end

							continue
						end
					end
				end

				break
			end
		end
	end
end

t1[#t1 + 1] = RunService.Stepped:Connect(function()
	if genv.enabled and not u42 and not u41 and #v276() > 0 then
		v56()
	end

	local L = v54()

	if L and L.WalkSpeed ~= genv.movespd then
		L.WalkSpeed = genv.movespd
	end
end)

local n9 = 0
local u345
local tween

local function v347()
	v49()

	if not u40 or u41 or u42 or not u43 then
		return
	end

	local v348 = v52()

	if not v348 then
		return
	end

	local v349 = ClientStatCache:Get()

	if not v349 or not v349.Eggs then
		return
	end

	local v350 = (v349.Eggs.ClassicSword or 0) > 0

	if not v350 then
		v350 = (v349.Eggs.ClassicFirebrand or 0) > 0
	end

	if not v350 then
		v350 = (v349.Eggs.ClassicIllumina or 0) > 0
	end

	if not v350 then
		v350 = (v349.Eggs.ClassicRocketLauncher or 0) > 0
	end

	if not v350 then
		return
	end

	local v351 = v112()

	if #v351 == 0 then
		u345 = nil
		n9 = 0

		if tween then
			tween:Cancel()
			tween = nil
		end

		return
	end

	local v352 = v289()

	if v352 then
		local Character = LocalPlayer.Character

		if Character then
			local Tool = Character:FindFirstChildOfClass("Tool")

			if not Tool or Tool.Name ~= t12[v352] then
				v283(v352)
			end
		end
	end

	local v355 = v54()

	if v355 and v355.Parent then
		v355.PlatformStand = true
	end

	if not u43 then
		return
	end

	v56()
	v348.AssemblyLinearVelocity = Vector3.zero
	v348.AssemblyAngularVelocity = Vector3.zero
	table.sort(v351, function(p15, p16)
		return (v348.Position - p15.Position).Magnitude < (v348.Position - p16.Position).Magnitude
	end)

	if not u345 or not u345.Parent then
		n9 += 1

		if n9 > #v351 then
			n9 = 1
		end

		u345 = v351[n9]

		if tween then
			tween:Cancel()
			tween = nil
		end
	end

	if not u345 or not u345.Parent then
		return
	end

	local Position = u345.Position
	local v357 = Position - v348.Position

	if v357.Magnitude < 0.1 then
		return
	end

	local Unit = v357.Unit
	local vector3 = Vector3.new(Unit.X * 5, 0, Unit.Z * 5)
	local v360 = Vector3.new(Position.X, u43, Position.Z) + vector3
	local v361 = cFrameNew(v360) * Angles(1.5707963267948966, 0, 0)
	local Magnitude = (v348.Position - v360).Magnitude

	if Magnitude < 6 then
		pcall(function()
			local Tool = LocalPlayer.Character:FindFirstChildOfClass("Tool")

			if Tool then
				Tool:Activate()
			end
		end)
		u345 = nil

		if tween then
			tween:Cancel()
			tween = nil
		end

		return
	end

	if u16 then
		return
	end

	local v364 = Magnitude / genv.twnspd

	if v364 < 0.1 then
		v364 = 0.1
	end

	if tween then
		tween:Cancel()
	end

	tween = TweenService:Create(v348, TweenInfo.new(v364, Enum.EasingStyle.Linear), {
		CFrame = v361
	})
	tween:Play()
end

task.spawn(function()
	while not u16 do
		if genv.enabled then
			pcall(v347)
		end

		task.wait(0.1)
	end

	if tween then
		tween:Cancel()
		tween = nil
	end

	for _, v in ipairs(t1) do
		pcall(function()
			v:Disconnect()
		end)
	end
end)
task.spawn(function()
	while not u16 do
		if genv.enabled and genv.autoswing then
			if not (u42 or u41 or not (#v276() > 0)) then
				pcall(function()
					local Tool = LocalPlayer.Character:FindFirstChildOfClass("Tool")

					if Tool then
						if Tool.Name == "ClassicRocketLauncher" and module and module.FireFunction then
							local v368 = module.ToolRaycast(1000)

							if v368 then
								module.FireFunction(v368.Position)
							end
						else
							Tool:Activate()
						end
					end
				end)
			end
		end

		task.wait(0.05)
	end
end)

local n10 = 0

task.spawn(function()
	task.wait(5)
	shared.retrowebhook = Events:WaitForChild("RetroChallengeGameOver").OnClientEvent:Once(function(p17)
		task.wait(1)
		pcall(function()
			ReplicatedStorage:WaitForChild("Events"):WaitForChild("RetroChallengeReturnToLobby"):FireServer()
		end)

		if genv.webhook ~= "" then
			local BricksCollected = p17.BricksCollected or 0
			local DamageDealt = p17.DamageDealt or 0
			local FinalScore = p17.FinalScore or 0
			local RoundsCompleted = p17.RoundsCompleted or 0
			local s2 = ""

			if p17.Rewards and #p17.Rewards > 0 then
				local t16 = {}

				for _, reward in ipairs(p17.Rewards) do
					table.insert(t16, (reward.Amount or 1) .. "x " .. (reward.Type or "?"))
				end

				s2 = table.concat(t16, ", ")
			end

			pcall(function()
				local request_ = request
				local t17 = {
					Url = genv.webhook,
					Method = "POST",
					Headers = {
						["Content-Type"] = "application/json"
					}
				}
				local v380 = HttpService
				local JSONEncode = HttpService.JSONEncode
				local t19 = {
					title = "Stats for - " .. LocalPlayer.Name,
					color = 10181046
				}
				local t20 = {
					name = "Bricks",
					value = tostring(BricksCollected),
					inline = true
				}
				local t21 = {
					name = "Damage",
					value = tostring(DamageDealt),
					inline = true
				}
				local t22 = {
					name = "Score",
					value = tostring(FinalScore),
					inline = true
				}
				local t23 = {
					name = "Rounds",
					value = tostring(RoundsCompleted),
					inline = true
				}
				local t24 = {
					name = "Rewards"
				}
				local value = s2 ~= "" and s2

				t24.value = value or "none"
				t24.inline = false

				local fields = {
					t20,
					t21,
					t22,
					t23,
					t24
				}

				t19.fields = fields

				local embeds = { t19 }
				local t18 = {
					embeds = embeds
				}

				t17.Body = JSONEncode(v380, t18)
				request_(t17)
			end)
		end
	end)

	while not u16 do
		local v392 = #v276()

		if v392 > 0 then
			n10 = 0
		elseif n10 == 0 then
			n10 = os.clock()
		end

		if genv.enabled and u40 and not u41 and not u42 and v392 == 0 and n10 > 0 and os.clock() - n10 > 2 then
			v286()

			if v124() then
				local v393 = v52()
				local v394 = v54()

				if v393 and v394 then
					if u44 then
						v394.PlatformStand = false
						v394.WalkSpeed = genv.movespd

						for _, descendant in ipairs(LocalPlayer.Character:GetDescendants()) do
							if descendant:IsA("BasePart") then
								descendant.CanCollide = true
								descendant.AssemblyLinearVelocity = Vector3.zero
								descendant.AssemblyAngularVelocity = Vector3.zero
							end
						end

						v393.CFrame = cFrameNew(v393.Position.X, u44, v393.Position.Z)
					end
				end
			elseif #v215() > 0 and genv.farmtokens then
				pcall(v230)
				n10 = 0
			elseif #v302() > 0 and genv.farmblooms then
				pcall(v309)
				n10 = 0
			end
		end

		task.wait(0.5)
	end
end)
task.spawn(function()
	task.wait(0.5)

	for i = 1, 5 do
		if not genv.enabled or u16 then
			continue
		end

		pcall(v80)
		task.wait(0.3)

		local v398 = ClientStatCache:Get()

		if v398 and v398.Transient and v398.Transient.ClaimedHive then
			break
		end
	end

	task.wait(0.5)

	if genv.enabled then
		pcall(v132)
	end

	task.wait(1)

	while not u16 do
		task.wait(10)

		if genv.enabled then
			pcall(v132)
		end
	end
end)

local function v399(p18)
	local s3 = ""

	for i = 1, p18 do
		s3 ..= string.char(math.random(97, 122))
	end

	return s3
end

local lib = loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))()
local UserInputService = game:GetService("UserInputService")
local v404 = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled

lib:AddTheme({
	Name = "RetroViolet",
	Accent = Color3.fromHex("#7c3aed"),
	Background = Color3.fromHex("#0f0a1a"),
	Outline = Color3.fromHex("#2e1065"),
	Text = Color3.fromHex("#f5f3ff"),
	Placeholder = Color3.fromHex("#6b7280"),
	Button = Color3.fromHex("#4c1d95"),
	Icon = Color3.fromHex("#a78bfa")
})

local v405 = lib:CreateWindow({
	Title = "blubsretro",
	Icon = "sword",
	Author = "Dev: .toop",
	Folder = "blubsretro",
	Size = UDim2.fromOffset(580, 400),
	Transparent = true,
	Theme = "RetroViolet",
	SideBarWidth = 160,
	HideSearchBar = true,
	AutoScale = false
})

v405:EditOpenButton({
	Enabled = true,
	OnlyMobile = false,
	OnlyIcon = true,
	Position = UDim2.new(0.5, 0, 0, 215)
})
setthreadidentity(7)

local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")

if PlayerGui then
	if lib.ScreenGui then
		lib.ScreenGui.Parent = PlayerGui
	end

	if lib.NotificationGui then
		lib.NotificationGui.Parent = PlayerGui
	end
end

local v407 = v405:Tab({
	Title = "Main",
	Icon = "target"
})
local v408 = v407:Toggle({
	Title = "Enable script",
	Icon = "power",
	Value = genv.enabled,
	Callback = function(p19)
		genv.enabled = p19
		v108()

		if not p19 then
			local v409 = v52()
			local v410 = v54()

			if v409 and v410 then
				v410.PlatformStand = false
				v410.WalkSpeed = genv.movespd

				if tween then
					tween:Cancel()
					tween = nil
				end

				if u43 then
					v409.CFrame = cFrameNew(v409.Position.X, u43 + 5, v409.Position.Z)
				end
			end
		end
	end
})

if not v404 then
	v407:Keybind({
		Title = "Toggle keybind",
		Value = genv.keybind,
		Callback = function(p20)
			if p20 and p20 ~= "Escape" then
				genv.keybind = p20
				v108()
			end

			if p20 ~= "Escape" then
				v408:Set(not genv.enabled)
			end
		end
	})
end

local v411 = v407:Section({
	Title = "Mob Focus"
})
local v412 = v411:Toggle({
	Title = "Slimes",
	Icon = "bug",
	Value = genv.mobfocus.slime,
	Callback = function(p21)
		genv.mobfocus.slime = p21
		v108()
	end
})
local v413 = v411:Toggle({
	Title = "Zombies",
	Icon = "skull",
	Value = genv.mobfocus.zombie,
	Callback = function(p22)
		genv.mobfocus.zombie = p22
		v108()
	end
})
local v414 = v407:Section({
	Title = "Automation"
})
local v415 = v414:Toggle({
	Title = "Auto swing",
	Icon = "swords",
	Value = genv.autoswing,
	Callback = function(p23)
		genv.autoswing = p23
		v108()
	end
})
local v416 = v414:Toggle({
	Title = "Farm blooms",
	Icon = "flower-2",
	Value = genv.farmblooms,
	Callback = function(p24)
		genv.farmblooms = p24
		v108()
	end
})
local v417 = v414:Toggle({
	Title = "Farm tokens",
	Icon = "coins",
	Value = genv.farmtokens,
	Callback = function(p25)
		genv.farmtokens = p25
		v108()
	end
})
local v418 = v414:Toggle({
	Title = "Bazooka mode",
	Icon = "rocket",
	Value = genv.bazooka,
	Callback = function(p26)
		genv.bazooka = p26
		v108()
	end
})
local v419 = v414:Toggle({
	Title = "Buy bees",
	Icon = "hexagon",
	Value = genv.buybees,
	Callback = function(p27)
		genv.buybees = p27
		v108()
	end
})
local v420 = v414:Toggle({
	Title = "Auto buy 100 bricks",
	Icon = "box",
	Value = genv.buy100bricks,
	Callback = function(p28)
		genv.buy100bricks = p28
		v108()
	end
})
local v421 = v414:Toggle({
	Title = "Anti lag",
	Icon = "zap",
	Value = genv.antilag,
	Callback = function(p29)
		genv.antilag = p29
		v66(p29)
		v108()
	end
})
local v422 = v407:Section({
	Title = "Movement"
})

v422:Slider({
	Title = "Walk speed",
	Step = 1,
	Value = {
		Min = 16,
		Max = 200,
		Default = genv.movespd
	},
	Callback = function(p30)
		genv.movespd = p30

		local v423 = v54()

		if v423 then
			v423.WalkSpeed = p30
		end

		v108()
	end
})
v422:Slider({
	Title = "Height",
	Desc = "if u die set to -100 or change avatar",
	Step = 1,
	Value = {
		Min = -100,
		Max = -5,
		Default = math.floor(n1 * 100)
	},
	Callback = function(p31)
		n1 = p31 / 100
		u43 = nil
		u44 = nil
		task.defer(v49)
		v108()
	end
})
v422:Slider({
	Title = "Tween speed",
	Step = 10,
	Value = {
		Min = 200,
		Max = 1200,
		Default = genv.twnspd
	},
	Callback = function(p32)
		genv.twnspd = p32
		v108()
	end
})
v422:Button({
	Title = "Tp to hives",
	Callback = function()
		local v424 = v52()

		if v424 then
			v424.CFrame = cFrameNew(-47091.4844, 320.888306, 362.269196)
		end
	end
})
v407:Section({
	Title = "Webhook"
}):Input({
	Title = "Webhook",
	Value = genv.webhook,
	Placeholder = "https://discord.com/api/webhooks/...",
	Callback = function(p33)
		genv.webhook = p33
		v108()
	end
})
v407:Section({
	Title = "Config"
}):Button({
	Title = "Reset config",
	Callback = function()
		if isfile(v106) then
			delfile(v106)
		end

		genv.autoswing = true
		genv.farmblooms = true
		genv.farmtokens = true
		genv.bazooka = false
		genv.buybees = true
		genv.buy100bricks = false
		genv.antilag = false
		genv.movespd = 70
		genv.twnspd = 900
		genv.mobfocus = {
			slime = true,
			zombie = true
		}
		genv.keybind = "B"
		genv.webhook = ""
		v412:Set(true)
		v413:Set(true)
		v415:Set(true)
		v416:Set(true)
		v417:Set(true)
		v418:Set(false)
		v419:Set(true)
		v420:Set(false)
		v421:Set(false)
		v66(false)

		local v425 = v54()

		if v425 then
			v425.WalkSpeed = 70
		end

		lib:Notify({
			Title = "Config reset",
			Icon = "check",
			Duration = 2
		})
	end
})

local v426 = v405:Tab({
	Title = "Info",
	Icon = "info"
})

v426:Paragraph({
	Title = "Safety",
	Desc = "Use on an alt if you're scared of getting wiped. Nobody has been wiped since 2023, but if you're worried - don't run it on your main."
})
v426:Paragraph({
	Title = "Avatar setup",
	Desc = [[Height slider works at -5. You must use standard animations.

Avatar must be Blocky and R15. Set all body scales to max: Height 105%, Width 100%, Head 100%, Proportions 100%, Body Type 100%. Join our discord server for more information and a screenshot of the avatar setup.]]
})
v405:Tab({
	Title = "Credits",
	Icon = "heart"
}):Paragraph({
	Title = "blubsretro",
	Desc = "Dev: .toop",
	Buttons = {
		{
			Title = "Discord",
			Icon = "users",
			Callback = function()
				setclipboard("https://discord.gg/BcnxDQa32N")
				lib:Notify({
					Title = "Copied discord link",
					Icon = "copy",
					Duration = 1.5
				})
			end
		},
		{
			Title = "Copy dev",
			Icon = "user",
			Callback = function()
				setclipboard(".toop")
				lib:Notify({
					Title = "Copied",
					Icon = "copy",
					Duration = 1.5
				})
			end
		}
	}
})
v407:Select()
shared.retroui = lib.ScreenGui
shared.retronotif = lib.NotificationGui
lib:Notify({
	Title = "blubsretro loaded",
	Content = "discord.gg/BcnxDQa32N",
	Icon = "sword",
	Duration = 4
})

if lib.ScreenGui then
	lib.ScreenGui.Destroying:Connect(function()
		u16 = true
		shared.retroui = nil
		shared.retronotif = nil
	end)
end

-- Auto Walling (best-effort: equips trowel and activates)
task.spawn(function()
	while true do
		task.wait(2)
		if not genv.autowall then continue end
		local Character = LocalPlayer.Character
		if not Character then continue end
		local Backpack = LocalPlayer:FindFirstChild("Backpack")
		local Trowel = Backpack and Backpack:FindFirstChild("ClassicTrowel")
		if Trowel then
			local Humanoid = Character:FindFirstChildOfClass("Humanoid")
			if Humanoid then
				Humanoid:EquipTool(Trowel)
				task.wait(0.2)
				Trowel:Activate()
			end
		end
	end
end)