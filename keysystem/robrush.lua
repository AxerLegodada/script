-- Nexbyte - Rob Rush

local unpack_ = unpack or table.unpack
local getgenv_ = getgenv

if getgenv_ then
	getgenv_ = getgenv().NexbyteRobRush
end

if getgenv_ then
	pcall(getgenv().NexbyteRobRush.Unload)
end

-- // WINDUI //
local WindUI = loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))()
local HttpService_ = game:GetService("HttpService")

local function Notify(title, content, duration)
	pcall(function()
		WindUI:Notify({ Title = title, Content = content, Duration = duration or 3, Icon = "zap" })
	end)
end

-- // DISCORD //
local DISCORD_CODE = "eHSbcNUhGC"
local DISCORD_URL = "https://discord.gg/" .. DISCORD_CODE

-- Discord client's local RPC opens the invite straight in the app; clipboard is the fallback
local function OpenDiscord()
	if setclipboard then pcall(setclipboard, DISCORD_URL) end
	local opened = false
	if request then
		for port = 6463, 6472 do
			local ok, res = pcall(request, {
				Url = "http://127.0.0.1:" .. port .. "/rpc?v=1",
				Method = "POST",
				Headers = { ["Content-Type"] = "application/json", ["Origin"] = "https://discord.com" },
				Body = HttpService_:JSONEncode({ cmd = "INVITE_BROWSER", nonce = HttpService_:GenerateGUID(false), args = { code = DISCORD_CODE } }),
			})
			if ok and res and res.StatusCode == 200 then opened = true break end
		end
	end
	Notify("Discord", opened and "Invite opened in Discord. Link also copied." or "Discord app not found. Link copied to clipboard.", 4)
end

-- // THEMES //
local CUSTOM_THEMES = {
	{ Name = "Nexbyte", Accent = "#7C3AED", Background = "#0B0A12", Outline = "#A78BFA", Text = "#F5F3FF", Placeholder = "#7C7A92", Button = "#4C1D95", Icon = "#C4B5FD" },
	{ Name = "Crimson", Accent = "#DC2626", Background = "#100505", Outline = "#F87171", Text = "#FFE4E4", Placeholder = "#8C5050", Button = "#7F1D1D", Icon = "#FCA5A5" },
	{ Name = "Ocean", Accent = "#0284C7", Background = "#06101A", Outline = "#38BDF8", Text = "#E0F2FE", Placeholder = "#5B7A90", Button = "#075985", Icon = "#7DD3FC" },
	{ Name = "Emerald", Accent = "#059669", Background = "#05110C", Outline = "#34D399", Text = "#ECFDF5", Placeholder = "#5A8574", Button = "#065F46", Icon = "#6EE7B7" },
	{ Name = "Sunset", Accent = "#EA580C", Background = "#120A05", Outline = "#FB923C", Text = "#FFF7ED", Placeholder = "#8C6A55", Button = "#9A3412", Icon = "#FDBA74" },
	{ Name = "Sakura", Accent = "#DB2777", Background = "#12060C", Outline = "#F472B6", Text = "#FDF2F8", Placeholder = "#8C5A72", Button = "#9D174D", Icon = "#F9A8D4" },
	{ Name = "Midnight", Accent = "#3F3F46", Background = "#09090B", Outline = "#71717A", Text = "#FAFAFA", Placeholder = "#71717A", Button = "#27272A", Icon = "#A1A1AA" },
}

local ThemeNames = {}
for _, t in ipairs(CUSTOM_THEMES) do
	local data = { Name = t.Name }
	for k, hex in pairs(t) do
		if k ~= "Name" then data[k] = Color3.fromHex(hex) end
	end
	pcall(WindUI.AddTheme, WindUI, data)
	table.insert(ThemeNames, t.Name)
end
table.insert(ThemeNames, "Dark")
table.insert(ThemeNames, "Light")

-- // WINDOW + KEY SYSTEM //
-- Created first so the key gate runs before any hook or ESP is installed
local Window = WindUI:CreateWindow({
	Title = "Nexbyte",
	Icon = "hexagon",
	Author = "Rob Rush",
	Folder = "Nexbyte",
	Size = UDim2.fromOffset(620, 480),
	ToggleKey = Enum.KeyCode.RightShift,
	Theme = "Nexbyte",
	Transparent = true,
	Resizable = true,
	SideBarWidth = 200,
	OpenButton = {
		Title = "Nexbyte",
		CornerRadius = UDim.new(1, 0),
		StrokeThickness = 2,
		Enabled = true,
		Draggable = true,
		OnlyMobile = false,
		Color = ColorSequence.new(Color3.fromHex("#7C3AED"), Color3.fromHex("#C4B5FD")),
	},
	KeySystem = {
		Key = { "Hello2027!" },
		Note = "Nexbyte key system. Get the key from our Discord.",
		URL = DISCORD_URL,
		SaveKey = true,
	},
})

pcall(function()
	Window:Tag({ Title = "v1.0", Icon = "badge-check", Color = Color3.fromHex("#7C3AED"), Radius = 8 })
	Window:Tag({ Title = "Rob Rush", Icon = "swords", Color = Color3.fromHex("#DC2626"), Radius = 8 })
	Window:Tag({ Title = "Discord", Icon = "message-circle", Color = Color3.fromHex("#5865F2"), Radius = 8 })
end)

-- Sidebar categories; tabs are created later by Core.createTab
local Categories = {}
for _, c in ipairs({
	{ "Combat", "swords" },
	{ "Visuals", "palette" },
	{ "Movement", "move" },
	{ "World", "globe" },
	{ "Misc", "package" },
}) do
	Categories[c[1]] = Window:Section({ Title = c[1], Icon = c[2], Opened = true })
end
local Temp = {}
local Shared = {
	Core = {}
}
local game_ = game

local Players = game_:GetService("Players")

Shared.Players = Players

local game_2 = game

Temp.value2 = game_2:GetService("RunService")
Shared.RunService = Temp.value2
Temp.value2 = game
Temp.value3 = Temp.value2.GetService
Temp.value3 = Temp.value3(Temp.value2, "UserInputService")
Shared.UserInputService = Temp.value3
Temp.value3 = Shared.Core

local game_3 = game

Temp.value6 = game_3.GetService
Temp.value6 = Temp.value6(game_3, "TweenService")
Temp.value3.TweenService = Temp.value6
Temp.value3 = Shared.Core
Temp.value6 = game:GetService("ReplicatedStorage")
Temp.value3.ReplicatedStorage = Temp.value6

local value2 = Shared.Players

Temp.value3 = value2.LocalPlayer
Shared.LocalPlayer = Temp.value3
Temp.value3 = workspace.CurrentCamera
Shared.Camera = Temp.value3
Temp.value27 = true

local RightShift = Enum.KeyCode.RightShift

Temp.value3 = {
	AimKey = "Right Mouse",
	MobileAimMode = "Toggle",
	AutoShoot = true,
	TeamCheck = false,
	TargetCriminals = true,
	TargetPolice = true,
	TargetCitizens = true,
	ESP = Temp.value27,
	Boxes = true,
	Names = true,
	Distance = true,
	HealthBars = true,
	MaxDistance = 1500,
	ShowCriminals = true,
	ShowPolice = true,
	ShowCitizens = true,
	LootESP = true,
	LootBags = true,
	LootDropped = true,
	LootPlaced = true,
	LootCargo = true,
	LootMinValue = 250,
	LootDistance = 800,
	BagValueESP = true,
	LiveInventory = true,
	LivePanelMode = "Carried",
	TrunkCargo = true,
	SpotESP = true,
	SpotTier = "High",
	SpotReadyOnly = true,
	SecurityESP = false,
	POIESP = false,
	SaveSettings = true,
	Radar = true,
	RadarRange = 300,
	RadarCriminals = true,
	RadarPolice = true,
	RadarCitizens = true,
	Freecam = false,
	FreecamKey = "P",
	FreecamSpeed = 60,
	CamButton = true,
	CameraFOV = 70,
	CameraFOVEnabled = false,
	Fullbright = false,
	SilentAim = true,
	SilentAimFOV = 180,
	ShowSilentFOV = true,
	CamLock = false,
	CamLockFOV = 150,
	ShowCamLockFOV = true,
	NoRecoil = false,
	NoSpread = true,
	RapidFire = false,
	FireRateBoost = 2,
	CarModifier = false,
	CarSpeedBoost = 0,
	CarFly = false,
	CarFlySpeed = 95,
	CarFlyKey = "F",
	BoostPerformance = false,
	BoostPrevQuality = "",
	MenuKey = RightShift
}
Shared.Settings = Temp.value3
Temp.value3 = Shared.Core
Temp.value12 = Enum
Temp.value8 = Temp.value12.UserInputType.MouseButton2
Temp.value10 = Enum.UserInputType
Temp.value12 = Temp.value10.MouseButton1
Temp.value13 = Enum.KeyCode
Temp.value11 = Temp.value13.E
Temp.value16 = Enum.KeyCode
Temp.value14 = Temp.value16.Q
Temp.value15 = Enum.KeyCode.LeftAlt
Temp.value5 = {
	["Right Mouse"] = Temp.value8,
	["Left Mouse"] = Temp.value12,
	E = Temp.value11,
	Q = Temp.value14,
	["Left Alt"] = Temp.value15
}
Temp.value3.AIM_KEYS = Temp.value5
Temp.value7 = Color3
Temp.value12 = 60
Temp.value5 = Temp.value7.fromRGB
Temp.value8 = 255
Temp.value9 = 60
Temp.value7 = Temp.value5(Temp.value8, Temp.value9, Temp.value12)
Temp.value9 = Color3
Temp.value10 = 130
Temp.value11 = 255
Temp.value9 = Temp.value9.fromRGB(60, Temp.value10, Temp.value11)
Temp.value12 = Color3.fromRGB
Temp.value13 = 220
Temp.value11 = 70
Temp.value10 = Temp.value12(Temp.value11, Temp.value13, 100)
Temp.value3 = {
	Criminal = Temp.value7,
	Police = Temp.value9,
	Citizen = Temp.value10
}
Shared.RoleColors = Temp.value3
Shared.State = {}
Temp.value3 = Shared.Core
Temp.value3.Connections = {}

function Temp.value7(p1)
	local Connections = Shared.Core.Connections

	table.insert(Connections, p1)

	return p1
end

Shared.track = Temp.value7

function Shared.Core.safeRequire(...)
	local v12 = nil

	local function v13()
		local ReplicatedStorage = Shared.Core.ReplicatedStorage

		for _, v in ipairs(v12) do
			ReplicatedStorage = ReplicatedStorage:WaitForChild(v, 5)
		end

		return require(ReplicatedStorage)
	end

	v12 = { ... }

	local ok, result = pcall(v13)

	return ok and result and result or nil
end
function Shared.Core.mountGui(p2)
	local v19 = nil

	local function v20()
		local v21 = v19
		local gethui_ = gethui

		if not gethui_ then
			v21.Parent = gethui_ or game:GetService("CoreGui")

			return
		end

		gethui_ = gethui()
		v21.Parent = gethui_ or game:GetService("CoreGui")
	end

	v19 = p2

	if pcall(v20) and v19.Parent then
		return
	end

	v19.Parent = Shared.LocalPlayer:WaitForChild("PlayerGui")
end

Temp.value8 = Shared.Core.safeRequire("LS_TouchInput")
Shared.TouchInput = Temp.value8
Temp.value8 = Shared.UserInputService.TouchEnabled
Shared.hasTouch = Temp.value8

function Shared.Core.touchMode()
	if not Shared.UserInputService.TouchEnabled then
		return false
	end

	local function v23()
		return Shared.UserInputService.PreferredInput == Enum.PreferredInput.Touch
	end

	local ok, result = pcall(v23)

	if ok then
		return result
	else
		return not Shared.UserInputService.KeyboardEnabled
	end
end

Temp.value12 = Shared.Core.touchMode()
Shared.isTouch = Temp.value12
Temp.value12 = Shared.Core

function Temp.value12.onInputModeChanged() end
function Shared.Core.refreshInputMode()
	Shared.isTouch = Shared.Core.touchMode()
	Shared.Core.onInputModeChanged()
end
function Temp.value11()
	Shared.track(Shared.UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(Shared.Core.refreshInputMode))
end

pcall(Temp.value11)
Temp.value12 = Shared.track
Temp.value11 = Shared.UserInputService
Temp.value13 = Temp.value11.GetPropertyChangedSignal
Temp.value13 = Temp.value13(Temp.value11, "TouchEnabled")
Temp.value14 = Shared.Core.refreshInputMode
Temp.value12(Temp.value13:Connect(Temp.value14))

function Temp.value10()
	if Shared.isTouch then
		return Shared.Camera.ViewportSize / 2
	else
		local value4 = Shared.UserInputService

		return value4.GetMouseLocation(value4)
	end
end
function Temp.value16(p3, p4)
	if p4 then
		local v27 = p3 == "Criminal"

		if v27 then
			v27 = Shared.Settings.TargetCriminals
		end

		if v27 then
			return v27
		end

		v27 = p3 == "Police"

		if v27 then
			v27 = Shared.Settings.TargetPolice
		end

		if v27 then
			return v27
		end

		v27 = p3 == "Citizen"

		if not v27 then
			return v27
		end

		v27 = Shared.Settings.TargetCitizens

		return v27
	else
		local v28 = p3 == "Criminal"

		if v28 then
			v28 = Shared.Settings.ShowCriminals
		end

		if v28 then
			return v28
		end

		v28 = p3 == "Police"

		if v28 then
			v28 = Shared.Settings.ShowPolice
		end

		if v28 then
			return v28
		end

		v28 = p3 == "Citizen"

		if not v28 then
			return v28
		end

		v28 = Shared.Settings.ShowCitizens

		return v28
	end
end

Shared.value14 = Temp.value10
Shared.sameParty = nil

function Temp.value14(p5)
	if not Shared.Settings.TeamCheck then
		return false
	end

	local v29 = Shared.sameParty(p5)

	if v29 then
		return v29
	end

	local attribute = p5:GetAttribute("RRRole")
	local v31 = attribute ~= "Criminal" and attribute ~= "Police" and "Citizen" or attribute
	local attribute2 = Shared.LocalPlayer:GetAttribute("RRRole")

	v29 = v31 == (attribute2 ~= "Criminal" and attribute2 ~= "Police" and "Citizen" or attribute2)

	return v29
end
function Shared.sameParty(p6)
	local attribute = Shared.LocalPlayer:GetAttribute("RRParty")
	local v34

	if attribute == nil then
		v34 = false
	else
		v34 = attribute == p6:GetAttribute("RRParty")
	end

	return v34
end

Shared.isTeammate = Temp.value14

function Temp.value15(p7, p8)
	return p8.Health <= 1 or (p7:GetAttribute("RRState") == "Dead" or p7:GetAttribute("RRLayout") == "Crawl")
end

Shared.value17 = Temp.value16
Shared.value18 = Temp.value15

function Temp.value17(p9)
	if p9 then
		p9 = p9.SeatPart
	end

	if not p9 then
		return nil
	end

	local workspace_ = workspace
	local Cars = workspace_:FindFirstChild("Cars")

	while true do
		local Parent

		if p9 then
			Parent = p9.Parent

			if Parent then
				Parent = p9.Parent ~= Cars

				if Parent then
					Parent = p9.Parent ~= workspace
				end
			end
		else
			Parent = p9
		end

		if not Parent then
			return p9
		end

		p9 = p9.Parent
		workspace_ = p9
	end
end

Shared.value19 = Temp.value17
Temp.value17 = Shared.State
Temp.value23 = {}
Temp.value27 = setmetatable
Temp.value21 = {
	__mode = "k"
}
Temp.value17.CharParts = Temp.value27(Temp.value23, Temp.value21)

local function v38(p10)
	local Character = p10.Character

	if not Character then
		return
	end

	local v40 = Shared.State.CharParts[Character]

	if not (not v40 or (v40.hum.Parent ~= Character or v40.root.Parent ~= Character)) then
		if v40.hum.Health > 0 then
			return Character, v40.hum, v40.root
		end

		return
	end

	local Humanoid = Character:FindFirstChildOfClass("Humanoid")
	local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

	if not (Humanoid and HumanoidRootPart) then
		return
	end

	v40 = {
		hum = Humanoid,
		root = HumanoidRootPart
	}
	Shared.State.CharParts[Character] = v40

	if v40.hum.Health > 0 then
		return Character, v40.hum, v40.root
	end
end

Temp.value20 = Shared.State
Temp.value20.rayParams = RaycastParams.new()
Temp.value20 = Shared.State.rayParams
Temp.value20.FilterType = Enum.RaycastFilterType.Exclude
Temp.value20 = Shared.State.rayParams
Temp.value20.IgnoreWater = true
Temp.value20 = Shared.State
Temp.value28 = 1
Temp.value20._fovScaleCache = Temp.value28
Temp.value20 = Shared.State
Temp.value28 = 70
Temp.value20._fovScaleFOV = Temp.value28

function Shared.State.fovScale()
	return Shared.State._fovScaleCache
end

function Shared.State.refreshFovScale()
	local CameraFOVEnabled = Shared.Settings.CameraFOVEnabled
	local value9, v45, v46

	if not CameraFOVEnabled then
		if CameraFOVEnabled then
			if Shared.Settings.CameraFOV == Shared.State._fovScaleFOV then
				return
			else
				Shared.State._fovScaleFOV = Shared.Settings.CameraFOV
				value9 = Shared.State
				v45 = Shared.Settings.CameraFOV / 2
				v46 = math.rad(v45)
				value9._fovScaleCache = math.tan(v46) / 0.7002075382097097

				return
			end
		else
			Shared.State._fovScaleCache = 1
			Shared.State._fovScaleFOV = 70
		end

		return
	end

	CameraFOVEnabled = Shared.Settings.CameraFOV > 70

	if CameraFOVEnabled then
		if Shared.Settings.CameraFOV == Shared.State._fovScaleFOV then
			return
		else
			Shared.State._fovScaleFOV = Shared.Settings.CameraFOV
			value9 = Shared.State
			v45 = Shared.Settings.CameraFOV / 2
			v46 = math.rad(v45)
			value9._fovScaleCache = math.tan(v46) / 0.7002075382097097

			return
		end
	else
		Shared.State._fovScaleCache = 1
		Shared.State._fovScaleFOV = 70
	end
end

Shared.State.visIgnore = {}

function Temp.value27(p11, _, p12)
	local visIgnore = Shared.State.visIgnore
	local n1 = 1

	visIgnore[n1] = p11

	local Character = Shared.LocalPlayer.Character

	if Character then
		v69 = n1 + 1
		visIgnore[v69] = Character

		local v50 = Shared.value19(Character:FindFirstChildOfClass("Humanoid"))

		if v50 then
			v69 = v69 + 1
			visIgnore[v69] = v50
		end
	else
		v69 = n1
	end

	local Cars = workspace:FindFirstChild("Cars")
	local hit, Instance_, v54

	if not Cars then
		for i = v69 + 1, #visIgnore do
			visIgnore[i] = nil
		end

		Shared.State.rayParams.FilterDescendantsInstances = visIgnore

		if Character then
			Character = Character:FindFirstChild("Head")
		end

		if not Character then
			v72 = Character or Shared.Camera.CFrame.Position
			v73 = p12.Position - v72

			for i = 1, 6 do
				hit = workspace:Raycast(v72, v73, Shared.State.rayParams)

				if not hit then
					return true
				end

				Instance_ = hit.Instance
				v54 = Instance_.Name == "HumanoidRootPart"

				if not v54 then
					if Instance_.Transparency >= 0.95 then
						v54 = not Instance_.CanCollide
					else
						v54 = false
					end
				end

				if not v54 then
					return false
				end

				v69 = v69 + 1
				visIgnore[v69] = Instance_
				Shared.State.rayParams.FilterDescendantsInstances = visIgnore
			end

			return false
		end

		Character = Character.Position
		v72 = Character or Shared.Camera.CFrame.Position
		v73 = p12.Position - v72

		for i = 1, 6 do
			hit = workspace:Raycast(v72, v73, Shared.State.rayParams)

			if not hit then
				return true
			end

			Instance_ = hit.Instance
			v54 = Instance_.Name == "HumanoidRootPart"

			if not v54 then
				if Instance_.Transparency >= 0.95 then
					v54 = not Instance_.CanCollide
				else
					v54 = false
				end
			end

			if not v54 then
				return false
			end

			v69 = v69 + 1
			visIgnore[v69] = Instance_
			Shared.State.rayParams.FilterDescendantsInstances = visIgnore
		end

		return false
	end

	local v58 = v69 + 1

	visIgnore[v58] = Cars

	for i = v58 + 1, #visIgnore do
		visIgnore[i] = nil
	end

	Shared.State.rayParams.FilterDescendantsInstances = visIgnore

	if Character then
		Character = Character:FindFirstChild("Head")
	end

	if not Character then
		v72 = Character or Shared.Camera.CFrame.Position
		v73 = p12.Position - v72

		for i = 1, 6 do
			hit = workspace:Raycast(v72, v73, Shared.State.rayParams)

			if not hit then
				return true
			end

			Instance_ = hit.Instance
			v54 = Instance_.Name == "HumanoidRootPart"

			if not v54 then
				if Instance_.Transparency >= 0.95 then
					v54 = not Instance_.CanCollide
				else
					v54 = false
				end
			end

			if not v54 then
				return false
			end

			v58 = v58 + 1
			visIgnore[v58] = Instance_
			Shared.State.rayParams.FilterDescendantsInstances = visIgnore
		end

		return false
	end

	Character = Character.Position

	local Position = Character or Shared.Camera.CFrame.Position
	local v62 = p12.Position - Position

	for i = 1, 6 do
		hit = workspace:Raycast(Position, v62, Shared.State.rayParams)

		if not hit then
			return true
		end

		Instance_ = hit.Instance
		v54 = Instance_.Name == "HumanoidRootPart"

		if not v54 then
			if Instance_.Transparency >= 0.95 then
				v54 = not Instance_.CanCollide
			else
				v54 = false
			end
		end

		if not v54 then
			return false
		end

		v58 = v58 + 1
		visIgnore[v58] = Instance_
		Shared.State.rayParams.FilterDescendantsInstances = visIgnore
	end

	return false
end

Shared.value20 = Temp.value27
Shared.Core.WeaponConfig = Shared.Core.safeRequire("RobRushWeapons", "Config")

function Shared.Core.weaponRange()
	local Character = Shared.LocalPlayer.Character
	local WeaponConfig = Shared.Core.WeaponConfig
	local range

	if WeaponConfig then
		if not Character then
			if type(Character) == "table" then
				range = Character.range
			else
				range = false
			end

			return range or 535
		end

		Character = Shared.Core.WeaponConfig[Character:GetAttribute("Weapon") or ""]
	else
		Character = WeaponConfig
	end

	if type(Character) == "table" then
		range = Character.range
	else
		range = false
	end

	return range or 535
end

Shared.aiming = false
Temp.value27 = nil
Shared.lockedTarget = Temp.value27
Temp.value27 = nil
Shared.value23 = Temp.value27
Shared.State.LOCK_GRACE = 0.6
Temp.value27 = Shared.State
Temp.value27.findTargetAt = 0
Temp.value27 = Shared.State

function Temp.value24(p13, p14)
	local v67, v68 = Shared.Camera:WorldToViewportPoint(p13)

	return (not v68 or v67.Z <= 0) and math.huge or (Vector2.new(v67.X, v67.Y) - p14 or Shared.value14()).Magnitude * Shared.State.fovScale()
end

Temp.value27.findTargetCache = nil

function Shared.Core.aimKeyMatches(p15)
	local v70 = Shared.Core.AIM_KEYS[Shared.Settings.AimKey]

	return p15.UserInputType == v70 and true or p15.KeyCode == v70
end
function Temp.value18(p16)
	Shared.aiming = p16
	Shared.lockedTarget = nil
	Shared.value23 = nil
end

Shared.setAiming = Temp.value18

local function v71(p17, _)
	local RRHitHead = p17:FindFirstChild("RRHitHead")
	local isBasePart

	if RRHitHead then
		isBasePart = RRHitHead:IsA("BasePart")
	else
		isBasePart = RRHitHead
	end

	if isBasePart then
		return RRHitHead
	else
		return p17.FindFirstChild(p17, "Head")
	end
end

function Temp.value29(p18, p19)
	if p18 == Shared.LocalPlayer and true or not p18.Parent then
		return nil
	end

	if Shared.sameParty(p18) or Shared.isTeammate(p18) then
		return nil
	end

	local attribute = p18:GetAttribute("RRRole")
	local v74 = attribute ~= "Criminal" and attribute ~= "Police" and "Citizen" or attribute

	if not Shared.value17(v74, true) then
		return nil
	end

	local attribute2 = Shared.LocalPlayer:GetAttribute("RRRole")
	local v76

	if (attribute2 ~= "Criminal" and attribute2 ~= "Police" and "Citizen" or attribute2) == "Police" then
		v76 = v74 ~= "Criminal"
	else
		v76 = false
	end

	if v76 then
		return nil
	end

	local v77, v78 = v38(p18)

	if not v77 or Shared.value18(v77, v78) then
		return nil
	end

	local RRHitHead = v77:FindFirstChild("RRHitHead")
	local isBasePart

	if RRHitHead then
		isBasePart = RRHitHead:IsA("BasePart")
	else
		isBasePart = RRHitHead
	end

	if not isBasePart then
		RRHitHead = v77.FindFirstChild(v77, "Head")
	end

	if not RRHitHead then
		return nil
	end

	local Character = Shared.LocalPlayer.Character

	if Character then
		Character = Character:FindFirstChild("Head")
	end

	local v82 = Shared.Core.weaponRange() * (p19 and 1.15 or 1)

	if Character then
	elseif Character then
		return nil
	else
		return RRHitHead, v77, v78
	end

	Character = v82 < (RRHitHead.Position - Character.Position).Magnitude

	if Character then
		return nil
	else
		return RRHitHead, v77, v78
	end
end

Shared.value25 = Temp.value29
Shared.value26 = Temp.value24

local function v83(p20)
	local SilentAimFOV = p20 or Shared.Settings.SilentAimFOV
	local v85 = nil
	local v86 = nil

	for _, cachedPlayer in ipairs(Shared.State.cachedPlayers) do
		local v89, v90, v91 = Shared.value25(cachedPlayer)

		if v89 then
			local v92 = Shared.value26(v89.Position)
			local v93

			if v92 <= SilentAimFOV then
				v93 = Shared.value20(v90, v91, v89)
			else
				v93 = false
			end

			if v93 then
				v86 = v89
				v85 = cachedPlayer
				SilentAimFOV = v92
			end
		end
	end

	return v85, v86
end

function Shared.Core.syncMobileAim()
	if not Shared.isTouch or Shared.Settings.MobileAimMode ~= "Fire Button" then
		return
	end

	local v94 = Shared.TouchInput ~= nil

	if v94 then
		v94 = Shared.TouchInput.firing == true or Shared.TouchInput.aiming == true
	end

	if v94 == Shared.aiming then
		return
	end

	Shared.setAiming(v94)
end

Shared.State.AUTO_SHOOT_SETTLE = 0.02
Shared.value27 = false
Shared.value28 = 0
Shared.value29 = nil

function Shared.Core.holdingGun()
	local Character = Shared.LocalPlayer.Character

	if Character then
		Character = Character:GetAttribute("Weapon")
	end

	local WeaponConfig = Shared.Core.WeaponConfig

	if WeaponConfig then
		if Character then
			Character = Shared.Core.WeaponConfig[Character]
		end
	else
		Character = WeaponConfig
	end

	local v97 = type(Character) == "table"

	if not v97 then
		return v97
	end

	v97 = Character.kind == "gun"

	return v97
end
function Shared.Core.wantAutoShoot(p21)
	local AutoShoot = Shared.Settings.AutoShoot

	if AutoShoot then
		AutoShoot = Shared.isTouch

		if AutoShoot then
			AutoShoot = Shared.TouchInput

			if AutoShoot then
				AutoShoot = Shared.TouchInput.Trigger
			end
		end
	end

	if not AutoShoot then
		return false
	end

	if Shared.Settings.MobileAimMode == "Fire Button" then
		return false
	end

	local Character, Humanoid

	if p21 then
	elseif p21 then
		if os.clock() - Shared.value28 < Shared.State.AUTO_SHOOT_SETTLE then
			return false
		else
			Character = Shared.LocalPlayer.Character

			if Character then
				Humanoid = Character:FindFirstChildOfClass("Humanoid")
			else
				Humanoid = Character
			end

			if not Humanoid or (Humanoid.Health <= 0 and true or Humanoid.SeatPart) then
				return false
			elseif Character:GetAttribute("RRState") or (Shared.LocalPlayer:GetAttribute("RRMenuOpen") or Shared.LocalPlayer:GetAttribute("RRCityMapOpen")) then
				return false
			else
				return Shared.Core.holdingGun()
			end
		end
	else
		return false
	end

	p21 = Shared.lockedTarget

	if p21 then
		if os.clock() - Shared.value28 < Shared.State.AUTO_SHOOT_SETTLE then
			return false
		else
			Character = Shared.LocalPlayer.Character

			if Character then
				Humanoid = Character:FindFirstChildOfClass("Humanoid")
			else
				Humanoid = Character
			end

			if not Humanoid or (Humanoid.Health <= 0 and true or Humanoid.SeatPart) then
				return false
			elseif Character:GetAttribute("RRState") or (Shared.LocalPlayer:GetAttribute("RRMenuOpen") or Shared.LocalPlayer:GetAttribute("RRCityMapOpen")) then
				return false
			else
				return Shared.Core.holdingGun()
			end
		end
	else
		return false
	end
end
function Shared.Core.setAutoShoot(p22)
	if p22 then
		Shared.value27 = true
		Shared.TouchInput.firing = true
		Shared.TouchInput.Trigger:Fire(true)

		return
	end

	if not Shared.value27 then
		return
	end

	Shared.value27 = false
	Shared.TouchInput.firing = false
	Shared.TouchInput.Trigger:Fire(false)
end
function Shared.State.autoShootStep(p23)
	Shared.Core.setAutoShoot(Shared.Core.wantAutoShoot(p23))
end

Shared.RunService:BindToRenderStep("NexbyteAimbot", Enum.RenderPriority.Camera.Value + 10, function()
	local CurrentCamera = workspace.CurrentCamera

	Shared.Camera = CurrentCamera
	Shared.State.noRecoilSync()
	Shared.State.noSpreadSync()
	Shared.State.rapidFireSync()
	Shared.State.syncState()

	local FC = Shared.State.FC

	if FC then
		FC = Shared.State.FC.on
	end

	if FC then
		if Shared.aiming then
			Shared.setAiming(false)
		end

		local value27 = Shared.value27

		if value27 then
			value27 = Shared.TouchInput
		end

		if not value27 then
			return
		end

		pcall(Shared.Core.setAutoShoot, false)

		return
	end

	Shared.Core.syncMobileAim()

	if not Shared.Settings.SilentAim then
		Shared.State.silentPaused = false
	end

	local value12 = Shared.hasTouch

	if value12 then
		value12 = Shared.Settings.SilentAim

		if value12 then
			value12 = not Shared.State.silentPaused

			if value12 then
				value12 = not Shared.aiming
			end
		end
	end

	if value12 then
		Shared.setAiming(true)
	end

	local value122 = Shared.hasTouch

	if value122 then
		value122 = Shared.Settings.SilentAim

		if value122 then
			value122 = Shared.State.silentPaused

			if value122 then
				value122 = Shared.aiming
			end
		end
	end

	if value122 then
		Shared.setAiming(false)
	end

	local value123 = Shared.hasTouch

	if value123 then
		value123 = not Shared.Settings.SilentAim

		if value123 then
			value123 = not Shared.Settings.CamLock

			if value123 then
				value123 = Shared.aiming
			end
		end
	end

	if value123 then
		Shared.setAiming(false)
	end

	local SilentAim = Shared.Settings.SilentAim or Shared.Settings.CamLock

	if SilentAim then
		SilentAim = Shared.aiming
	end

	if SilentAim then
		if Shared.lockedTarget then
			local v108, v109 = v38(Shared.lockedTarget)

			if not v108 or Shared.value18(v108, v109) then
				Shared.lockedTarget = nil
				Shared.value23 = nil
			elseif Shared.State.SA_RAYCAST_HOOKED then
				local RRHitHead = v108:FindFirstChild("RRHitHead")
				local isBasePart

				if RRHitHead then
					isBasePart = RRHitHead:IsA("BasePart")
				else
					isBasePart = RRHitHead
				end

				if not isBasePart then
					RRHitHead = v108.FindFirstChild(v108, "Head")
				end

				local Character = Shared.LocalPlayer.Character

				if Character then
					Character = Character:FindFirstChild("Head")
				end

				if RRHitHead then
					if Character then
						Character = (RRHitHead.Position - Character.Position).Magnitude > Shared.Core.weaponRange() * 1.15
					end
				else
					Character = RRHitHead
				end

				if Character then
					Shared.lockedTarget = nil
					Shared.value23 = nil
				else
					if RRHitHead then
						RRHitHead = not Shared.value20(v108, v109, RRHitHead)
					end

					if RRHitHead then
						local CamLock = Shared.Settings.CamLock

						if CamLock then
							CamLock = not Shared.Settings.SilentAim
						end

						if CamLock then
							Shared.value23 = Shared.value23 or os.clock()

							local now = os.clock()

							if now - (Shared.State.visSwapAt or 0) >= 0.15 then
								Shared.State.visSwapAt = now

								local CamLockFOV = Shared.Settings.CamLockFOV
								local v116 = nil

								for _, cachedPlayer in ipairs(Shared.State.cachedPlayers) do
									local v119, v120, v121 = Shared.value25(cachedPlayer)

									if v119 then
										local v122 = Shared.value26(v119.Position)
										local v123

										if v122 <= CamLockFOV then
											v123 = Shared.value20(v120, v121, v119)
										else
											v123 = false
										end

										if v123 then
											v116 = cachedPlayer
											CamLockFOV = v122
										end
									end
								end

								if v116 then
									Shared.lockedTarget = v116
									Shared.value23 = nil
								end
							end

							local value23 = Shared.value23

							if value23 then
								value23 = now - Shared.value23 >= 2
							end

							if value23 then
								Shared.lockedTarget = nil
								Shared.value23 = nil
							end
						else
							Shared.value23 = Shared.value23 or os.clock()

							if os.clock() - Shared.value23 >= Shared.State.LOCK_GRACE then
								Shared.lockedTarget = nil
								Shared.value23 = nil
							end
						end
					else
						Shared.value23 = nil
					end
				end
			else
				local RRHitHead = v108:FindFirstChild("RRHitHead")
				local isBasePart

				if RRHitHead then
					isBasePart = RRHitHead:IsA("BasePart")
				else
					isBasePart = RRHitHead
				end

				if not isBasePart then
					RRHitHead = v108.FindFirstChild(v108, "Head")
				end

				if RRHitHead and Shared.value20(v108, v109, RRHitHead) then
					Shared.value23 = nil
				else
					local CamLock = Shared.Settings.CamLock

					if CamLock then
						CamLock = not Shared.Settings.SilentAim
					end

					if CamLock then
						Shared.value23 = Shared.value23 or os.clock()

						local now = os.clock()

						if now - (Shared.State.visSwapAt or 0) >= 0.15 then
							Shared.State.visSwapAt = now

							local CamLockFOV = Shared.Settings.CamLockFOV
							local v130 = nil

							for _, cachedPlayer in ipairs(Shared.State.cachedPlayers) do
								local v133, v134, v135 = Shared.value25(cachedPlayer)

								if v133 then
									local v136 = Shared.value26(v133.Position)
									local v137

									if v136 <= CamLockFOV then
										v137 = Shared.value20(v134, v135, v133)
									else
										v137 = false
									end

									if v137 then
										v130 = cachedPlayer
										CamLockFOV = v136
									end
								end
							end

							if v130 then
								Shared.lockedTarget = v130
								Shared.value23 = nil
							end
						end

						local value23 = Shared.value23

						if value23 then
							value23 = now - Shared.value23 >= 2
						end

						if value23 then
							Shared.lockedTarget = nil
							Shared.value23 = nil
						end
					else
						Shared.value23 = Shared.value23 or os.clock()

						if os.clock() - Shared.value23 >= Shared.State.LOCK_GRACE then
							Shared.lockedTarget = nil
							Shared.value23 = nil
						end
					end
				end
			end
		end
	else
		Shared.lockedTarget = nil
		Shared.value23 = nil
	end

	local value22 = Shared.lockedTarget

	if value22 then
		if SilentAim then
			value22 = Shared.Settings.SilentAim

			if value22 then
				value22 = not Shared.Settings.CamLock
			end
		else
			value22 = SilentAim
		end
	end

	if value22 then
		local v140 = v38(Shared.lockedTarget)
		local RRHitHead

		if v140 then
			RRHitHead = v140:FindFirstChild("RRHitHead")

			local isBasePart

			if RRHitHead then
				isBasePart = RRHitHead:IsA("BasePart")
			else
				isBasePart = RRHitHead
			end

			if not isBasePart then
				RRHitHead = v140.FindFirstChild(v140, "Head")
			end
		else
			RRHitHead = v140
		end

		if RRHitHead and Shared.value26(RRHitHead.Position) > Shared.Settings.SilentAimFOV * 1.5 then
			Shared.lockedTarget = nil
			Shared.value23 = nil
		end
	end

	if not Shared.lockedTarget and SilentAim then
		local now = os.clock()

		if now - Shared.State.findTargetAt >= 0.07 then
			Shared.State.findTargetAt = now

			local CamLock = Shared.Settings.CamLock

			if CamLock then
				CamLock = Shared.Settings.CamLockFOV
			end

			local SilentAimFOV = CamLock or Shared.Settings.SilentAimFOV

			Shared.State.findTargetCache = v83(SilentAimFOV)
		end

		Shared.lockedTarget = Shared.State.findTargetCache
	end

	if Shared.lockedTarget ~= Shared.value29 then
		os.clock()
	end

	local CamLock = Shared.Settings.CamLock

	if CamLock then
		CamLock = Shared.aiming

		if CamLock then
			CamLock = Shared.lockedTarget
		end
	end

	if CamLock then
		local Character = Shared.lockedTarget.Character

		if Character then
			Character = Character:FindFirstChild("RRHitHead") or Character:FindFirstChild("Head")
		end

		local value6

		if Character then
			value6 = Shared.Camera
		else
			value6 = Character
		end

		if value6 then
			Shared.Camera.CFrame = CFrame.lookAt(Shared.Camera.CFrame.Position, Character.Position)
		end
	end

	local v150

	if Shared.lockedTarget == nil then
		v150 = false
	else
		v150 = Shared.value23 == nil
	end

	local value222

	if v150 then
		value222 = Shared.lockedTarget

		if value222 then
			value222 = Shared.Settings.SilentAim

			if value222 then
				value222 = Shared.State.SA

				if value222 then
					value222 = Shared.State.SA.reportAim
				end
			end
		end
	else
		value222 = v150
	end

	if value222 then
		local now = os.clock()

		if now - (Shared.State.lastAimReport or 0) >= 0.15 then
			Shared.State.lastAimReport = now

			local Character = Shared.lockedTarget.Character

			if Character then
				Character = Character.FindFirstChild(Character, "RRHitHead") or Character:FindFirstChild("Head")
			end

			if Character then
				pcall(Shared.State.SA.reportAim, Character)
			end
		end
	end

	if not Shared.TouchInput then
		return
	end

	pcall(Shared.State.autoShootStep, v150)
end)
Shared.Core.previousAimAssist = Shared.LocalPlayer:GetAttribute("RRAimAssistOff")

if getgenv then
	local NexbyteAimAssistPrev = getgenv().NexbyteAimAssistPrev
	local v155

	if type(NexbyteAimAssistPrev) == "table" then
		v155 = NexbyteAimAssistPrev.player == Shared.LocalPlayer
	else
		v155 = false
	end

	if v155 then
		Shared.Core.previousAimAssist = NexbyteAimAssistPrev.value
	else
		getgenv().NexbyteAimAssistPrev = {
			player = Shared.LocalPlayer,
			value = Shared.Core.previousAimAssist
		}
	end
end

Shared.State.VEL = {}
Shared.State.LEAD_BASE = 0.12
Shared.State.LEAD_REF_DIST = 80
Shared.State.LEAD_CAR_MULT = 1.4
Shared.State.LEAD_MIN = 0.04
Shared.State.LEAD_MAX = 0.35
Shared.State.CAR_AIM_UP = 0.2
Shared.State.lastAimReport = 0

local function v156(p24)
	if p24 == Shared.LocalPlayer then
		return
	end

	local Character = p24.Character

	if Character then
		Character = Character:FindFirstChild("HumanoidRootPart")
	end

	if not Character then
		return
	end

	local now = tick()
	local Position = Character.Position
	local v160 = Shared.State.VEL[p24]

	if not v160 then
		Shared.State.VEL[p24] = {
			pos = Position,
			time = now,
			vel = Vector3.zero
		}

		return
	end

	local v161 = now - v160.time
	local v162

	if v161 > 0.005 then
		v162 = v161 < 0.5
	else
		v162 = false
	end

	if not v162 then
		v160.pos = Position
		v160.time = now

		return
	end

	v160.vel = (Position - v160.pos) / v161
	v160.pos = Position
	v160.time = now
end

Shared.State.velAcc = 1

local value10 = Shared.track
local Heartbeat = Shared.RunService.Heartbeat

value10(unpack_({ Heartbeat.Connect(Heartbeat, function(p25)
		Shared.State.velAcc = Shared.State.velAcc + p25

		if Shared.State.velAcc < 0.05 then
			return
		end

		Shared.State.velAcc = 0
		pcall(function()
			for _, cachedPlayer in ipairs(Shared.State.cachedPlayers) do
				v156(cachedPlayer)
			end
		end)
	end) }))
Shared.track(Shared.Players.PlayerRemoving:Connect(function(player)
	Shared.State.VEL[player] = nil
end))

local RobRushCars = Shared.Core.ReplicatedStorage:FindFirstChild("RobRushCars")
local value9 = Shared.State

if RobRushCars then
	RobRushCars = RobRushCars:FindFirstChild("CarAction")
end

Temp.value1 = Temp.value1
value9.carActionRemote = RobRushCars
Shared.State.antiTumbleEvent = nil
Shared.State.antiTumbleSentUp = false
Shared.State.antiTumbleConns = {}

function Shared.value30()
	if not Shared.State.antiTumbleEvent then
		return
	end

	local getconnections_ = getconnections

	if type(getconnections_) ~= "function" then
		return
	end

	for _, antiTumbleConn in ipairs(Shared.State.antiTumbleConns) do
		pcall(function()
			antiTumbleConn:Disconnect()
		end)
	end

	Shared.State.antiTumbleConns = {}

	local v172 = getconnections(Shared.State.antiTumbleEvent.OnClientEvent)

	if #v172 == 0 then
		return
	end

	for _, v in ipairs(v172) do
		local Function = v.Function

		if Function then
			local u176 = nil

			local function v177()
				u176 = debug.info(Function, "s")
			end

			u176 = ""
			pcall(v177)

			if u176:find("Animate") then
				v:Disconnect()

				local connection = Shared.State.antiTumbleEvent.OnClientEvent:Connect(function(p26, p27, p28, p29, p30)
					if p26 ~= "launch" then
						Function(p26, p27, p28, p29, p30)
					end
				end)

				Shared.track(connection)

				local antiTumbleConns = Shared.State.antiTumbleConns

				table.insert(antiTumbleConns, connection)
			end
		end
	end

	local connection = Shared.State.antiTumbleEvent.OnClientEvent:Connect(function(p31)
		if p31 ~= "launch" then
			return
		end

		task.defer(function()
			local Character = Shared.LocalPlayer.Character

			if not Character then
				return
			end

			local attribute = Character:GetAttribute("RRState")
			local v183

			if attribute == "Tumble" then
				v183 = false
			else
				v183 = attribute ~= nil
			end

			if v183 then
				return
			end

			Character.SetAttribute(Character, "RRState", nil)
			Shared.State.antiTumbleEvent:FireServer("up")

			local Humanoid = Character:FindFirstChildOfClass("Humanoid")

			if not Humanoid then
				return
			end

			Humanoid.PlatformStand = false
			Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
		end)
	end)

	Shared.track(connection)

	local antiTumbleConns = Shared.State.antiTumbleConns

	table.insert(antiTumbleConns, connection)

	return true
end

task.spawn(function()
	local function v186()
		local RobRushCharacter = Shared.Core.ReplicatedStorage:WaitForChild("RobRushCharacter", 30)

		if RobRushCharacter then
			return RobRushCharacter.WaitForChild(RobRushCharacter, "CharacterEvent", 30)
		else
			return nil
		end
	end

	Shared.State.antiTumbleEvent = v186()

	if not Shared.State.antiTumbleEvent then
		return
	end

	task.wait(10)
	Shared.value30()
	Shared.State.antiTumbleReady = true
	Shared.track(Shared.LocalPlayer.CharacterAdded:Connect(function()
		local antiTumbleEvent = Shared.State.antiTumbleEvent

		if not antiTumbleEvent then
			if antiTumbleEvent then
				task.wait(3)
			else
				Shared.State.antiTumbleReady = false
				Shared.State.antiTumbleEvent = v186()

				if not Shared.State.antiTumbleEvent then
					return
				end

				task.wait(10)
			end

			Shared.value30()
			Shared.State.antiTumbleReady = true

			return
		end

		antiTumbleEvent = Shared.State.antiTumbleEvent.Parent

		if not antiTumbleEvent then
			if antiTumbleEvent then
				task.wait(3)
			else
				Shared.State.antiTumbleReady = false
				Shared.State.antiTumbleEvent = v186()

				if not Shared.State.antiTumbleEvent then
					return
				end

				task.wait(10)
			end

			Shared.value30()
			Shared.State.antiTumbleReady = true

			return
		end

		antiTumbleEvent = Shared.State.antiTumbleEvent.Parent.Parent

		if antiTumbleEvent then
			task.wait(3)
		else
			Shared.State.antiTumbleReady = false
			Shared.State.antiTumbleEvent = v186()

			if not Shared.State.antiTumbleEvent then
				return
			end

			task.wait(10)
		end

		Shared.value30()
		Shared.State.antiTumbleReady = true
	end))
end)
Shared.State.tumbleAcc = 1
Shared.track(unpack_({ Shared.RunService.Heartbeat:Connect(function(dt)
		Shared.State.tumbleAcc = Shared.State.tumbleAcc + dt

		if Shared.State.tumbleAcc < 0.1 then
			return
		end

		Shared.State.tumbleAcc = 0

		local Character = Shared.LocalPlayer.Character

		if not Character then
			Shared.State.antiTumbleSentUp = false

			return
		end

		local attribute = Character:GetAttribute("RRState")

		if attribute == "Tumble" then
			Character:SetAttribute("RRState", nil)

			local v191 = not Shared.State.antiTumbleSentUp

			if v191 then
				v191 = Shared.State.antiTumbleEvent
			end

			local PlatformStand

			if not v191 then
				v218 = Character:FindFirstChildOfClass("Humanoid")

				if v218 then
					PlatformStand = v218.PlatformStand
				else
					PlatformStand = v218
				end

				if PlatformStand then
					v218.PlatformStand = false

					return
				else
					return
				end
			end

			Shared.State.antiTumbleSentUp = true
			Shared.State.antiTumbleEvent:FireServer("up")

			local Humanoid = Character:FindFirstChildOfClass("Humanoid")

			if Humanoid then
				PlatformStand = Humanoid.PlatformStand
			else
				PlatformStand = Humanoid
			end

			if PlatformStand then
				Humanoid.PlatformStand = false

				return
			else
				return
			end
		else
			if attribute ~= nil then
				return
			end

			Shared.State.antiTumbleSentUp = false
		end
	end) }))
Shared.State.carFlying = false
Shared.State.carFlyYaw = 0
Shared.State.carFlyVel = Vector3.zero
Shared.State.carFlyLift = 0

function Shared.State.startCarFly()
	if Shared.State.carFlying then
		return
	end

	local Character = Shared.LocalPlayer.Character

	if Character then
		Character = Character:FindFirstChildOfClass("Humanoid")
	end

	if Character then
		Character = Character.SeatPart
	end

	local v195 = not Character

	if not v195 then
		v195 = Character.Name ~= "DriverSeat"

		if v195 then
			v195 = not Character:IsA("VehicleSeat")
		end
	end

	if v195 then
		return
	end

	local workspace_ = workspace
	local Cars = workspace_:FindFirstChild("Cars")

	while true do
		if true then
			local Parent

			if Character then
				Parent = Character.Parent

				if Parent then
					if Character.Parent == Cars then
						Parent = false
					else
						Parent = Character.Parent ~= workspace
					end
				end
			else
				Parent = Character
			end
		end

		if not v223 then
			if Character then
				Character = Character:FindFirstChild("Chassis")
			end

			if not Character then
				Shared.State.carFlyVel = Vector3.zero
				Shared.State.carFlyLift = 0
				Shared.State.carFlying = true

				return
			end

			local LookVector = Character.CFrame.LookVector
			local value92 = Shared.State
			local X = LookVector.X
			local Z = LookVector.Z

			value92.carFlyYaw = math.atan2(X, Z)
			Shared.State.carFlyVel = Vector3.zero
			Shared.State.carFlyLift = 0
			Shared.State.carFlying = true

			return
		end

		Character = Character.Parent
		workspace_ = Character
	end
end
function Shared.State.stopCarFly()
	Shared.State.carFlying = false
	Shared.State.carFlyLift = 0
end
function Shared.State.toggleCarFly()
	if Shared.State.carFlying then
		Shared.State.stopCarFly()
	else
		Shared.State.startCarFly()
	end
end

local RobRushCars2 = Shared.Core.safeRequire("RobRushCars", "CarPhysics")
local __index

if RobRushCars2 then
	__index = RobRushCars2.__index
else
	__index = RobRushCars2
end

if __index then
	Shared.State.carOrigStep = Shared.State.carOrigStep or RobRushCars2.__index.step

	function RobRushCars2.__index.step(p32, p33, p34)
		local CarModifier = Shared.Settings.CarModifier
		local CarSpeedBoost = Shared.Settings.CarSpeedBoost
		local v207

		if CarModifier then
			v207 = "on_" .. CarSpeedBoost
		else
			v207 = CarModifier
		end

		local nexbyteTuned = v207 or "off"

		if p32._nexbyteTuned ~= nexbyteTuned then
			if p32._nexbyteOrig then
				for k, v in pairs(p32._nexbyteOrig) do
					p32.p[k] = v
				end
			end

			if CarModifier then
				CarModifier = p32.p
			end

			if CarModifier then
				if not p32._nexbyteOrig then
					p32._nexbyteOrig = {
						grip = p32.p.grip,
						mu = p32.p.mu,
						alphaPeak = p32.p.alphaPeak,
						zeta = p32.p.zeta,
						a0 = p32.p.a0,
						t100 = p32.p.t100,
						vTop = p32.p.vTop
					}
				end

				p32.p.grip = p32._nexbyteOrig.grip * 3
				p32.p.mu = p32._nexbyteOrig.mu * 2
				p32.p.alphaPeak = p32._nexbyteOrig.alphaPeak * 3
				p32.p.zeta = 0.85
				p32.p.a0 = p32._nexbyteOrig.a0 * 1.5
				p32.p.t100 = p32._nexbyteOrig.t100 * 0.65

				if CarSpeedBoost > 0 then
					p32.p.vTop = p32._nexbyteOrig.vTop * (1 + CarSpeedBoost / 100)
				end
			end

			p32._nexbyteTuned = nexbyteTuned
		end

		Shared.State.carOrigStep(p32, p33, p34)

		local carFlying = Shared.State.carFlying

		if carFlying then
			carFlying = not Shared.Settings.CarFly
		end

		if carFlying then
			Shared.State.stopCarFly()
		end

		if not Shared.State.carFlying then
			return
		end

		local Character = Shared.LocalPlayer.Character

		if Character then
			Character = Character:FindFirstChildOfClass("Humanoid")
		end

		local SeatPart

		if Character then
			SeatPart = Character.SeatPart
		else
			SeatPart = Character
		end

		if not SeatPart then
			return
		end

		if p32.seat ~= Character.SeatPart then
			return
		end

		local chassis = p32.chassis
		local AssemblyMass = chassis.AssemblyMass
		local Position = chassis.Position
		local _ = chassis.AssemblyLinearVelocity
		local _ = chassis.CFrame.LookVector
		local ThrottleFloat = p32.seat.ThrottleFloat
		local SteerFloat = p32.seat.SteerFloat
		local carFlyLift = Shared.State.carFlyLift or 0

		if not (Shared.isTouch or Shared.UserInputService:GetFocusedTextBox()) then
			local v222 = Shared.UserInputService:IsKeyDown(Enum.KeyCode.Space) and 1 or carFlyLift

			carFlyLift = Shared.UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) and -1 or v222
		end

		Shared.State.carFlyYaw = Shared.State.carFlyYaw - SteerFloat * 6 * p33

		local vector3New = Vector3.new
		local carFlyYaw = Shared.State.carFlyYaw
		local v225 = math.sin(carFlyYaw)
		local carFlyYaw2 = Shared.State.carFlyYaw
		local v227 = -vector3New(v225, 0, (math.cos(carFlyYaw2)))
		local vector3 = Vector3.zero
		local CarFlySpeed = Shared.Settings.CarFlySpeed
		local v230 = CarFlySpeed * 0.7
		local v231 = math.floor(v230)

		if math.abs(ThrottleFloat) > 0.05 then
			vector3 = vector3 + v227 * (ThrottleFloat * CarFlySpeed)
		end

		if math.abs(carFlyLift) > 0.01 then
			vector3 = vector3 + Vector3.new(0, carFlyLift * v231, 0)
		end

		local v232 = vector3.Magnitude > 0.1 and 0.15 or 0.08
		local v233 = p33 / math.max(v232, 0.001)
		local v234 = math.clamp(v233, 0, 1)

		Shared.State.carFlyVel = Shared.State.carFlyVel + (vector3 - Shared.State.carFlyVel) * v234

		local v235 = CarFlySpeed * 1.3

		if not (v235 < Shared.State.carFlyVel.Magnitude) then
			chassis.AssemblyLinearVelocity = Shared.State.carFlyVel
			p32.vforce.Force = Vector3.new(0, AssemblyMass * workspace.Gravity, 0)
			chassis.AssemblyAngularVelocity = Vector3.zero
			chassis.CFrame = CFrame.new(Position) * CFrame.fromEulerAnglesYXZ(0, Shared.State.carFlyYaw, 0)
			p32.torque.Torque = Vector3.zero

			return
		end

		Shared.State.carFlyVel = Shared.State.carFlyVel.Unit * v235
		chassis.AssemblyLinearVelocity = Shared.State.carFlyVel
		p32.vforce.Force = Vector3.new(0, AssemblyMass * workspace.Gravity, 0)
		chassis.AssemblyAngularVelocity = Vector3.zero
		chassis.CFrame = CFrame.new(Position) * CFrame.fromEulerAnglesYXZ(0, Shared.State.carFlyYaw, 0)
		p32.torque.Torque = Vector3.zero
	end
end

Shared.track(Shared.RunService.Heartbeat:Connect(function(dt)
	if not Shared.Settings.CarModifier then
		return
	end

	local Character = Shared.LocalPlayer.Character

	if Character then
		Character = Shared.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
	end

	if not (Character and Character.SeatPart) then
		return
	end

	local SeatPart = Character.SeatPart
	local Parent = SeatPart.Parent

	if Parent then
		Parent = Parent:FindFirstChild("Chassis")
	end

	if not Parent then
		return
	end

	local ThrottleFloat = SeatPart.ThrottleFloat
	local LookVector = Parent.CFrame.LookVector
	local AssemblyLinearVelocity = Parent.AssemblyLinearVelocity

	if ThrottleFloat < -0.05 then
		if -AssemblyLinearVelocity:Dot(LookVector) < 20 then
			Parent.AssemblyLinearVelocity = AssemblyLinearVelocity - LookVector * 40 * dt

			return
		else
			return
		end
	end

	if not (math.abs(ThrottleFloat) <= 0.05 and AssemblyLinearVelocity.Magnitude > 0.5) then
		return
	end

	local v242 = dt * 60
	local v243 = math.pow(0.95, v242)

	Parent.AssemblyLinearVelocity = Vector3.new(AssemblyLinearVelocity.X * v243, AssemblyLinearVelocity.Y, AssemblyLinearVelocity.Z * v243)
end))
Shared.value31 = CFrame.new()
Shared.value32 = CFrame.new()
Shared.State.antiFlipAcc = 0
Shared.track(Shared.RunService.Heartbeat:Connect(function(dt)
	Shared.State.antiFlipAcc = Shared.State.antiFlipAcc + dt

	if not (Shared.State.antiFlipAcc < 0.25) then
		Shared.State.antiFlipAcc = 0

		for _, cachedPlayer in ipairs(Shared.State.cachedPlayers) do
			if cachedPlayer ~= Shared.LocalPlayer then
				local Character = cachedPlayer.Character

				if Character then
					local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

					if HumanoidRootPart then
						local RootJoint = HumanoidRootPart:FindFirstChild("RootJoint")

						if RootJoint then
							if RootJoint.C0:VectorToWorldSpace(Vector3.new(0, 1, 0)).Y < 0 then
								local Y = RootJoint.C0.Position.Y

								RootJoint.C0 = CFrame.new(0, Y, 0)
							end

							if RootJoint.C1:VectorToWorldSpace(Vector3.new(0, 1, 0)).Y < 0 then
								RootJoint.C1 = Shared.value31
							end

							if RootJoint.Transform ~= Shared.value32 and RootJoint.Transform:VectorToWorldSpace(unpack_({ Vector3.new(0, 1, 0) })).Y < 0 then
								RootJoint.Transform = Shared.value32
							end
						end

						local GetChildren = HumanoidRootPart.GetChildren
						local ipairs_ = ipairs

						for _, v in ipairs_(GetChildren(HumanoidRootPart)) do
							if (v:IsA("BodyGyro") or (v:IsA("AlignOrientation") or v:IsA("BodyAngularVelocity"))) and not v:GetAttribute("RR") then
								ipairs_ = v:Destroy()
							end
						end
					end

					local Humanoid = Character:FindFirstChildOfClass("Humanoid")
					local HumanoidDescription = Humanoid and Humanoid:FindFirstChildOfClass("HumanoidDescription")

					if HumanoidDescription then
						if HumanoidDescription.HeadScale < 0 then
							local HeadScale = HumanoidDescription.HeadScale

							HumanoidDescription.HeadScale = math.abs(HeadScale)
						end

						if HumanoidDescription.BodyTypeScale < 0 then
							local BodyTypeScale = HumanoidDescription.BodyTypeScale

							HumanoidDescription.BodyTypeScale = math.abs(BodyTypeScale)
						end

						if HumanoidDescription.HeightScale < 0 then
							local HeightScale = HumanoidDescription.HeightScale

							HumanoidDescription.HeightScale = math.abs(HeightScale)
						end

						if HumanoidDescription.WidthScale < 0 then
							local WidthScale = HumanoidDescription.WidthScale

							HumanoidDescription.WidthScale = math.abs(WidthScale)
						end

						if HumanoidDescription.DepthScale < 0 then
							local DepthScale = HumanoidDescription.DepthScale

							HumanoidDescription.DepthScale = math.abs(DepthScale)
						end
					end

					local Head = Character:FindFirstChild("Head")

					if Head then
						local NeckBallSocket = Head:FindFirstChild("NeckBallSocket")
						local isBallSocketConstraint

						if NeckBallSocket then
							isBallSocketConstraint = NeckBallSocket:IsA("BallSocketConstraint")
						else
							isBallSocketConstraint = NeckBallSocket
						end

						if isBallSocketConstraint then
							local Attachment1 = NeckBallSocket.Attachment1

							if Attachment1 and Attachment1.CFrame:VectorToWorldSpace(Vector3.new(0, 1, 0)).Y < -0.5 then
								Attachment1.CFrame = CFrame.new(Attachment1.CFrame.Position)
							end
						end
					end

					local UpperTorso = Character:FindFirstChild("UpperTorso")

					if UpperTorso then
						local WaistBallSocket = UpperTorso:FindFirstChild("WaistBallSocket")
						local isBallSocketConstraint

						if WaistBallSocket then
							isBallSocketConstraint = WaistBallSocket:IsA("BallSocketConstraint")
						else
							isBallSocketConstraint = WaistBallSocket
						end

						if isBallSocketConstraint then
							local Attachment1 = WaistBallSocket.Attachment1

							if Attachment1 and Attachment1.CFrame:VectorToWorldSpace(Vector3.new(0, 1, 0)).Y < -0.5 then
								Attachment1.CFrame = CFrame.new(Attachment1.CFrame.Position)
							end
						end
					end
				end
			end
		end
	end
end))
Shared.State.SPOOF_NAME = "NEXBYTE"
Shared.State.spoofConn = nil
task.spawn(function()
	local PlayerGui = Shared.LocalPlayer:FindFirstChild("PlayerGui")

	if not PlayerGui then
		return
	end

	local Canvas = PlayerGui.WaitForChild(PlayerGui, "RRHud", 15)

	if Canvas then
		Canvas = Canvas:FindFirstChild("Canvas")
	end

	if Canvas then
		Canvas = Canvas:FindFirstChild("Health")
	end

	if Canvas then
		Canvas = Canvas:FindFirstChild("TextLabel")
	end

	if not Canvas then
		return
	end

	Canvas.Text = Shared.State.SPOOF_NAME

	if Shared.State.spoofConn then
		local function v271()
			Shared.State.spoofConn:Disconnect()
		end

		pcall(v271)
	end

	Shared.State.spoofConn = Canvas:GetPropertyChangedSignal("Text"):Connect(function()
		if Canvas.Text == Shared.State.SPOOF_NAME then
			return
		end

		Canvas.Text = Shared.State.SPOOF_NAME
	end)
	Shared.track(Shared.State.spoofConn)
end)

local value102 = Shared.track
local CharacterAdded = Shared.LocalPlayer.CharacterAdded

value102(unpack_({ CharacterAdded.Connect(CharacterAdded, function()
		task.spawn(function()
			local PlayerGui = Shared.LocalPlayer:FindFirstChild("PlayerGui")

			if not PlayerGui then
				return
			end

			local Canvas = PlayerGui.WaitForChild(PlayerGui, "RRHud", 15)

			if Canvas then
				Canvas = Canvas:FindFirstChild("Canvas")
			end

			if Canvas then
				Canvas = Canvas:FindFirstChild("Health")
			end

			if Canvas then
				Canvas = Canvas:FindFirstChild("TextLabel")
			end

			if not Canvas then
				return
			end

			Canvas.Text = Shared.State.SPOOF_NAME

			if Shared.State.spoofConn then
				local function v276()
					Shared.State.spoofConn:Disconnect()
				end

				pcall(v276)
			end

			Shared.State.spoofConn = Canvas:GetPropertyChangedSignal("Text"):Connect(function()
				if Canvas.Text == Shared.State.SPOOF_NAME then
					return
				end

				Canvas.Text = Shared.State.SPOOF_NAME
			end)
			Shared.track(Shared.State.spoofConn)
		end)
	end) }))
Shared.Core.GunFeel = Shared.Core.safeRequire("RobRushWeapons", "GunFeel")

local value1 = Shared.Core
local GunFeel = Shared.Core.GunFeel

if GunFeel then
	GunFeel = Shared.Core.GunFeel.SPREAD_EASE
end

value1.originalSpreadEase = GunFeel
Shared.State._noSpreadWas = false

function Shared.State.enableNoSpread()
	if not Shared.Core.GunFeel then
		return
	end

	if Shared.Core.originalSpreadEase then
		Shared.Core.GunFeel.SPREAD_EASE = 0

		return
	end

	Shared.Core.originalSpreadEase = Shared.Core.GunFeel.SPREAD_EASE
	Shared.Core.GunFeel.SPREAD_EASE = 0
end
function Shared.State.disableNoSpread()
	if Shared.Core.GunFeel and Shared.Core.originalSpreadEase then
		Shared.Core.GunFeel.SPREAD_EASE = Shared.Core.originalSpreadEase
	end
end
function Shared.State.noSpreadSync()
	local NoSpread = Shared.Settings.NoSpread

	if NoSpread then
		NoSpread = not Shared.State._noSpreadWas
	end

	if NoSpread then
		Shared.State.enableNoSpread()
		Shared.State._noSpreadWas = true

		return
	end

	local v280 = not Shared.Settings.NoSpread

	if v280 then
		v280 = Shared.State._noSpreadWas
	end

	if not v280 then
		return
	end

	Shared.State.disableNoSpread()
	Shared.State._noSpreadWas = false
end

if Shared.Settings.NoSpread then
	Shared.State.enableNoSpread()
	Shared.State._noSpreadWas = true
end

Shared.State._rapidFireWas = false
Shared.State._rapidFireWeapon = nil
Shared.State._rapidFireOrigCd = nil
Shared.State._rapidFireOrigMode = nil

function Shared.State.applyRapidFire()
	local Character = Shared.LocalPlayer.Character

	if Character then
		Character = Character:GetAttribute("Weapon")
	end

	local WeaponConfig = Shared.Core.WeaponConfig

	if WeaponConfig then
		if Character then
			WeaponConfig = Shared.Core.WeaponConfig[Character]
		else
			WeaponConfig = Character
		end
	end

	local rr

	if WeaponConfig then
		if type(WeaponConfig) == "table" then
			rr = WeaponConfig.rr
		else
			rr = false
		end
	else
		rr = WeaponConfig
	end

	if not rr then
		return
	end

	local _rapidFireWeapon = Shared.State._rapidFireWeapon

	if _rapidFireWeapon then
		_rapidFireWeapon = Shared.State._rapidFireWeapon ~= Character
	end

	local cd, v286, FireRateBoost, v288

	if not _rapidFireWeapon then
		if Shared.State._rapidFireWeapon ~= Character then
			Shared.State._rapidFireWeapon = Character
			cd = WeaponConfig.rr.cd
			v286 = type(cd) ~= "number" or (cd ~= cd or cd <= 0)
			Shared.State._rapidFireOrigCd = v286 and 0.1 or cd
			Shared.State._rapidFireOrigMode = WeaponConfig.mode
			FireRateBoost = Shared.Settings.FireRateBoost or 2
			v288 = math.max(1, FireRateBoost)
			WeaponConfig.rr.cd = Shared.State._rapidFireOrigCd / v288
			WeaponConfig.mode = "auto"
		end

		return
	end

	Shared.State.restoreRapidFire()

	if Shared.State._rapidFireWeapon ~= Character then
		Shared.State._rapidFireWeapon = Character
		cd = WeaponConfig.rr.cd
		v286 = type(cd) ~= "number" or (cd ~= cd or cd <= 0)
		Shared.State._rapidFireOrigCd = v286 and 0.1 or cd
		Shared.State._rapidFireOrigMode = WeaponConfig.mode
		FireRateBoost = Shared.Settings.FireRateBoost or 2
		v288 = math.max(1, FireRateBoost)
		WeaponConfig.rr.cd = Shared.State._rapidFireOrigCd / v288
		WeaponConfig.mode = "auto"
	end
end
function Shared.State.restoreRapidFire()
	if not Shared.State._rapidFireWeapon then
		return
	end

	local WeaponConfig = Shared.Core.WeaponConfig

	if WeaponConfig then
		WeaponConfig = Shared.Core.WeaponConfig[Shared.State._rapidFireWeapon]
	end

	local v290

	if WeaponConfig then
		v290 = type(WeaponConfig) == "table"
	else
		v290 = WeaponConfig
	end

	if not v290 then
		Shared.State._rapidFireWeapon = nil
		Shared.State._rapidFireOrigCd = nil
		Shared.State._rapidFireOrigMode = nil

		return
	end

	local _rapidFireOrigCd = Shared.State._rapidFireOrigCd

	if _rapidFireOrigCd then
		_rapidFireOrigCd = WeaponConfig.rr
	end

	if _rapidFireOrigCd then
		WeaponConfig.rr.cd = Shared.State._rapidFireOrigCd
	end

	if not Shared.State._rapidFireOrigMode then
		Shared.State._rapidFireWeapon = nil
		Shared.State._rapidFireOrigCd = nil
		Shared.State._rapidFireOrigMode = nil

		return
	end

	WeaponConfig.mode = Shared.State._rapidFireOrigMode
	Shared.State._rapidFireWeapon = nil
	Shared.State._rapidFireOrigCd = nil
	Shared.State._rapidFireOrigMode = nil
end
function Shared.State.rapidFireSync()
	local function v292()
		local RapidFire = Shared.Settings.RapidFire

		if RapidFire then
			RapidFire = not Shared.State._rapidFireWas
		end

		if RapidFire then
			Shared.State.applyRapidFire()
			Shared.State._rapidFireWas = true

			return
		end

		local v294 = not Shared.Settings.RapidFire

		if v294 then
			v294 = Shared.State._rapidFireWas
		end

		if v294 then
			Shared.State.restoreRapidFire()
			Shared.State._rapidFireWas = false

			return
		end

		if not Shared.Settings.RapidFire then
			return
		end

		local Character = Shared.LocalPlayer.Character

		if Character then
			Character = Character:GetAttribute("Weapon")
		end

		if Character ~= Shared.State._rapidFireWeapon then
			Shared.State.applyRapidFire()

			return
		end

		local WeaponConfig = Shared.Core.WeaponConfig

		if WeaponConfig then
			if Character then
				Character = Shared.Core.WeaponConfig[Character]
			end
		else
			Character = WeaponConfig
		end

		local rr

		if Character then
			rr = Character.rr

			if rr then
				rr = Shared.State._rapidFireOrigCd
			end
		else
			rr = Character
		end

		if not rr then
			return
		end

		local FireRateBoost = Shared.Settings.FireRateBoost or 2
		local v299 = math.max(1, FireRateBoost)
		local cd = Shared.State._rapidFireOrigCd / v299

		if Character.rr.cd == cd then
			return
		end

		Character.rr.cd = cd
	end

	pcall(v292)
end

Shared.State.recoilBackup = nil

function Shared.State.enableNoRecoil()
	if Shared.Core.GunFeel and Shared.Core.GunFeel.RR then
		if Shared.State.recoilBackup then
			return
		else
			Shared.State.recoilBackup = {}

			for k, v in pairs(Shared.Core.GunFeel.RR) do
				local recoil

				if typeof(v) == "table" then
					recoil = v.recoil
				else
					recoil = false
				end

				if recoil then
					local v304, v305, v306 = pairs(v.recoil)
					local t3 = {
						recoil = {},
						cam = nil
					}

					while true do
						local v308, v309 = v304(v305, v306)

						if not v308 then
							break
						end

						if typeof(v309) == "number" then
							t3.recoil[v308] = v309
							v306 = v308
						elseif typeof(v309) == "table" then
							v306 = v308

							local t4 = {}

							for k2, v2 in pairs(v309) do
								t4[k2] = v2
							end

							t3.recoil[v308] = t4
						else
							v306 = v308
						end
					end

					if v.cam then
						t3.cam = {}

						for k2, v2 in pairs(v.cam) do
							t3.cam[k2] = v2
						end
					end

					Shared.State.recoilBackup[k] = t3

					if v.recoil.off then
						for k2 in pairs(v.recoil.off) do
							v.recoil.off[k2] = 0
						end
					end

					if v.recoil.bullet then
						v.recoil.bullet = 0
					end

					if v.recoil.cum then
						v.recoil.cum = 0
					end

					if v.recoil.boundY then
						v.recoil.boundY = 0
					end

					if v.recoil.thrY then
						v.recoil.thrY = 0
					end

					if v.recoil.attack then
						v.recoil.attack = 0
					end

					if v.cam then
						if v.cam.roll then
							v.cam.roll = 0
						end

						if v.cam.fov then
							v.cam.fov = 0
						end

						if v.cam.disp then
							v.cam.disp = 0
						end
					end
				end
			end

			return
		end
	end
end
function Shared.State.disableNoRecoil()
	if Shared.Core.GunFeel and (Shared.Core.GunFeel.RR and Shared.State.recoilBackup) then
		for k, v in pairs(Shared.State.recoilBackup) do
			local v318 = Shared.Core.GunFeel.RR[k]

			if v318 then
				local recoil = v318.recoil

				if recoil then
					recoil = v.recoil
				end

				if recoil then
					for k2, v2 in pairs(v.recoil) do
						if typeof(v2) == "table" then
							local v322 = v318.recoil[k2]

							if v322 then
								local v323 = v318.recoil[k2]

								v322 = typeof(v323) == "table"
							end

							if v322 then
								for k3, v3 in pairs(v2) do
									v318.recoil[k2][k3] = v3
								end
							end
						else
							v318.recoil[k2] = v2
						end
					end
				end

				local cam = v318.cam

				if cam then
					cam = v.cam
				end

				if cam then
					for k2, v2 in pairs(v.cam) do
						v318.cam[k2] = v2
					end
				end
			end
		end

		Shared.State.recoilBackup = nil
	end
end

Shared.State._noRecoilWas = false

function Shared.State.noRecoilSync()
	local NoRecoil = Shared.Settings.NoRecoil

	if NoRecoil then
		NoRecoil = not Shared.State._noRecoilWas
	end

	if NoRecoil then
		Shared.State.enableNoRecoil()
		Shared.State._noRecoilWas = true

		return
	end

	local v330 = not Shared.Settings.NoRecoil

	if v330 then
		v330 = Shared.State._noRecoilWas
	end

	if not v330 then
		return
	end

	Shared.State.disableNoRecoil()
	Shared.State._noRecoilWas = false
end

if Shared.Settings.NoRecoil then
	Shared.State.enableNoRecoil()
	Shared.State._noRecoilWas = true
end

Shared.State.SA_RAYCAST_HOOKED = false
Shared.value33 = false

local hookmetamethod_ = hookmetamethod
local v332 = type(hookmetamethod_) == "function"

if v332 then
	local getnamecallmethod_ = getnamecallmethod

	v332 = type(getnamecallmethod_) == "function"
end

if v332 then
	local value12 = Temp.value1
	local value13 = Temp.value1
	local newcclosure_ = newcclosure
	local newcclosure_2

	if type(newcclosure_) == "function" then
		newcclosure_2 = newcclosure
	else
		newcclosure_2 = false
	end

	Temp.value1 = value13

	local v338 = newcclosure_2 or function(p35)
		return p35
	end

	Temp.value1 = value12

	local v339 = nil

	local function v340()
		local v341 = nil

		v341 = hookmetamethod(game, "__namecall", v339(function(p36, ...)
			local t5 = { ... }
			local v343 = t5[2]
			local v344 = t5[3]
			local v345 = t5[1]
			local v346 = getnamecallmethod()
			local v347 = v346 == "GetAttribute"

			if v347 then
				v347 = v345 == "RRSprint"

				if v347 then
					v347 = p36 == Shared.LocalPlayer.Character
				end
			end

			if v347 then
				return nil
			end

			if v346 ~= "FireServer" then
				return v341(p36, unpack_(t5))
			end

			if p36 == Shared.State.carActionRemote then
				local v348

				if v345 == "exit" then
					v348 = v344 == true
				else
					v348 = false
				end

				if v348 then
					return v341(p36, "exit", v343, false)
				end
			end

			if Shared.hasTouch then
				return v341(p36, unpack_(t5))
			end

			local SA = Shared.State.SA

			if SA then
				SA = Shared.State.SA.getCombat

				if SA then
					SA = Shared.State.SA.getCombat()
				end
			end

			if SA then
				SA = p36 == SA

				if SA then
					SA = Shared.Settings.SilentAim

					if SA then
						SA = Shared.lockedTarget
					end
				end
			end

			if not (SA and v345 == "aim") then
				return v341(p36, unpack_(t5))
			end

			local Character = Shared.lockedTarget.Character
			local SA_LAST_AIM_POS = Shared.State.SA_LAST_AIM_POS
			local ViewportSize, Origin, v354

			if SA_LAST_AIM_POS then
				v382 = Character and SA_LAST_AIM_POS and workspace.CurrentCamera

				if v382 then
					ViewportSize = v382.ViewportSize
					Origin = v382:ViewportPointToRay(ViewportSize.X / 2, ViewportSize.Y / 2).Origin
					v354 = SA_LAST_AIM_POS - Origin

					if v354.Magnitude > 0.05 then
						return v341(p36, "aim", Character, v354.Unit, Origin)
					else
						return v341(p36, unpack_(t5))
					end
				else
					return v341(p36, unpack_(t5))
				end
			end

			if Character then
				SA_LAST_AIM_POS = Character:FindFirstChild("RRHitHead") or Character:FindFirstChild("Head")
			else
				SA_LAST_AIM_POS = Character
			end

			if not SA_LAST_AIM_POS then
				v382 = Character and SA_LAST_AIM_POS and workspace.CurrentCamera

				if v382 then
					ViewportSize = v382.ViewportSize
					Origin = v382:ViewportPointToRay(ViewportSize.X / 2, ViewportSize.Y / 2).Origin
					v354 = SA_LAST_AIM_POS - Origin

					if v354.Magnitude > 0.05 then
						return v341(p36, "aim", Character, v354.Unit, Origin)
					else
						return v341(p36, unpack_(t5))
					end
				else
					return v341(p36, unpack_(t5))
				end
			end

			SA_LAST_AIM_POS = SA_LAST_AIM_POS.Position

			local CurrentCamera = Character and SA_LAST_AIM_POS and workspace.CurrentCamera

			if CurrentCamera then
				ViewportSize = CurrentCamera.ViewportSize
				Origin = CurrentCamera:ViewportPointToRay(ViewportSize.X / 2, ViewportSize.Y / 2).Origin
				v354 = SA_LAST_AIM_POS - Origin

				if v354.Magnitude > 0.05 then
					return v341(p36, "aim", Character, v354.Unit, Origin)
				else
					return v341(p36, unpack_(t5))
				end
			else
				return v341(p36, unpack_(t5))
			end
		end))
		Shared.Core.oldNamecall = v341
		Shared.value33 = true
		Shared.State.SA_RAYCAST_HOOKED = true
	end

	v339 = v338
	pcall(v340)
end

Shared.State.SA_NAMECALL_HOOKED = Shared.value33
getgenv()._NEXBYTE_STATE = {
	Settings = Shared.Settings,
	AIM = {
		lockedTarget = nil
	},
	getAlive = v38,
	aimPart = v71,
	getVehicle = Shared.value19,
	findTarget = v83,
	VEL = Shared.State.VEL,
	LEAD_TIME = 0.17,
	CAR_AIM_UP = Shared.State.CAR_AIM_UP,
	LEAD_BASE = Shared.State.LEAD_BASE,
	LEAD_REF_DIST = Shared.State.LEAD_REF_DIST,
	LEAD_MIN = Shared.State.LEAD_MIN,
	LEAD_MAX = Shared.State.LEAD_MAX,
	LocalPlayer = Shared.LocalPlayer,
	K = Shared.State
}

function Shared.State.syncState()
	local _NEXBYTE_STATE = getgenv()._NEXBYTE_STATE

	if not _NEXBYTE_STATE then
		return
	end

	_NEXBYTE_STATE.AIM.lockedTarget = Shared.lockedTarget
end

Shared.Core.originalComputeShot = nil

local GunFeel2 = Shared.Core.GunFeel

if GunFeel2 then
	local value12 = Temp.value1
	local hookfunction_ = hookfunction

	GunFeel2 = type(hookfunction_) == "function"

	if GunFeel2 then
		local computeShot = Shared.Core.GunFeel.computeShot

		GunFeel2 = type(computeShot) == "function"
	end

	Temp.value1 = value12
end

if GunFeel2 then
	getgenv()._NEXBYTE_ORIG_CS = hookfunction(Shared.Core.GunFeel.computeShot, function(p37, p38, p39, p40, p41, p42)
		local _NEXBYTE_STATE = getgenv()._NEXBYTE_STATE
		local _NEXBYTE_ORIG_CS = getgenv()._NEXBYTE_ORIG_CS

		if not (_NEXBYTE_STATE and _NEXBYTE_ORIG_CS) then
			if not _NEXBYTE_ORIG_CS then
				return _NEXBYTE_ORIG_CS
			end

			_NEXBYTE_ORIG_CS = _NEXBYTE_ORIG_CS(p37, p38, p39, p40, p41, p42)

			return _NEXBYTE_ORIG_CS
		end

		if not _NEXBYTE_STATE.Settings.SilentAim then
			return _NEXBYTE_ORIG_CS(p37, p38, p39, p40, p41, p42)
		end

		local lockedTarget = _NEXBYTE_STATE.AIM.lockedTarget
		local v364

		if lockedTarget then
			v364 = lockedTarget
		else
			local v365

			lockedTarget, v365 = _NEXBYTE_STATE.findTarget()
			v364 = lockedTarget
		end

		if not v364 then
			return _NEXBYTE_ORIG_CS(p37, p38, p39, p40, p41, p42)
		end

		local v366, v367 = _NEXBYTE_STATE.getAlive(v364)

		if not v366 then
			return _NEXBYTE_ORIG_CS(p37, p38, p39, p40, p41, p42)
		end

		local v368

		if v367 then
			v368 = v367.SeatPart ~= nil
		else
			v368 = v367
		end

		if v368 then
			if v367 then
				v367 = type(p42) == "table"
			end

			local Cars = v367 and workspace:FindFirstChild("Cars")

			if Cars then
				table.insert(p42, Cars)
			end

			local v370 = _NEXBYTE_STATE.aimPart(v366)

			if not v370 then
				return _NEXBYTE_ORIG_CS(p37, p38, p39, p40, p41, p42)
			end

			local Position = v370.Position

			if _NEXBYTE_STATE.CAR_AIM_UP ~= 0 then
				Position = Position + Vector3.new(0, _NEXBYTE_STATE.CAR_AIM_UP, 0)
			end

			local v372 = _NEXBYTE_STATE.VEL[v364]
			local vel

			if v372 then
				vel = v372.vel

				if vel then
					vel = v372.vel.Magnitude > 1
				end
			else
				vel = v372
			end

			if not vel then
				_NEXBYTE_STATE.K.SA_LAST_AIM_POS = Position

				return _NEXBYTE_ORIG_CS(p37, p38, p39, CFrame.lookAt(p40.Position, Position), p41, p42)
			end

			Position = Position + v372.vel * _NEXBYTE_STATE.LEAD_TIME
			_NEXBYTE_STATE.K.SA_LAST_AIM_POS = Position

			return _NEXBYTE_ORIG_CS(p37, p38, p39, CFrame.lookAt(p40.Position, Position), p41, p42)
		else
			if v367 then
				v367 = type(p42) == "table"
			end

			local Cars = v367 and workspace:FindFirstChild("Cars")

			if Cars then
				table.insert(p42, Cars)
			end

			local v375 = _NEXBYTE_STATE.aimPart(v366)

			if not v375 then
				return _NEXBYTE_ORIG_CS(p37, p38, p39, p40, p41, p42)
			end

			local Position = v375.Position
			local v377 = _NEXBYTE_STATE.VEL[v364]
			local vel

			if v377 then
				vel = v377.vel

				if vel then
					vel = v377.vel.Magnitude
				end
			else
				vel = v377
			end

			if not ((vel or 0) > 1) then
				_NEXBYTE_STATE.K.SA_LAST_AIM_POS = Position

				return _NEXBYTE_ORIG_CS(p37, p38, p39, CFrame.lookAt(p40.Position, Position), p41, p42)
			end

			local Character = _NEXBYTE_STATE.LocalPlayer.Character

			if Character then
				Character = Character:FindFirstChild("Head")
			end

			if Character then
				Character = (Position - Character.Position).Magnitude
			end

			local v380 = _NEXBYTE_STATE.LEAD_BASE * ((Character or 100) / _NEXBYTE_STATE.LEAD_REF_DIST)
			local LEAD_MIN = _NEXBYTE_STATE.LEAD_MIN
			local LEAD_MAX = _NEXBYTE_STATE.LEAD_MAX
			local v383 = math.clamp(v380, LEAD_MIN, LEAD_MAX)

			Position = Position + v377.vel * v383
			_NEXBYTE_STATE.K.SA_LAST_AIM_POS = Position

			return _NEXBYTE_ORIG_CS(p37, p38, p39, CFrame.lookAt(p40.Position, Position), p41, p42)
		end
	end)
	Shared.Core.originalComputeShot = getgenv()._NEXBYTE_ORIG_CS
end

Shared.track(Shared.UserInputService.InputBegan:Connect(function(input, gameProcessed)
	local v384 = Shared.Core.aimKeyMatches(input)

	if v384 then
		v384 = not gameProcessed or input.UserInputType == Enum.UserInputType.MouseButton2
	end

	if not v384 then
		return
	end

	Shared.setAiming(true)
end))
Shared.track(Shared.UserInputService.InputEnded:Connect(function(input)
	if not Shared.Core.aimKeyMatches(input) then
		return
	end

	Shared.setAiming(false)
end))
Shared.track(Shared.UserInputService.WindowFocusReleased:Connect(function()
	Shared.setAiming(false)
end))
Shared.Core.LootData = Shared.Core.safeRequire("RobRushCharacter", "Loot")

local value12 = Temp.value1
local value13 = Shared.Core
local value14 = Temp.value1
local value15 = Temp.value1
local LootData = Shared.Core.LootData
local lootItems = type(LootData) == "table"

if lootItems then
	local ITEMS = Shared.Core.LootData.ITEMS

	lootItems = type(ITEMS) == "table"
end

Temp.value1 = value12

if lootItems then
	lootItems = Shared.Core.LootData.ITEMS
end

Temp.value1 = value14
Temp.value1 = value15
value13.LootItems = lootItems or {}

function Shared.Core.fmtMoney(p43)
	local v392 = math.floor((p43 or 0) + 0.5)
	local v393 = math.abs(v392)
	local v394 = tostring(v393):reverse():gsub("(%d%d%d)", "%1,"):reverse()

	if v394:sub(1, 1) ~= "," then
		return (v392 < 0 and "-$" or false or "$") .. v394
	end

	v394 = v394:sub(2)

	return (v392 < 0 and "-$" or false or "$") .. v394
end
function Shared.Core.shortMoney(p44)
	if p44 >= 1000000 then
		return string.format("$%.1fM", p44 / 1000000)
	elseif p44 >= 10000 then
		return string.format("$%.0fk", p44 / 1000)
	elseif p44 >= 1000 then
		return string.format("$%.1fk", p44 / 1000)
	else
		return "$" .. math.floor(p44)
	end
end
function Shared.Core.rarityColor(p45)
	local v395 = type(Shared.Core.LootData) == "table"
	local v396

	if v395 then
	elseif typeof(v395) == "Color3" then
		return v395
	else
		if type(v395) == "table" then
			v396 = v395[1]
		else
			v396 = false
		end

		if v396 then
			return Color3.new(v395[1], v395[2], v395[3])
		else
			return Color3.fromRGB(160, 160, 160)
		end
	end

	local RARITY_COLORS = Shared.Core.LootData.RARITY_COLORS

	v395 = type(RARITY_COLORS) == "table"

	if v395 then
	elseif typeof(v395) == "Color3" then
		return v395
	else
		if type(v395) == "table" then
			v396 = v395[1]
		else
			v396 = false
		end

		if v396 then
			return Color3.new(v395[1], v395[2], v395[3])
		else
			return Color3.fromRGB(160, 160, 160)
		end
	end

	v395 = Shared.Core.LootData.RARITY_COLORS[p45]

	if typeof(v395) == "Color3" then
		return v395
	else
		if type(v395) == "table" then
			v396 = v395[1]
		else
			v396 = false
		end

		if v396 then
			return Color3.new(v395[1], v395[2], v395[3])
		else
			return Color3.fromRGB(160, 160, 160)
		end
	end
end
function Shared.Core.lootEntry(p46, p47)
	local v398 = Shared.Core.LootItems[p46]

	if type(v398) ~= "table" then
		v398 = false
	end

	local v399 = v398 or nil
	local v400 = nil
	local LootData2 = Shared.Core.LootData
	local v402 = type(LootData2) == "table"

	if v402 then
		local worth = Shared.Core.LootData.worth

		v402 = type(worth) == "function"
	end

	if v402 then
		local ok

		ok, v451 = pcall(Shared.Core.LootData.worth, p46, p47)

		if ok then
			ok = type(v451) == "number"
		end

		if not ok then
			v451 = v400
		end
	else
		v451 = v400
	end

	local stack

	if v399 then
		stack = v399.stack or v399.group == "cash"
	else
		stack = v399
	end

	local name

	if v451 then
		if v399 then
			name = v399.name
		else
			name = v399
		end

		return {
			id = p46,
			name = name or p46,
			count = stack and p47 and p47 or 1,
			value = v451,
			info = v399
		}
	end

	local v407

	if v399 then
		local value = v399.value

		v407 = tonumber(value)
	else
		v407 = v399
	end

	local v409 = (v407 or 0) * (stack and p47 and p47 or 1)

	if v399 then
		name = v399.name
	else
		name = v399
	end

	return {
		id = p46,
		name = name or p46,
		count = stack and p47 and p47 or 1,
		value = v409,
		info = v399
	}
end
function Shared.Core.parseInv(p48, p49)
	if not (type(p48) ~= "string" and true or p48 == "") then
		for match in string.gmatch(p48, "[^,]+") do
			local v411, v412 = string.match(match, "^%s*([^%*%s]+)%*?(%d*)%s*$")

			if v411 then
				local lootEntry = Shared.Core.lootEntry
				local v414 = tonumber(v412) or 1

				table.insert(p49, lootEntry(v411, v414))
			end
		end
	end
end
function Shared.Core.sumValue(p50)
	local n2 = 0

	for _, v in ipairs(p50) do
		n2 = n2 + v.value
	end

	return n2
end

Shared.State.BAG_ATTRS = { "RRInv", "RRPockets" }
Shared.State.GEAR_ATTRS = {
	"RREq_weapon_0",
	"RREq_weapon_1",
	"RREq_vest",
	"RREq_belt",
	"RREq_backpack"
}
Shared.State.STASH_ATTRS = {
	"RRStore",
	"LSStore",
	"LSStore2",
	"LSStore3",
	"LSStore4",
	"LSStore5",
	"LSStore6",
	"LSStore7"
}
Shared.State.TRUNK_ATTRS = { "RRTrunk" }
Shared.Core.CargoKinds = Shared.Core.safeRequire("RobRushCargo", "Kinds")

function Shared.Core.prettyId(p51)
	local v418 = tostring(p51):gsub("_", " ")

	return v418.gsub(v418, "(%a)(%w*)", function(p52, p53)
		return p52:upper() .. p53
	end)
end
function Shared.Core.cargoInfo(p54)
	local CargoKinds = Shared.Core.CargoKinds
	local v420 = type(CargoKinds) == "table"

	if v420 then
		v420 = type(Shared.Core.CargoKinds.LIST) == "table"

		if v420 then
			v420 = Shared.Core.CargoKinds.LIST
		end
	end

	local name, exchange

	if v420 then
	elseif type(v420) == "table" then
		name = v420.name or Shared.Core.prettyId(p54)
		exchange = v420.exchange

		return name, tonumber(exchange), v420.rarity
	else
		return Shared.Core.prettyId(p54), nil, nil
	end

	v420 = v420[p54]

	if type(v420) == "table" then
		name = v420.name or Shared.Core.prettyId(p54)
		exchange = v420.exchange

		return name, tonumber(exchange), v420.rarity
	else
		return Shared.Core.prettyId(p54), nil, nil
	end
end

Shared.State.ListCache = setmetatable({}, {
	__mode = "k"
})

function Shared.State.playerList(p55, p56)
	local v423 = p56 == "Trunk"
	local v424, v425, v426

	if not v423 then
		v479 = v423 or Shared.State.STASH_ATTRS
		v480 = {}

		for _, v in ipairs(v479) do
			v480[#v480 + 1] = tostring(p55:GetAttribute(v) or "")
		end

		v483 = p56 == "Trunk"

		if v483 then
			v483 = p55:GetAttribute("RRTrunkCargo")
		end

		v484 = v483 or nil
		v485 = p56 == "Stash"

		if v485 then
			v485 = tonumber(p55:GetAttribute("LSStash"))
		end

		v486 = v485 or 0
		v487 = table.concat(v480, "|") .. "|" .. tostring(v484) .. "|" .. v486
		v488 = Shared.State.ListCache[p55]

		if not v488 then
			v488 = {}
			Shared.State.ListCache[p55] = v488
		end

		v489 = v488[p56]

		if v489 then
			v424 = v489.raw == v487
		else
			v424 = v489
		end

		if v424 then
			return v489
		end

		v490, v491, v492 = ipairs(v479)
		v493 = {}

		while true do
			v492, v425 = v490(v491, v492)

			if not v492 then
				break
			end

			Shared.Core.parseInv(p55:GetAttribute(v425), v493)
		end

		if type(v484) == "string" then
			v426 = v484 ~= ""
		else
			v426 = false
		end

		if not v426 then
			v497 = v493[#v493]
			v498 = v497 and (v497.cargo and v497.value) or 0
			v499 = {
				raw = v487,
				items = v493,
				value = Shared.Core.sumValue(v493),
				cash = v486,
				cargo = v484,
				itemsValue = Shared.Core.sumValue(v493) - v498
			}
			v488[p56] = v499

			return v499
		end

		v494, v495, v496 = Shared.Core.cargoInfo(v484)
		table.insert(v493, {
			id = v484,
			name = "Cargo: " .. v494,
			count = 1,
			value = v495 or 0,
			info = {
				rarity = v496
			},
			cargo = v494,
			cargoValue = v495
		})
		v497 = v493[#v493]
		v498 = v497 and (v497.cargo and v497.value) or 0
		v499 = {
			raw = v487,
			items = v493,
			value = Shared.Core.sumValue(v493),
			cash = v486,
			cargo = v484,
			itemsValue = Shared.Core.sumValue(v493) - v498
		}
		v488[p56] = v499

		return v499
	end

	v423 = Shared.State.TRUNK_ATTRS

	local STASH_ATTRS = v423 or Shared.State.STASH_ATTRS
	local t6 = {}

	for _, v in ipairs(STASH_ATTRS) do
		t6[#t6 + 1] = tostring(p55:GetAttribute(v) or "")
	end

	local v433 = p56 == "Trunk"

	if v433 then
		v433 = p55:GetAttribute("RRTrunkCargo")
	end

	local v434 = v433 or nil
	local v435 = p56 == "Stash"

	if v435 then
		v435 = tonumber(p55:GetAttribute("LSStash"))
	end

	local v436 = v435 or 0
	local v437 = table.concat(t6, "|") .. "|" .. tostring(v434) .. "|" .. v436
	local v438 = Shared.State.ListCache[p55]

	if not v438 then
		v438 = {}
		Shared.State.ListCache[p55] = v438
	end

	local v439 = v438[p56]

	if v439 then
		v424 = v439.raw == v437
	else
		v424 = v439
	end

	if v424 then
		return v439
	end

	local v440, v441, v442 = ipairs(STASH_ATTRS)
	local t7 = {}

	while true do
		v442, v425 = v440(v441, v442)

		if not v442 then
			break
		end

		Shared.Core.parseInv(p55:GetAttribute(v425), t7)
	end

	if type(v434) == "string" then
		v426 = v434 ~= ""
	else
		v426 = false
	end

	if not v426 then
		v497 = t7[#t7]
		v498 = v497 and (v497.cargo and v497.value) or 0
		v499 = {
			raw = v437,
			items = t7,
			value = Shared.Core.sumValue(t7),
			cash = v436,
			cargo = v434,
			itemsValue = Shared.Core.sumValue(t7) - v498
		}
		v438[p56] = v499

		return v499
	end

	local cargo, v445, v446 = Shared.Core.cargoInfo(v434)

	table.insert(t7, {
		id = v434,
		name = "Cargo: " .. cargo,
		count = 1,
		value = v445 or 0,
		info = {
			rarity = v446
		},
		cargo = cargo,
		cargoValue = v445
	})

	local v447 = t7[#t7]
	local v448 = v447 and (v447.cargo and v447.value) or 0
	local t8 = {
		raw = v437,
		items = t7,
		value = Shared.Core.sumValue(t7),
		cash = v436,
		cargo = v434,
		itemsValue = Shared.Core.sumValue(t7) - v448
	}

	v438[p56] = t8

	return t8
end

Shared.Core.LootState = {}

function Shared.Core.pollInventories()
	local now = os.clock()

	for _, cachedPlayer in ipairs(Shared.State.cachedPlayers) do
		local v453 = Shared.Core.LootState[cachedPlayer]
		local v454

		if v453 then
			v454 = v453
		else
			v453 = {
				recent = {}
			}
			Shared.Core.LootState[cachedPlayer] = v453
			v454 = v453
		end

		local Character = cachedPlayer.Character

		if Character then
			Character = cachedPlayer.Character:FindFirstChild("HumanoidRootPart")
		end

		if Character then
			v453.pos = Character.Position
		end

		local t9 = {}

		for _, bagAttr in ipairs(Shared.State.BAG_ATTRS) do
			local insert = table.insert
			local GetAttribute = cachedPlayer.GetAttribute

			insert(t9, tostring(GetAttribute(cachedPlayer, bagAttr) or ""))
		end

		local v461, v462, v463 = ipairs(Shared.State.GEAR_ATTRS)

		while true do
			local v464

			v463, v464 = v461(v462, v463)

			if not v463 then
				break
			end

			table.insert(t9, tostring(cachedPlayer:GetAttribute(v464) or ""))
		end

		local raw = table.concat(t9, "|")

		if raw ~= v453.raw then
			v453.raw = raw

			local v466, v467, v468 = ipairs(Shared.State.BAG_ATTRS)
			local t10 = {}
			local items = {}

			while true do
				local v471

				v468, v471 = v466(v467, v468)

				if not v468 then
					break
				end

				Shared.Core.parseInv(cachedPlayer:GetAttribute(v471), t10)
			end

			for _, v in ipairs(t10) do
				table.insert(items, v)
			end

			local v474, v475, v476 = ipairs(Shared.State.GEAR_ATTRS)

			while true do
				local v477

				v476, v477 = v474(v475, v476)

				if not v476 then
					break
				end

				Shared.Core.parseInv(cachedPlayer:GetAttribute(v477), items)
			end

			v453.bagValue = Shared.Core.sumValue(t10)

			if #items > 0 then
				v453.items = items
				table.insert(v453.recent, {
					items = items,
					total = Shared.Core.sumValue(items),
					at = now
				})

				if #v453.recent > 4 then
					table.remove(v453.recent, 1)
				end
			else
				local items2 = v453.items

				if items2 then
					items2 = #v453.items > 0
				end

				if items2 then
					local v481, v482, v500 = ipairs(v453.recent)
					local v501 = nil

					while true do
						local v502

						v500, v502 = v481(v482, v500)

						if not v500 then
							break
						end

						local v503 = now - v502.at < 3

						if v503 then
							v503 = not v501 or #v502.items > #v501.items
						end

						if not v503 then
							v502 = v501
						end

						v501 = v502
					end

					local v504 = v501 or {
						items = v453.items,
						total = Shared.Core.sumValue(v453.items)
					}

					v453.pending = {
						items = v504.items,
						total = v504.total,
						pos = v453.pos,
						at = now,
						name = cachedPlayer.DisplayName
					}
					v453.items = {}
					v453.recent = {}
				end
			end
		end
	end
end

Shared.track(Shared.Players.PlayerRemoving:Connect(function(player)
	local v505 = Shared.Core.LootState[player]
	local delay = task.delay

	if v505 then
		v505 = v505.pending and 10
	end

	delay(v505 or 0, function()
		Shared.Core.LootState[player] = nil
	end)
end))
Shared.Core.BagInfo = setmetatable({}, {
	__mode = "k"
})

function Shared.Core.claimBag(p57)
	local Position = p57.Position
	local v506, v507, v508 = pairs(Shared.Core.LootState)
	local v509 = nil
	local v510 = nil
	local v511 = nil

	while true do
		local v512

		v508, v512 = v506(v507, v508)

		if not v508 then
			break
		end

		local pending = v512.pending
		local pos

		if pending then
			pos = pending.pos

			if pos then
				pos = os.clock() - pending.at < 8
			end
		else
			pos = pending
		end

		local Magnitude

		if pos then
			Magnitude = (pending.pos - Position).Magnitude

			local v513 = Magnitude < 30

			if v513 then
				v513 = not v509 or Magnitude < v509
			end

			if not v513 then
				v512 = v511
				pending = v510
				Magnitude = v509
			end
		else
			v512 = v511
			pending = v510
			Magnitude = v509
		end

		v511 = v512
		v510 = pending
		v509 = Magnitude
	end

	if v510 then
		v511.pending = nil
		Shared.Core.BagInfo[p57] = {
			owner = v510.name,
			items = v510.items,
			total = v510.total
		}

		return true
	else
		return false
	end
end

Shared.Core.drawingAvailable = pcall(function()
	Drawing.new("Line"):Remove()
end)

local value7 = Shared.Settings
local value16 = Temp.value1
local value17 = Temp.value1
local value122 = Shared.hasTouch or not Shared.Core.drawingAvailable

Temp.value1 = value17
value7.ESPRenderer = value122 and "GUI" or value122 or "Drawing"
Shared.Core.HttpService = game:GetService("HttpService")
Shared.State.SAVE_FILE = "NexbyteRobRush_settings.json"

local value18 = Shared.Core
local writefile_ = writefile
local canSave = type(writefile_) == "function"

if canSave then
	local readfile_ = readfile

	canSave = type(readfile_) == "function"
end

value18.canSave = canSave
Shared.State.KEY_TAKEN = {
	W = "flies the camera",
	A = "flies the camera",
	S = "flies the camera",
	D = "flies the camera",
	E = "flies the camera",
	Q = "flies the camera",
	LeftShift = "flies faster",
	Up = "flies the camera",
	Down = "flies the camera",
	Left = "flies the camera",
	Right = "flies the camera",
	RightShift = "opens the menu",
	Escape = "cancels",
	Unknown = "is not a key",
	Space = "is a game key",
	LeftControl = "is a game key",
	C = "is a game key",
	F = "is a game key",
	G = "is a game key",
	V = "is a game key",
	X = "is a game key"
}

function Shared.State.keyProblem(p58)
	if type(p58) ~= "string" then
		return "is not a key"
	end

	local ok, result = pcall(function()
		return Enum.KeyCode[p58]
	end)

	return not (ok and result) and "is not a key" or Shared.State.KEY_TAKEN[p58]
end

Shared.Core.SavedPositions = {}
(function()
	local function v514()
		local isfile_ = isfile
		local v515 = type(isfile_) == "function"
		local HttpService, t11

		if v515 then
		elseif v515 then
			return nil
		else
			HttpService = Shared.Core.HttpService
			t11 = { readfile(Shared.State.SAVE_FILE) }

			return HttpService.JSONDecode(HttpService, unpack_(t11))
		end

		v515 = not isfile(Shared.State.SAVE_FILE)

		if v515 then
			return nil
		else
			HttpService = Shared.Core.HttpService
			t11 = { readfile(Shared.State.SAVE_FILE) }

			return HttpService.JSONDecode(HttpService, unpack_(t11))
		end
	end

	local ok, result = pcall(v514)
	local t12 = {
		AimKey = {
			"Right Mouse",
			"Left Mouse",
			"E",
			"Q",
			"Left Alt"
		},
		MobileAimMode = { "Toggle", "Hold", "Fire Button" },
		ESPRenderer = { "Drawing", "GUI" },
		LivePanelMode = { "Carried", "Stash", "Trunk" },
		SpotTier = { "High", "High + Mid" }
	}
	local v518

	if ok then
		v518 = type(result) == "table"

		if v518 then
			local settings = result.settings

			v518 = type(settings) == "table"

			if v518 then
				v518 = result.settings.SaveSettings ~= false
			end
		end
	else
		v518 = ok
	end

	if v518 then
		for k, setting in pairs(result.settings) do
			local v522 = Shared.Settings[k] ~= nil

			if v522 then
				local v523 = Shared.Settings[k]

				v522 = type(v523) == type(setting)

				if v522 then
					v522 = k ~= "MenuKey"

					if v522 then
						v522 = k ~= "Freecam"

						if v522 then
							v522 = k ~= "CarFly"

							if v522 then
								v522 = setting == setting

								if v522 then
									v522 = not t12[k] or table.find(t12[k], setting)

									if v522 then
										v522 = k ~= "FreecamKey" and true or Shared.State.keyProblem(setting) == nil

										if v522 then
											v522 = k ~= "CarFlyKey"

											if not v522 then
												v522 = type(setting) == "string"

												if v522 then
													v522 = pcall(function()
														return Enum.KeyCode[setting]
													end)
												end
											end
										end
									end
								end
							end
						end
					end
				end
			end

			if v522 and (k ~= "ESPRenderer" or (setting == "GUI" or Shared.Core.drawingAvailable)) then
				Shared.Settings[k] = setting
			end
		end

		local pos = result.pos

		if type(pos) == "table" then
			Shared.Core.SavedPositions = result.pos

			return
		else
			return
		end
	end

	if ok then
		ok = type(result) == "table"

		if ok then
			local settings = result.settings

			ok = type(settings) == "table"
		end
	end

	if not ok then
		return
	end

	Shared.Settings.SaveSettings = false
end)()
Shared.value34 = nil

function Shared.Core.guiDrawing(p59)
	if not Shared.value34 then
		Shared.value34 = Instance.new("ScreenGui")
		Shared.value34.Name = "NexbyteESP"
		Shared.value34.IgnoreGuiInset = true
		Shared.value34.ResetOnSpawn = false
		Shared.value34.DisplayOrder = 998
		Shared.Core.mountGui(Shared.value34)
	end

	local t13 = {
		Visible = false,
		Color = Color3.new(1, 1, 1),
		Transparency = 1,
		Thickness = 1,
		Filled = false,
		From = Vector2.zero,
		To = Vector2.zero,
		Position = Vector2.zero,
		Size = p59 == "Text" and 13 or false or Vector2.zero,
		Radius = 0,
		Text = "",
		Center = false,
		Outline = false,
		OutlineColor = Color3.new(0, 0, 0),
		NumSides = 0,
		Font = 0
	}
	local UIStroke = nil
	local TextLabel

	if p59 == "Text" then
		TextLabel = Instance.new("TextLabel")
		TextLabel.BackgroundTransparency = 1
		TextLabel.Font = Enum.Font.GothamMedium
		TextLabel.Size = UDim2.fromOffset(0, 0)
		TextLabel.TextYAlignment = Enum.TextYAlignment.Top
	else
		TextLabel = Instance.new("Frame")
		TextLabel.BorderSizePixel = 0

		if p59 == "Line" then
			TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
		else
			UIStroke = Instance.new("UIStroke")
			UIStroke.Parent = TextLabel
		end

		if p59 == "Circle" then
			TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)

			local UICorner = Instance.new("UICorner")

			UICorner.CornerRadius = UDim.new(1, 0)
			UICorner.Parent = TextLabel
		end
	end

	TextLabel.Visible = false
	TextLabel.Parent = Shared.value34

	local t14 = {}

	local function v531(p60, p61, p62, p63)
		if t14[p61] == p63 then
			return
		end

		t14[p61] = p63
		p60[p62] = p63
	end
	local function v532()
		local v533 = 1 - t13.Transparency

		if t13.Filled then
			local v534 = TextLabel
			local Color = t13.Color
			local s1 = "bc"
			local s2 = "BackgroundColor3"

			if t14[s1] ~= Color then
				t14[s1] = Color
				v534[s2] = Color
			end

			local v538 = TextLabel
			local s3 = "bt"
			local s4 = "BackgroundTransparency"

			if t14[s3] == v533 then
				v595 = UIStroke
				v596 = "se"
				v597 = false
				v598 = "Enabled"

				if t14[v596] == v597 then
					return
				else
					t14[v596] = v597
					v595[v598] = v597

					return
				end
			end

			t14[s3] = v533
			v538[s4] = v533

			local v541 = UIStroke
			local s5 = "se"
			local v543 = false
			local s6 = "Enabled"

			if t14[s5] == v543 then
				return
			else
				t14[s5] = v543
				v541[s6] = v543

				return
			end
		else
			local v545 = TextLabel
			local s7 = "bt"
			local n3 = 1
			local s8 = "BackgroundTransparency"

			if t14[s7] ~= n3 then
				t14[s7] = n3
				v545[s8] = n3
			end

			local v549 = UIStroke
			local s9 = "se"
			local v551 = true
			local s10 = "Enabled"

			if t14[s9] ~= v551 then
				t14[s9] = v551
				v549[s10] = v551
			end

			local v553 = UIStroke
			local Color = t13.Color
			local s11 = "sc"
			local s12 = "Color"

			if t14[s11] ~= Color then
				t14[s11] = Color
				v553[s12] = Color
			end

			local v557 = UIStroke
			local Thickness = t13.Thickness
			local s13 = "sth"
			local s14 = "Thickness"

			if t14[s13] ~= Thickness then
				t14[s13] = Thickness
				v557[s14] = Thickness
			end

			local v561 = UIStroke
			local s15 = "str"
			local s16 = "Transparency"

			if t14[s15] == v533 then
				return
			end

			t14[s15] = v533
			v561[s16] = v533
		end
	end
	local function v564()
		local v565 = TextLabel
		local Visible = t13.Visible
		local s17 = "v"
		local s18 = "Visible"

		if t14[s17] ~= Visible then
			t14[s17] = Visible
			v565[s18] = Visible
		end

		if not t13.Visible then
			return
		end

		if p59 == "Line" then
			local From = t13.From
			local To = t13.To
			local v571 = To - From
			local v572 = TextLabel
			local uDim2 = UDim2.fromOffset((From.X + To.X) / 2, (From.Y + To.Y) / 2)
			local s19 = "pos"
			local s20 = "Position"

			if t14[s19] ~= uDim2 then
				t14[s19] = uDim2
				v572[s20] = uDim2
			end

			local v576 = TextLabel
			local uDim22 = UDim2.fromOffset(v571.Magnitude, t13.Thickness)
			local s21 = "size"
			local s22 = "Size"

			if t14[s21] ~= uDim22 then
				t14[s21] = uDim22
				v576[s22] = uDim22
			end

			local v580 = TextLabel
			local Y = v571.Y
			local X = v571.X
			local v583 = math.atan2(Y, X)
			local v584 = math.deg(v583)
			local s23 = "rot"
			local s24 = "Rotation"

			if t14[s23] ~= v584 then
				t14[s23] = v584
				v580[s24] = v584
			end

			local v587 = TextLabel
			local Color = t13.Color
			local s25 = "bc"
			local s26 = "BackgroundColor3"

			if t14[s25] == Color then
				v645 = TextLabel
				v646 = 1 - t13.Transparency
				v647 = "bt"
				v648 = "BackgroundTransparency"

				if t14[v647] == v646 then
					return
				else
					t14[v647] = v646
					v645[v648] = v646

					return
				end
			end

			t14[s25] = Color
			v587[s26] = Color

			local v591 = TextLabel
			local v592 = 1 - t13.Transparency
			local s27 = "bt"
			local s28 = "BackgroundTransparency"

			if t14[s27] == v592 then
				return
			else
				t14[s27] = v592
				v591[s28] = v592

				return
			end
		end

		if p59 == "Square" then
			local v599 = TextLabel
			local uDim2 = UDim2.fromOffset(t13.Position.X, t13.Position.Y)
			local s29 = "pos"
			local s30 = "Position"

			if t14[s29] ~= uDim2 then
				t14[s29] = uDim2
				v599[s30] = uDim2
			end

			local v600 = TextLabel
			local uDim22 = UDim2.fromOffset(t13.Size.X, t13.Size.Y)
			local s31 = "size"
			local s32 = "Size"

			if t14[s31] == uDim22 then
				v532()

				return
			end

			t14[s31] = uDim22
			v600[s32] = uDim22
			v532()

			return
		end

		if p59 == "Circle" then
			local v603 = TextLabel
			local uDim2 = UDim2.fromOffset(t13.Position.X, t13.Position.Y)
			local s33 = "pos"
			local s34 = "Position"

			if t14[s33] ~= uDim2 then
				t14[s33] = uDim2
				v603[s34] = uDim2
			end

			local v607 = TextLabel
			local uDim22 = UDim2.fromOffset(t13.Radius * 2, t13.Radius * 2)
			local s35 = "size"
			local s36 = "Size"

			if t14[s35] == uDim22 then
				v532()

				return
			end

			t14[s35] = uDim22
			v607[s36] = uDim22
			v532()
		else
			local v611 = 1 - t13.Transparency
			local v612 = TextLabel
			local Text = t13.Text
			local s37 = "text"
			local s38 = "Text"

			if t14[s37] ~= Text then
				t14[s37] = Text
				v612[s38] = Text
			end

			local v616 = TextLabel
			local Size = t13.Size
			local s39 = "ts"
			local s40 = "TextSize"

			if t14[s39] ~= Size then
				t14[s39] = Size
				v616[s40] = Size
			end

			local v620 = TextLabel
			local Color = t13.Color
			local s41 = "tc"
			local s42 = "TextColor3"

			if t14[s41] ~= Color then
				t14[s41] = Color
				v620[s42] = Color
			end

			local v624 = TextLabel
			local s43 = "tt"
			local s44 = "TextTransparency"

			if t14[s43] ~= v611 then
				t14[s43] = v611
				v624[s44] = v611
			end

			v531(TextLabel, "osc", "TextStrokeColor3", t13.OutlineColor)
			v531(TextLabel, "ost", "TextStrokeTransparency", t13.Outline and v611 or 1)

			local v627 = v531
			local v628 = TextLabel
			local s45 = "ap"
			local s46 = "AnchorPoint"
			local Center = t13.Center

			if Center then
				Center = Vector2.new(0.5, 0)
			end

			v627(v628, s45, s46, Center or Vector2.zero)

			local v632 = v531
			local v633 = TextLabel
			local s47 = "xa"
			local s48 = "TextXAlignment"
			local Center2 = t13.Center

			if Center2 then
				Center2 = Enum.TextXAlignment.Center
			end

			v632(v633, s47, s48, Center2 or Enum.TextXAlignment.Left)

			local v637 = TextLabel
			local uDim2 = UDim2.fromOffset(t13.Position.X, t13.Position.Y)
			local s49 = "pos"
			local s50 = "Position"

			if t14[s49] == uDim2 then
				return
			end

			t14[s49] = uDim2
			v637[s50] = uDim2
		end
	end

	local t15 = {
		Remove = function(_)
			Shared.State.DirtyDrawings[v_u_696] = nil
			TextLabel:Destroy()
		end
	}

	t15.Destroy = t15.Remove

	local t16 = {
		__index = t13,
		__newindex = function(_, p64, p65)
			if t13[p64] ~= p65 then
				t13[p64] = p65
				Shared.State.DirtyDrawings[t15] = v564
			end
		end
	}

	return setmetatable(t15, t16)
end

Shared.State.DirtyDrawings = {}

function Shared.State.flushDrawings()
	for k, dirtyDrawing in pairs(Shared.State.DirtyDrawings) do
		Shared.State.DirtyDrawings[k] = nil
		pcall(dirtyDrawing)
	end
end
function Shared.State.wrapDrawing(p66)
	local t17 = {}
	local t18 = {
		Remove = function(_)
			p66:Remove()
		end
	}

	t18.Destroy = t18.Remove

	return setmetatable(t18, {
		__index = function(_, p67)
			local v649 = t17[p67]

			if v649 ~= nil then
				return v649
			end

			v649 = p66[p67]

			return v649
		end,
		__newindex = function(_, p68, p69)
			if t17[p68] ~= p69 then
				p66[p68] = p69
				t17[p68] = p69
			end
		end
	})
end
function Shared.value35(p70, p71)
	local v650 = Shared.Settings.ESPRenderer == "Drawing"

	if v650 then
		v650 = Shared.Core.drawingAvailable
	end

	if not v650 then
		v714 = v650 or Shared.Core.guiDrawing(p70)

		for k, v in pairs(p71) do
			v714[k] = v
		end

		return v714
	end

	v650 = Shared.State.wrapDrawing(Drawing.new(p70))

	local v651 = v650 or Shared.Core.guiDrawing(p70)

	for k, v in pairs(p71) do
		v651[k] = v
	end

	return v651
end

Shared.value36 = {}

local value123 = Shared.hasTouch

if value123 then
	value123 = Shared.isTouch
end

Shared.value37 = value123

local value37 = Shared.value37

Temp.value1 = value16
Shared.value38 = value37 and {
	name = 8,
	info = 7,
	line = 8
} or value37 or {
	name = 12,
	info = 11,
	line = 13
}

function Shared.State.refreshPhone()
	local value372 = Shared.value37
	local value124 = Shared.hasTouch

	if value124 then
		value124 = Shared.isTouch
	end

	Shared.value37 = value124

	local value373 = Shared.value37

	Shared.value38 = value373 and {
		name = 8,
		info = 7,
		line = 8
	} or value373 or {
		name = 12,
		info = 11,
		line = 13
	}

	if Shared.value37 == value372 then
		return
	end

	Shared.Core.rebuildESP()
end
function Shared.Core.createESP(p72)
	if not (p72 == Shared.LocalPlayer and true or Shared.value36[p72]) then
		local v659 = Shared.value37 and 1 or 1.5
		local v660 = Shared.value37 and 2 or 3
		local t19 = {
			boxOutline = Shared.value35("Square", {
				Thickness = v660,
				Filled = false,
				Color = Color3.new(0, 0, 0),
				Transparency = 0.6
			}),
			box = Shared.value35("Square", {
				Thickness = v659,
				Filled = false
			}),
			name = Shared.value35("Text", {
				Size = Shared.value38.name,
				Center = true,
				Outline = true,
				Font = 2
			}),
			info = Shared.value35("Text", {
				Size = Shared.value38.info,
				Center = true,
				Outline = true,
				Font = 2,
				Color = Color3.fromRGB(220, 220, 220)
			}),
			threat = Shared.value35("Text", {
				Size = Shared.value38.info,
				Center = true,
				Outline = true,
				Font = 2,
				Color = Color3.fromRGB(255, 190, 70)
			}),
			hpBack = Shared.value35("Square", {
				Filled = true,
				Color = Color3.new(0, 0, 0),
				Transparency = 0.7
			}),
			hpFill = Shared.value35("Square", {
				Filled = true
			})
		}

		Shared.value36[p72] = t19
	end
end
function Shared.value39(p73)
	for _, v in pairs(p73) do
		v.Visible = false
	end
end
function Shared.Core.removeESP(p74)
	local v664 = Shared.value36[p74]

	if v664 then
		for _, v in pairs(v664) do
			v:Remove()
		end

		Shared.value36[p74] = nil
		Shared.State.espErrors[p74] = nil
	end
end
function Shared.value40(p75, p76)
	local Head = p75:FindFirstChild("Head")

	if Head then
		local v668, v669 = Shared.Camera:WorldToViewportPoint(Head.Position + Vector3.new(0, 0.7, 0))
		local v670, v671 = Shared.Camera:WorldToViewportPoint(p76.Position - Vector3.new(0, 3, 0))

		if v668.Z <= 0 or (v670.Z <= 0 or not (v669 or v671)) then
			return nil
		else
			local v672 = v670.Y - v668.Y
			local v673 = math.abs(v672)
			local v674 = v673 * 0.55
			local v675 = (v668.X + v670.X) / 2 - v674 / 2
			local vector2New = Vector2.new
			local Y = v668.Y
			local Y2 = v670.Y

			return vector2New(v675, (math.min(Y, Y2))), Vector2.new(v674, v673)
		end
	else
		return nil
	end
end

Shared.State.ESPText = setmetatable({}, {
	__mode = "k"
})

function Shared.State.espTextCfg()
	return (Shared.Settings.Names and 1 or 0) + (Shared.Settings.Distance and 2 or 0) + (Shared.Settings.BagValueESP and 4 or 0) + (Shared.Settings.TrunkCargo and 8 or 0)
end
function Shared.State.buildESPText(p77, p78, p79, p80, p81)
	local t20 = {}

	if Shared.value37 then
		local v680 = p78 == "Criminal" and "C" or false or (p78 == "Police" and "P" or false or "V")
		local insert = table.insert

		insert(t20, v680)

		if Shared.Settings.Distance then
			insert = table.insert
			insert(t20, math.floor(p80) .. "m")
		end

		if p81 then
			insert = table.insert
			insert(t20, "X")
		end

		if p79.SeatPart then
			insert = table.insert
			insert(t20, "CAR")
		end

		local BagValueESP = Shared.Settings.BagValueESP

		if BagValueESP then
			BagValueESP = Shared.Core.LootState[p77]
		end

		local v683

		if BagValueESP then
			local bagValue = BagValueESP.bagValue

			if type(bagValue) == "number" then
				v683 = BagValueESP.bagValue > 0
			else
				v683 = false
			end
		else
			v683 = BagValueESP
		end

		if v683 then
			local shortMoney = Shared.Core.shortMoney
			local bagValue = BagValueESP.bagValue

			table.insert(t20, shortMoney(bagValue))
		end
	else
		local insert = table.insert

		insert(t20, p78)

		if p79.Health < p79.MaxHealth then
			insert = table.insert

			local Health = p79.Health

			insert(t20, math.ceil(Health) .. " HP")
		end

		if Shared.Settings.Distance then
			insert = table.insert
			insert(t20, math.floor(p80) .. "m")
		end

		if p81 then
			insert = table.insert
			insert(t20, "DOWNED")
		end

		if p79.SeatPart then
			insert = table.insert
			insert(t20, "IN CAR")
		end

		local BagValueESP = Shared.Settings.BagValueESP

		if BagValueESP then
			BagValueESP = Shared.Core.LootState[p77]
		end

		local v690

		if BagValueESP then
			local bagValue = BagValueESP.bagValue

			if type(bagValue) == "number" then
				v690 = BagValueESP.bagValue > 0
			else
				v690 = false
			end
		else
			v690 = BagValueESP
		end

		if v690 then
			local v692 = "BAG " .. Shared.Core.shortMoney(BagValueESP.bagValue)

			table.insert(t20, v692)
		end
	end

	local t21 = {}
	local v694

	if Shared.Settings.TrunkCargo then
		local v695 = Shared.State.playerList(p77, "Trunk")
		local v696 = #v695.items
		local cargo = v695.cargo

		if cargo then
			cargo = v695.cargo ~= "" and 1 or false
		end

		v694 = v696 - (cargo or 0)

		if Shared.value37 then
			local cargo2 = v695.cargo
			local v699

			if type(cargo2) == "string" then
				v699 = cargo2 ~= ""
			else
				v699 = false
			end

			if v699 then
				local v700, v701 = Shared.Core.cargoInfo(cargo2)
				local insert = table.insert

				if v701 then
					v701 = " " .. Shared.Core.shortMoney(v701)
				end

				insert(t21, v700 .. (v701 or ""))
			elseif v694 > 0 then
				local v703 = v694 .. "x " .. Shared.Core.shortMoney(v695.itemsValue)

				table.insert(t21, v703)
			end
		else
			if v694 > 0 then
				local v704 = "TRUNK " .. v694 .. " items " .. Shared.Core.shortMoney(v695.itemsValue)

				table.insert(t21, v704)
			end

			local cargo2 = v695.cargo
			local v706

			if type(cargo2) == "string" then
				v706 = cargo2 ~= ""
			else
				v706 = false
			end

			if v706 then
				local v707, v708 = Shared.Core.cargoInfo(cargo2)
				local insert = table.insert
				local s51 = "CARGO "

				if v708 then
					v708 = " " .. Shared.Core.shortMoney(v708)
				end

				insert(t21, s51 .. v707 .. (v708 or ""))
			end
		end
	else
		v694 = t21
	end

	local BagValueESP = Shared.Settings.BagValueESP

	if BagValueESP then
		BagValueESP = Shared.Core.LootState[p77]
	end

	if BagValueESP then
		local bagValue = BagValueESP.bagValue

		if type(bagValue) == "number" then
			BagValueESP = BagValueESP.bagValue > 0
		else
			BagValueESP = false
		end
	end

	local Names = Shared.Settings.Names or (Shared.Settings.Distance or BagValueESP)

	if Names then
		Names = table.concat(t20, " · ")
	end

	local v715 = Names or nil
	local v716 = #t21 > 0

	if not v716 then
		return v715, v716 or nil
	end

	v716 = table.concat(t21, " · ")

	return v715, v716 or nil
end
function Shared.value41(p82, p83)
	if not Shared.Settings.ESP or Shared.isTeammate(p82) then
		return Shared.value39(p83)
	end

	local attribute = p82:GetAttribute("RRRole")
	local v717 = attribute ~= "Criminal" and attribute ~= "Police" and "Citizen" or attribute

	if not Shared.value17(v717, false) then
		return Shared.value39(p83)
	end

	local v718, v719, v720 = v38(p82)

	if not v718 then
		return Shared.value39(p83)
	end

	local Character = Shared.LocalPlayer.Character

	if Character then
		Character = Character:FindFirstChild("HumanoidRootPart")
	end

	if Character then
		Character = Character.Position
	end

	local Magnitude = ((Character or Shared.Camera.CFrame.Position) - v720.Position).Magnitude

	if Shared.Settings.MaxDistance < Magnitude then
		return Shared.value39(p83)
	end

	local v723, v724 = Shared.value40(v718, v720)

	if not v723 then
		return Shared.value39(p83)
	end

	local v725 = Shared.RoleColors[v717]
	local v726 = Shared.value18(v718, v719)
	local v727 = p82 == Shared.lockedTarget

	p83.box.Visible = Shared.Settings.Boxes
	p83.boxOutline.Visible = Shared.Settings.Boxes

	if Shared.Settings.Boxes then
		local box = p83.box
		local box2 = p83.box
		local box3 = p83.box

		box.Position = v723
		box2.Size = v724
		box3.Color = v725
		p83.box.Thickness = v727 and 2.5 or 1.5

		local boxOutline = p83.boxOutline
		local boxOutline2 = p83.boxOutline

		boxOutline.Position = v723
		boxOutline2.Size = v724
	end

	p83.name.Visible = Shared.Settings.Names

	if Shared.Settings.Names then
		local DisplayName = p82.DisplayName
		local name = p83.name

		if v727 then
			DisplayName = "> " .. DisplayName .. " <" or DisplayName
		end

		name.Text = DisplayName
		p83.name.Color = v725
		p83.name.Position = Vector2.new(v723.X + v724.X / 2, v723.Y - Shared.value38.name - 3)
	end

	local v735 = Shared.State.ESPText[p83]

	if not v735 then
		v735 = {}
		Shared.State.ESPText[p83] = v735
	end

	local now = os.clock()
	local v737 = Shared.State.espTextCfg()

	if (v735.at or 0) <= now and true or v735.cfg ~= v737 then
		v735.at = now + 0.12
		v735.cfg = v737

		local ok, info, threat = pcall(Shared.State.buildESPText, p82, v717, v719, Magnitude, v726)

		if ok then
			v735.info = info
			v735.threat = threat
		end
	end

	p83.info.Visible = v735.info ~= nil

	if v735.info then
		p83.info.Text = v735.info
		p83.info.Position = Vector2.new(v723.X + v724.X / 2, v723.Y + v724.Y + 2)
	end

	p83.threat.Visible = v735.threat ~= nil

	if v735.threat then
		p83.threat.Text = v735.threat

		local threat = p83.threat
		local s52 = "Position"
		local vector2New = Vector2.new
		local v744 = v723.X + v724.X / 2
		local v745 = v723.Y + v724.Y
		local info = v735.info

		if info then
			info = Shared.value38.line + 2
		end

		threat[s52] = vector2New(v744, v745 + (info or 2))
	end

	p83.hpBack.Visible = Shared.Settings.HealthBars
	p83.hpFill.Visible = Shared.Settings.HealthBars

	if not Shared.Settings.HealthBars then
		return
	end

	local Health = v719.Health
	local MaxHealth = v719.MaxHealth
	local v749 = Health / math.max(MaxHealth, 1)
	local v750 = math.clamp(v749, 0, 1)
	local v751 = v723.X - 6

	p83.hpBack.Position = Vector2.new(v751 - 1, v723.Y - 1)
	p83.hpBack.Size = Vector2.new(4, v724.Y + 2)
	p83.hpFill.Position = Vector2.new(v751, v723.Y + v724.Y * (1 - v750))
	p83.hpFill.Size = Vector2.new(2, v724.Y * v750)
	p83.hpFill.Color = Color3.fromRGB(255, 70, 70):Lerp(Color3.fromRGB(80, 255, 110), v750)
end

for _, player in ipairs(Shared.Players:GetPlayers()) do
	Shared.Core.createESP(player)
end

local value103 = Shared.track
local PlayerAdded = Shared.Players.PlayerAdded

value103(PlayerAdded:Connect(Shared.Core.createESP))
Shared.track(Shared.Players.PlayerRemoving:Connect(Shared.Core.removeESP))

function Shared.Core.rebuildESP()
	local v756, v757, v758 = pairs(Shared.value36)

	while true do
		v758 = v756(v757, v758)

		if not v758 then
			break
		end

		Shared.Core.removeESP(v758)
	end

	if not Shared.State.SA then
		for _, player in ipairs(Shared.Players:GetPlayers()) do
			Shared.Core.createESP(player)
		end

		return
	end

	local function v761()
		Shared.State.SA.circle:Remove()
	end

	pcall(v761)
	Shared.State.SA.circle = Shared.State.SA.makeCircle()

	for _, player in ipairs(Shared.Players:GetPlayers()) do
		Shared.Core.createESP(player)
	end
end
function Shared.Core.updateMobileButtons() end
function Shared.State.updateSilentCircle()
	local SA = Shared.State.SA

	if SA then
		SA = Shared.State.SA.circle
	end

	if not SA then
		return
	end

	local circle = Shared.State.SA.circle
	local s53 = "Visible"
	local SilentAim = Shared.Settings.SilentAim

	if SilentAim then
		SilentAim = Shared.Settings.ShowSilentFOV
	end

	circle[s53] = SilentAim

	if not Shared.State.SA.circle.Visible then
		return
	end

	Shared.State.SA.circle.Position = Shared.value14()
	Shared.State.SA.circle.Radius = Shared.Settings.SilentAimFOV / Shared.State.fovScale()
end
function Shared.State.updateCamLockCircle()
	if not Shared.State.camLockCircle then
		return
	end

	local camLockCircle = Shared.State.camLockCircle
	local s54 = "Visible"
	local CamLock = Shared.Settings.CamLock

	if CamLock then
		CamLock = Shared.Settings.ShowCamLockFOV
	end

	camLockCircle[s54] = CamLock

	if not Shared.State.camLockCircle.Visible then
		return
	end

	Shared.State.camLockCircle.Position = Shared.value14()
	Shared.State.camLockCircle.Radius = Shared.Settings.CamLockFOV / Shared.State.fovScale()

	local camLockCircle2 = Shared.State.camLockCircle
	local s55 = "Color"
	local value22 = Shared.lockedTarget

	if value22 then
		local value8 = Shared.RoleColors
		local attribute = Shared.lockedTarget:GetAttribute("RRRole")

		value22 = value8[attribute ~= "Criminal" and attribute ~= "Police" and "Citizen" or attribute]
	end

	camLockCircle2[s55] = value22 or Color3.fromRGB(255, 80, 80)
end

Shared.State.espAcc = 1
Shared.State.espFarAcc = 1
Shared.State.espErrors = {}
Shared.State.cachedPlayers = Shared.Players:GetPlayers()
Shared.track(Shared.RunService.RenderStepped:Connect(function(dt)
	local CurrentCamera = workspace.CurrentCamera

	Shared.Camera = CurrentCamera
	Shared.State.cachedPlayers = Shared.Players:GetPlayers()
	Shared.State.refreshFovScale()
	Shared.State.espAcc = Shared.State.espAcc + dt
	Shared.State.espFarAcc = Shared.State.espFarAcc + dt

	local espAcc = Shared.State.espAcc
	local value92 = Shared.State
	local v779 = espAcc >= 0.033333333333333
	local v780 = value92.espFarAcc >= 0.1

	if v779 then
		Shared.State.espAcc = 0
	end

	if v780 then
		Shared.State.espFarAcc = 0
	end

	if not (v779 or v780) then
		pcall(Shared.State.updateSilentCircle)
		pcall(Shared.State.updateCamLockCircle)
		pcall(Shared.Core.updateMobileButtons)
		Shared.State.flushDrawings()

		return
	end

	local Character = Shared.LocalPlayer.Character

	if Character then
		Character = Shared.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
	end

	if Character then
		Character = Character.Position
	end

	local Position = Character or Shared.Camera.CFrame.Position
	local v783, v784, v785 = pairs(Shared.value36)
	local v786 = nil
	local v787 = false

	while true do
		local v788

		v785, v788 = v783(v784, v785)

		if not v785 then
			break
		end

		local Character2 = v785.Character

		if Character2 then
			Character2 = Character2:FindFirstChild("HumanoidRootPart")
		end

		if Character2 then
			Character2 = (Character2.Position - Position).Magnitude > 500
		end

		if Character2 and v780 or not Character2 and v779 then
			if pcall(Shared.value41, v785, v788) then
				Shared.State.espErrors[v785] = nil
			else
				v787 = true
				pcall(Shared.value39, v788)

				local v790 = (Shared.State.espErrors[v785] or 0) + 1

				Shared.State.espErrors[v785] = v790

				if v790 >= 3 then
					Shared.State.espErrors[v785] = nil
					v786 = v786 or {}
					v786[#v786 + 1] = v785
				end
			end
		end
	end

	if v786 then
		for _, v in ipairs(v786) do
			pcall(Shared.Core.removeESP, v)
			pcall(Shared.Core.createESP, v)
		end
	end

	if v787 then
		v787 = Shared.Settings.ESPRenderer == "Drawing"
	end

	if not (v787 and not pcall(function()
		local Line = Drawing.new("Line")

		Line.Visible = false
		Line:Remove()
	end)) then
		pcall(Shared.State.updateSilentCircle)
		pcall(Shared.State.updateCamLockCircle)
		pcall(Shared.Core.updateMobileButtons)
		Shared.State.flushDrawings()

		return
	end

	Shared.Settings.ESPRenderer = "GUI"
	Shared.Core.rebuildESP()
	pcall(Shared.State.updateSilentCircle)
	pcall(Shared.State.updateCamLockCircle)
	pcall(Shared.Core.updateMobileButtons)
	Shared.State.flushDrawings()
end))

-- Palette for the in-game overlays (radar, inventory panels, mobile buttons)
Shared.Theme = {
	Background = Color3.fromRGB(11, 10, 18),
	Sidebar = Color3.fromRGB(16, 14, 26),
	Surface = Color3.fromRGB(22, 19, 34),
	Elevated = Color3.fromRGB(32, 27, 48),
	Stroke = Color3.fromRGB(46, 38, 70),
	Accent = Color3.fromRGB(124, 58, 237),
	Text = Color3.fromRGB(245, 243, 255),
	SubText = Color3.fromRGB(124, 122, 146),
	Off = Color3.fromRGB(52, 46, 72)
}
Shared.State.FAST = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

function Shared.Core.tween(p84, p85, p86)
	Shared.Core.TweenService:Create(p84, p86 or Shared.State.FAST, p85):Play()
end

local function v803(p87, p88, p89)
	local instance = Instance.new(p87)
	local v805, v806, v807 = pairs(p88 or {})

	while true do
		local v808

		v807, v808 = v805(v806, v807)

		if not v807 then
			break
		end

		instance[v807] = v808
	end

	for _, v in ipairs(p89 or {}) do
		v.Parent = instance
	end

	return instance
end

function Shared.Core.corner(p90)
	return v803("UICorner", {
		CornerRadius = UDim.new(0, p90)
	})
end
function Shared.Core.stroke(p91)
	return v803("UIStroke", {
		Color = p91 or Shared.Theme.Stroke,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	})
end
function Shared.Core.isPress(p92)
	return p92.UserInputType == Enum.UserInputType.MouseButton1 or p92.UserInputType == Enum.UserInputType.Touch
end
function Shared.Core.isMoveOf(p93, p94)
	if p94 then
		if p94.UserInputType == Enum.UserInputType.Touch then
			return p93 == p94
		else
			return p93.UserInputType == Enum.UserInputType.MouseMovement
		end
	else
		return false
	end
end
function Shared.Core.isReleaseOf(p95, p96)
	if p96 then
		if p96.UserInputType == Enum.UserInputType.Touch then
			return p95 == p96
		else
			return p95.UserInputType == Enum.UserInputType.MouseButton1
		end
	else
		return false
	end
end

Shared.Gui = v803("ScreenGui", {
	Name = "NexbyteRobRush",
	ResetOnSpawn = false,
	IgnoreGuiInset = true,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	DisplayOrder = 999
})
Shared.Core.mountGui(Shared.Gui)

Shared.State.PHONE_SHRINK = 0.9

-- Invisible stand-in for the old window: overlays read .Visible to know whether the menu is open
Shared.MenuState = v803("Frame", {
	Name = "MenuState",
	Size = UDim2.fromOffset(0, 0),
	BackgroundTransparency = 1,
	Visible = true,
	Parent = Shared.Gui
})
Shared.Core.Tabs = {}

function Shared.Core.selectTab(name)
	local tab = Shared.Core.Tabs[name]
	if tab then pcall(tab.Select, tab) end
end

function Shared.Core.createTab(name, icon, category)
	local tab = (Categories[category] or Window):Tab({ Title = name, Icon = icon })
	Shared.Core.Tabs[name] = tab
	return tab
end

function Shared.Core.section(tab, title, icon)
	tab:Section({ Title = title, Icon = icon })
end

Shared.State.HINTS = {
	AimKey = "Hold this to lock on",
	MobileAimMode = "How the round AIM button works",
	AutoShoot = "Fires for you while locked on a target",
	TeamCheck = "Skip players with your role or in your party",
	ESP = "See players through walls",
	ESPRenderer = "Switch if ESP doesn\'t show",
	Names = "Name, role, distance, health and status",
	TrunkCargo = "What\'s in their car trunk (items + cargo)",
	MaxDistance = "Players farther away are hidden",
	LootESP = "Item labels with name and sell value",
	LootBags = "Bags with a known owner and contents",
	LootDropped = "Items dropped on the ground",
	LootPlaced = "Loot lying in shops and houses",
	LootCargo = "Cargo crates and their exchange value",
	LootMinValue = "Hide items worth less than this",
	LootDistance = "How far away world labels show",
	BagValueESP = "Value of the loot each player carries",
	LiveInventory = "Shows what the player you aim at carries",
	LivePanelMode = "Bag + gear, their stash, or their car trunk",
	SpotESP = "Places you can rob, with a refill timer",
	SpotTier = "Which spots to show",
	SpotReadyOnly = "Hide spots that are still refilling",
	SecurityESP = "Cameras (red = on) and power boxes",
	POIESP = "Traders, vault, cargo van, heli",
	SaveSettings = "Keep your setup after re-executing",
	Radar = "Mini map with a dot for every player",
	RadarRange = "How far around you the radar reaches",
	Freecam = "Fly the camera freely; your character stays put",
	FreecamSpeed = "How fast the free camera flies",
	CamButton = "Round CAM button to turn freecam on / off",
	CameraFOVEnabled = "Wider view, see more of the world around you",
	CameraFOV = "Field of view (default Roblox is 70)",
	Fullbright = "Bright daylight everywhere, no fog or shadows",
	BoostPerformance = "Lower graphics for more FPS, all undone when off",
	NoSpread = "Bullets go exactly where aimed, no random spread",
	RapidFire = "Faster fire rate on all guns, semi-auto becomes full-auto",
	FireRateBoost = "How much faster guns fire (1x = normal, 3x = triple speed)",
	SilentAim = "Shots go to the nearest enemy in the circle, no aim key (turns Aimbot off)",
	SilentAimFOV = "How wide the silent aim circle is (screen pixels)",
	ShowSilentFOV = "Draw the silent aim circle on screen",
	CarFly = "Fly your car freely, perfectly stable (toggle with key or button)",
	CarFlySpeed = "How fast the car flies (20 = slow, 300 = very fast)"
}

Shared.State.ToggleRenderers = {}
Shared.State.EXCLUSIVE = {}

-- Toggles register a renderer so State.setSetting can push changes back into the WindUI element
function Shared.Core.Toggle(tab, title, key, _, icon)
	local element
	element = tab:Toggle({
		Title = title,
		Desc = Shared.State.HINTS[key],
		Icon = icon,
		Value = Shared.Settings[key] and true or false,
		Callback = function(value)
			if (Shared.Settings[key] and true or false) == value then return end
			Shared.State.setSetting(key, value)
		end
	})

	Shared.State.ToggleRenderers[key] = Shared.State.ToggleRenderers[key] or {}
	table.insert(Shared.State.ToggleRenderers[key], function()
		if element then pcall(element.Set, element, Shared.Settings[key] and true or false) end
	end)

	return element
end

function Shared.Core.Slider(tab, title, key, min, max, decimals, suffix, step)
	suffix = suffix and suffix:gsub("^%s+", "") or ""
	return tab:Slider({
		Title = suffix ~= "" and (title .. " (" .. suffix .. ")") or title,
		Desc = Shared.State.HINTS[key],
		Step = step or (decimals > 0 and 10 ^ -decimals or 1),
		Value = { Min = min, Max = max, Default = Shared.Settings[key] },
		Callback = function(value)
			Shared.Settings[key] = math.clamp(tonumber(value) or Shared.Settings[key], min, max)
		end
	})
end

function Shared.Core.Choice(tab, title, key, options, callback)
	return tab:Dropdown({
		Title = title,
		Desc = Shared.State.HINTS[key],
		Values = options,
		Value = Shared.Settings[key],
		Callback = function(value)
			if type(value) == "table" then value = value[1] end
			if value == nil or Shared.Settings[key] == value then return end
			Shared.Settings[key] = value
			if callback then callback(value) end
		end
	})
end

function Shared.Core.Button(tab, title, icon, callback)
	return tab:Button({ Title = title, Icon = icon, Callback = callback })
end

-- Key picker bound to a string setting; validate returns an error text for keys that can't be used
function Shared.Core.KeyPicker(tab, title, key, validate)
	return tab:Keybind({
		Title = title,
		Desc = "Click, then press any key",
		Value = Shared.Settings[key],
		Callback = function(name)
			if typeof(name) == "EnumItem" then name = name.Name end
			if type(name) ~= "string" or name == Shared.Settings[key] then return end
			local problem = validate and validate(name)
			if problem then
				return Notify("Keybind", name .. " " .. problem, 3)
			end
			Shared.Settings[key] = name
		end
	})
end

local value94 = Shared.State
local value95 = Shared.State
local value96 = Shared.State

value94.VIEW_COLS = 6
value95.VIEW_SLOT = 40
value96.VIEW_GAP = 4
Shared.State.VIEW_W = 16 + Shared.State.VIEW_COLS * Shared.State.VIEW_SLOT + (Shared.State.VIEW_COLS - 1) * Shared.State.VIEW_GAP

function Shared.Core.itemDetail(p137)
	local v930

	if p137.count > 1 then
		v930 = " ×" .. p137.count
	else
		v930 = false
	end

	local v931 = v930 or ""
	local rarityColor = Shared.Core.rarityColor
	local info = p137.info

	if not info then
		v1060 = rarityColor(info):ToHex()

		return string.format("<font color=\"#%s\"><b>%s</b></font>%s  ·  %s", v1060, p137.name, v931, Shared.Core.fmtMoney(p137.value))
	end

	info = p137.info.rarity

	local v934 = rarityColor(info):ToHex()

	return string.format("<font color=\"#%s\"><b>%s</b></font>%s  ·  %s", v934, p137.name, v931, Shared.Core.fmtMoney(p137.value))
end
function Shared.Core.newItemPanel(p138)
	local t26 = {}
	local interactive = p138.interactive
	local Frame = v803("Frame", {
		Name = p138.name,
		AnchorPoint = p138.anchor,
		Position = p138.position,
		Size = UDim2.fromOffset(Shared.State.VIEW_W, 200),
		BackgroundColor3 = Shared.Theme.Background,
		BackgroundTransparency = interactive and 0 or 0.08,
		BorderSizePixel = 0,
		Visible = false,
		ZIndex = 20,
		Parent = Shared.Gui
	}, { Shared.Core.corner(10), Shared.Core.stroke() })
	local UIScale = v803("UIScale", {
		Parent = Frame
	})
	local Frame2 = v803("Frame", {
		Size = UDim2.new(1, 0, 0, 34),
		BackgroundColor3 = Shared.Theme.Sidebar,
		BorderSizePixel = 0,
		Active = true,
		ZIndex = 20,
		Parent = Frame
	}, { Shared.Core.corner(10) })
	local TextLabel = v803("TextLabel", {
		Size = UDim2.new(1, interactive and -130 or -100, 1, 0),
		Position = UDim2.fromOffset(10, 0),
		BackgroundTransparency = 1,
		Text = "",
		TextColor3 = Shared.Theme.Text,
		TextSize = 13,
		Font = Enum.Font.GothamBold,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		RichText = true,
		ZIndex = 21,
		Parent = Frame2
	})
	local TextLabel2 = v803("TextLabel", {
		Size = UDim2.fromOffset(84, 34),
		Position = UDim2.new(1, interactive and -122 or -92, 0, 0),
		BackgroundTransparency = 1,
		Text = "",
		TextColor3 = Color3.fromRGB(255, 213, 0),
		TextSize = 13,
		Font = Enum.Font.GothamBold,
		TextXAlignment = Enum.TextXAlignment.Right,
		ZIndex = 21,
		Parent = Frame2
	})
	local TextLabel3 = v803("TextLabel", {
		Size = UDim2.new(1, -20, 0, 18),
		Position = UDim2.fromOffset(10, 36),
		BackgroundTransparency = 1,
		Text = "",
		TextColor3 = Shared.Theme.SubText,
		TextSize = 11,
		Font = Enum.Font.Gotham,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		ZIndex = 21,
		Parent = Frame
	})
	local v943 = v803(interactive and "ScrollingFrame" or "Frame", {
		Position = UDim2.fromOffset(8, 56),
		Size = UDim2.new(1, -16, 0, Shared.State.VIEW_SLOT),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		ZIndex = 21,
		Parent = Frame
	}, { v803("UIGridLayout", {
			CellSize = UDim2.fromOffset(Shared.State.VIEW_SLOT, Shared.State.VIEW_SLOT),
			CellPadding = UDim2.fromOffset(Shared.State.VIEW_GAP, Shared.State.VIEW_GAP),
			SortOrder = Enum.SortOrder.LayoutOrder
		}) })

	if interactive then
		v943.ScrollBarThickness = Shared.hasTouch and 4 or 3
		v943.ScrollBarImageColor3 = Shared.Theme.Stroke
		v943.CanvasSize = UDim2.new()
		v943.AutomaticCanvasSize = Enum.AutomaticSize.Y
		v943.ScrollingDirection = Enum.ScrollingDirection.Y
	end

	local TextLabel4 = v803("TextLabel", {
		Size = UDim2.new(1, -20, 0, 22),
		Position = UDim2.new(0, 10, 1, -26),
		BackgroundTransparency = 1,
		Text = "",
		TextColor3 = Shared.Theme.SubText,
		TextSize = 11,
		Font = Enum.Font.GothamMedium,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		RichText = true,
		ZIndex = 21,
		Parent = Frame
	})
	local TextLabel5 = v803("TextLabel", {
		Position = UDim2.fromOffset(8, 56),
		Size = UDim2.new(1, -16, 0, 50),
		BackgroundTransparency = 1,
		Text = "",
		TextColor3 = Shared.Theme.SubText,
		TextSize = 12,
		TextWrapped = true,
		Font = Enum.Font.Gotham,
		Visible = false,
		ZIndex = 22,
		Parent = Frame
	})

	if interactive then
		local v946 = Shared.value37 and 32 or 26

		v803("TextButton", {
			Size = UDim2.fromOffset(v946, v946),
			Position = UDim2.new(1, -(v946 + 4), 0.5, -v946 / 2),
			BackgroundColor3 = Shared.Theme.Elevated,
			AutoButtonColor = false,
			Text = "×",
			TextColor3 = Shared.Theme.Text,
			TextSize = 15,
			Font = Enum.Font.GothamBold,
			BorderSizePixel = 0,
			ZIndex = 22,
			Parent = Frame2
		}, { Shared.Core.corner(7) }).Activated:Connect(function()
			if not t26.onClose then
				Frame.Visible = false

				return
			end

			t26.onClose()
			Frame.Visible = false
		end)
	end

	local function v947(p139, p140, p141)
		local rarityColor = Shared.Core.rarityColor
		local info = p139.info

		if info then
			info = p139.info.rarity
		end

		local v950 = rarityColor(info)
		local v951 = v803(interactive and "TextButton" or "Frame", {
			Name = "Slot",
			BackgroundColor3 = Shared.Theme.Surface,
			BorderSizePixel = 0,
			LayoutOrder = p140,
			ZIndex = 22,
			Parent = v943
		}, { Shared.Core.corner(6), v803("UIStroke", {
				Color = v950,
				Thickness = 1.5,
				Transparency = 0.15,
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			}) })

		if interactive then
			v951.AutoButtonColor = false
			v951.Text = ""
		end

		if p141 then
			v803("TextLabel", {
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				Text = "+" .. p141,
				TextColor3 = Shared.Theme.Text,
				TextSize = 13,
				Font = Enum.Font.GothamBold,
				ZIndex = 23,
				Parent = v951
			})

			return
		end

		local info2 = p139.info
		local rect

		if info2 then
			rect = info2.rect
		else
			rect = info2
		end

		if info2 then
			info2 = info2.sheet
		end

		if not info2 then
			local LootData2 = Shared.Core.LootData

			info2 = type(LootData2) == "table"

			if info2 then
				info2 = Shared.Core.LootData.ICONS
			end
		end

		local v955 = type(rect) == "table"

		if v955 then
			v955 = rect[4] and info2
		end

		if v955 then
			v803("ImageLabel", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(0.5, 0.5),
				Size = UDim2.new(1, -6, 1, -6),
				BackgroundTransparency = 1,
				Image = info2,
				ImageRectOffset = Vector2.new(rect[1], rect[2]),
				ImageRectSize = Vector2.new(rect[3], rect[4]),
				ScaleType = Enum.ScaleType.Fit,
				ZIndex = 23,
				Parent = v951
			})
		else
			v803("TextLabel", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(0.5, 0.5),
				Size = UDim2.new(1, -4, 1, -4),
				BackgroundTransparency = 1,
				Text = p139.name,
				TextColor3 = v950,
				TextScaled = true,
				TextWrapped = true,
				Font = Enum.Font.GothamBold,
				ZIndex = 23,
				Parent = v951
			}, { v803("UITextSizeConstraint", {
					MaxTextSize = 9
				}) })
		end

		if p139.count > 1 then
			local v956 = v803
			local s60 = "TextLabel"
			local s61 = "AnchorPoint"
			local vector2 = Vector2.new(1, 1)
			local s62 = "Position"
			local uDim29 = UDim2.new(1, -2, 1, -1)
			local s63 = "Size"
			local uDim210 = UDim2.fromOffset(36, 11)
			local s64 = "BackgroundTransparency"
			local n5 = 1
			local s65 = "Text"
			local s66 = "×"
			local v968 = p139.count >= 1000

			if v968 then
				v968 = Shared.Core.shortMoney(p139.count):sub(2)
			end

			v956(s60, {
				[s61] = vector2,
				[s62] = uDim29,
				[s63] = uDim210,
				[s64] = n5,
				[s65] = s66 .. (v968 or p139.count),
				TextColor3 = Shared.Theme.Text,
				TextStrokeTransparency = 0.3,
				TextSize = 10,
				Font = Enum.Font.GothamBold,
				TextXAlignment = Enum.TextXAlignment.Right,
				ZIndex = 24,
				Parent = v951
			})
		end

		if not interactive then
			return
		end

		v951.Activated:Connect(function()
			TextLabel4.Text = Shared.Core.itemDetail(p139)
		end)
		v951.MouseEnter:Connect(function()
			TextLabel4.Text = Shared.Core.itemDetail(p139)
		end)
	end

	function t26.fit()
		local value125 = Shared.hasTouch
		local ViewportSize, v971, v972

		if not value125 then
			if value125 then
				ViewportSize = Shared.Camera.ViewportSize
				v971 = UIScale
				v972 = math.min(ViewportSize.Y * p138.heightShare / Frame.Size.Y.Offset, ViewportSize.X * 0.3 / Shared.State.VIEW_W, p138.phoneMax or 0.6) * Shared.State.PHONE_SHRINK
				v971.Scale = math.clamp(v972, 0.4, 1)
			else
				UIScale.Scale = 0.9
			end

			return
		end

		value125 = Shared.isTouch

		if value125 then
			ViewportSize = Shared.Camera.ViewportSize
			v971 = UIScale
			v972 = math.min(ViewportSize.Y * p138.heightShare / Frame.Size.Y.Offset, ViewportSize.X * 0.3 / Shared.State.VIEW_W, p138.phoneMax or 0.6) * Shared.State.PHONE_SHRINK
			v971.Scale = math.clamp(v972, 0.4, 1)
		else
			UIScale.Scale = 0.9
		end
	end
	function t26.show(p142)
		local v973 = v943

		for _, child in ipairs(v973.GetChildren(v973)) do
			if child.Name == "Slot" then
				child:Destroy()
			end
		end

		local v976 = table.clone(p142.items or {})

		table.sort(v976, function(p143, p144)
			return p143.value > p144.value
		end)

		local v977 = interactive
		local huge = v977 and math.huge or v977 or p138.maxRows * Shared.State.VIEW_COLS
		local v979, v980, v981 = ipairs(v976)

		while true do
			local v982

			v981, v982 = v979(v980, v981)

			if not v981 then
				break
			end

			local v983

			if v981 == huge then
				v983 = huge < #v976
			else
				v983 = false
			end

			if v983 then
				v947(v982, v981, #v976 - huge + 1)

				break
			end

			v947(v982, v981)
		end

		TextLabel.Text = p142.title or ""
		TextLabel2.Text = p142.total or ""
		TextLabel3.Text = p142.sub or ""
		TextLabel5.Visible = #v976 == 0
		TextLabel5.Text = p142.emptyText or ""

		local v984 = TextLabel4
		local footer = p142.footer

		if not footer then
			local v986 = #v976 > 0

			if v986 then
				v986 = interactive

				if v986 then
					local value125 = Shared.hasTouch

					v986 = value125 and "Tap an item for details" or value125 or "Hover an item for details"
				end
			end

			footer = v986 or ""
		end

		v984.Text = footer

		local v988 = #v976 / Shared.State.VIEW_COLS
		local v989 = math.ceil(v988)
		local maxRows = p138.maxRows
		local v991 = math.clamp(v989, 1, maxRows)
		local v992 = v991 * Shared.State.VIEW_SLOT + (v991 - 1) * Shared.State.VIEW_GAP + (#v976 == 0 and 10 or 0)

		v943.Size = UDim2.new(1, -16, 0, v992)

		if not interactive then
			Frame.Size = UDim2.fromOffset(Shared.State.VIEW_W, 56 + v992 + 32)
			t26.fit()
			Frame.Visible = true

			return
		end

		v943.CanvasPosition = Vector2.zero
		Frame.Size = UDim2.fromOffset(Shared.State.VIEW_W, 56 + v992 + 32)
		t26.fit()
		Frame.Visible = true
	end
	function t26.hide()
		Frame.Visible = false
	end

	t26.frame = Frame

	local u993 = nil
	local u994 = nil
	local u995 = nil

	local function v996(input)
		local v997 = Shared.Core.isPress(input)

		if v997 then
			v997 = not u993

			if v997 then
				v997 = not p138.canDrag or p138.canDrag()
			end
		end

		if not v997 then
			return
		end

		local Position = input.Position
		local Position2 = Frame.Position

		u993 = input
		u994 = Position
		u995 = Position2
	end

	Frame2.InputBegan:Connect(v996)
	Shared.track(Shared.UserInputService.InputChanged:Connect(function(input)
		if not Shared.Core.isMoveOf(input, u993) then
			return
		end

		local v1000 = input.Position - u994

		Frame.Position = UDim2.new(u995.X.Scale, u995.X.Offset + v1000.X, u995.Y.Scale, u995.Y.Offset + v1000.Y)
	end))
	Shared.track(Shared.UserInputService.InputEnded:Connect(function(input)
		Shared.Core.isReleaseOf(input, u993)
	end))

	return t26
end

Shared.Core.Viewer = Shared.Core.newItemPanel({
	name = "BagViewer",
	anchor = Vector2.new(0.5, 0),
	position = UDim2.new(0.5, 0, 0, 60),
	maxRows = Shared.value37 and 3 or 4,
	heightShare = 0.42,
	phoneMax = 0.6,
	interactive = true
})
Shared.Core.viewerBag = nil
Shared.Core.viewerKey = nil

function Shared.Core.closeViewer()
	Shared.Core.Viewer.hide()

	local value111 = Shared.Core
	local value112 = Shared.Core

	value111.viewerBag = nil
	value112.viewerKey = nil
end
function Shared.Core.bagKey(p145)
	local v1003 = Shared.Core.BagInfo[p145]
	local v1004 = tostring(v1003)
	local v1005 = p145:GetAttribute("RROpenAt") ~= nil

	return v1004 .. "|" .. tostring(v1005)
end
function Shared.Core.renderViewer()
	local viewerBag = Shared.Core.viewerBag
	local v1007 = Shared.Core.BagInfo[viewerBag]

	Shared.Core.viewerKey = Shared.Core.bagKey(viewerBag)

	local t27 = {}
	local attribute = viewerBag:GetAttribute("RRBagRole")

	if attribute then
		local v1010 = tostring(attribute)

		table.insert(t27, v1010)
	end

	if v1007 then
		local v1011 = #v1007.items .. " items"

		table.insert(t27, v1011)
	end

	local owner, v1013, items

	if not viewerBag:GetAttribute("RROpenAt") then
		v1151 = Shared.Core.Viewer.show

		if v1007 then
			owner = v1007.owner
		else
			owner = v1007
		end

		v1152 = "BAG  ·  " .. (owner or "Unknown")

		if v1007 then
			v1013 = Shared.Core.fmtMoney(v1007.total)
		else
			v1013 = v1007
		end

		v1153 = v1013 or ""
		v1154 = table.concat(t27, "  ·  ")

		if v1007 then
			items = v1007.items
		else
			items = v1007
		end

		v1151({
			title = v1152,
			total = v1153,
			sub = v1154,
			items = items or {},
			emptyText = v1007 and "Empty bag" or "Contents unknown: this bag dropped before the script was running."
		})

		return
	end

	table.insert(t27, "opened · some items may be taken")

	local show = Shared.Core.Viewer.show

	if v1007 then
		owner = v1007.owner
	else
		owner = v1007
	end

	local v1016 = "BAG  ·  " .. (owner or "Unknown")

	if v1007 then
		v1013 = Shared.Core.fmtMoney(v1007.total)
	else
		v1013 = v1007
	end

	local v1017 = v1013 or ""
	local v1018 = table.concat(t27, "  ·  ")

	if v1007 then
		items = v1007.items
	else
		items = v1007
	end

	show({
		title = v1016,
		total = v1017,
		sub = v1018,
		items = items or {},
		emptyText = v1007 and "Empty bag" or "Contents unknown: this bag dropped before the script was running."
	})
end
function Shared.Core.openBagViewer(p146)
	local Visible = Shared.Core.Viewer.frame.Visible

	if not Visible then
		if Visible then
			return Shared.Core.closeViewer()
		else
			Shared.State.viewPlayer = nil
			Shared.Core.viewerBag = p146
			Shared.Core.renderViewer()
		end

		return
	end

	Visible = Shared.Core.viewerBag == p146

	if Visible then
		return Shared.Core.closeViewer()
	else
		Shared.State.viewPlayer = nil
		Shared.Core.viewerBag = p146
		Shared.Core.renderViewer()
	end
end
function Shared.State.showPlayerWindow()
	local viewPlayer = Shared.State.viewPlayer

	if not viewPlayer then
		return
	end

	if not viewPlayer.player.Parent then
		Shared.State.viewPlayer = nil
		Shared.Core.Viewer.hide()

		return
	end

	local v1021 = Shared.State.playerSummary(viewPlayer.player, viewPlayer.mode)
	local s67 = "key"
	local raw = Shared.Core.LootState[viewPlayer.player]

	if raw then
		raw = Shared.Core.LootState[viewPlayer.player].raw
	end

	local v1024 = raw or ""
	local s68 = "|"
	local v1026 = viewPlayer.mode ~= "Carried"

	if not v1026 then
		v1164 = viewPlayer.player
		viewPlayer[s67] = v1024 .. s68 .. (v1026 or "") .. "|" .. tostring(v1164:GetAttribute("RRDirtyCash"))
		Shared.Core.Viewer.show(v1021)

		return
	end

	v1026 = Shared.State.playerList(viewPlayer.player, viewPlayer.mode).raw

	local player = viewPlayer.player

	viewPlayer[s67] = v1024 .. s68 .. (v1026 or "") .. "|" .. tostring(player:GetAttribute("RRDirtyCash"))
	Shared.Core.Viewer.show(v1021)
end
function Shared.State.openPlayerWindow(p147, p148)
	local viewPlayer = Shared.State.viewPlayer
	local Visible = Shared.Core.Viewer.frame.Visible
	local value111, value112

	if not Visible then
		if Visible then
			Shared.State.viewPlayer = nil

			return Shared.Core.Viewer.hide()
		else
			value111 = Shared.Core
			value112 = Shared.Core
			value111.viewerBag = nil
			value112.viewerKey = nil
			Shared.State.viewPlayer = {
				player = p147,
				mode = p148
			}
			Shared.State.showPlayerWindow()
		end

		return
	end

	if viewPlayer then
		Visible = viewPlayer.player == p147

		if not Visible then
			if Visible then
				Shared.State.viewPlayer = nil

				return Shared.Core.Viewer.hide()
			else
				value111 = Shared.Core
				value112 = Shared.Core
				value111.viewerBag = nil
				value112.viewerKey = nil
				Shared.State.viewPlayer = {
					player = p147,
					mode = p148
				}
				Shared.State.showPlayerWindow()
			end

			return
		end

		Visible = viewPlayer.mode == p148
	else
		Visible = viewPlayer
	end

	if Visible then
		Shared.State.viewPlayer = nil

		return Shared.Core.Viewer.hide()
	else
		value111 = Shared.Core
		value112 = Shared.Core
		value111.viewerBag = nil
		value112.viewerKey = nil
		Shared.State.viewPlayer = {
			player = p147,
			mode = p148
		}
		Shared.State.showPlayerWindow()
	end
end
function Shared.Core.Viewer.onClose()
	local value111 = Shared.Core
	local value112 = Shared.Core

	value111.viewerBag = nil
	value112.viewerKey = nil
	Shared.State.viewPlayer = nil
end

Shared.Core.InvPanel = Shared.Core.newItemPanel({
	name = "LiveInventory",
	anchor = Vector2.new(1, 0),
	position = UDim2.new(1, -12, 0, 150),
	maxRows = 3,
	heightShare = 0.3,
	phoneMax = 0.58,
	interactive = false,
	canDrag = function()
		return Shared.MenuState.Visible
	end
})

local value111 = Shared.Core
local value112 = Shared.Core
local value113 = Shared.Core

value111.invTarget = nil
value112.invKey = nil
value113.invSeenAt = 0

function Shared.Core.pickInvTarget()
	local value22 = Shared.lockedTarget

	if value22 then
		value22 = Shared.lockedTarget.Parent

		if value22 then
			value22 = v38(Shared.lockedTarget)
		end
	end

	if value22 then
		return Shared.lockedTarget
	end

	local Character = Shared.LocalPlayer.Character

	if Character then
		Character = Shared.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
	end

	local CamLock = Shared.Settings.CamLock
	local Head, v1041, v1042, v1043, v1044

	if not CamLock then
		v1186 = CamLock or Shared.Settings.SilentAimFOV
		v1187 = math.max(v1186, 160)
		v1188 = nil

		for _, cachedPlayer in ipairs(Shared.State.cachedPlayers) do
			if cachedPlayer ~= Shared.LocalPlayer then
				Head, v1041, v1042 = v38(cachedPlayer)

				if Head then
					Head = Head:FindFirstChild("Head")
				end

				if Head then
					v1043 = not Character or (v1042.Position - Character.Position).Magnitude <= Shared.Settings.MaxDistance
				else
					v1043 = Head
				end

				if v1043 then
					v1044 = Shared.value26(Head.Position)

					if v1044 < v1187 then
						v1188 = cachedPlayer
						v1187 = v1044
					end
				end
			end
		end

		return v1188
	end

	CamLock = Shared.Settings.CamLockFOV

	local SilentAimFOV = CamLock or Shared.Settings.SilentAimFOV
	local v1048 = math.max(SilentAimFOV, 160)
	local v1049 = nil

	for _, cachedPlayer in ipairs(Shared.State.cachedPlayers) do
		if cachedPlayer ~= Shared.LocalPlayer then
			Head, v1041, v1042 = v38(cachedPlayer)

			if Head then
				Head = Head:FindFirstChild("Head")
			end

			if Head then
				v1043 = not Character or (v1042.Position - Character.Position).Magnitude <= Shared.Settings.MaxDistance
			else
				v1043 = Head
			end

			if v1043 then
				v1044 = Shared.value26(Head.Position)

				if v1044 < v1048 then
					v1049 = cachedPlayer
					v1048 = v1044
				end
			end
		end
	end

	return v1049
end
function Shared.State.playerSummary(p149, p150, p151)
	local attribute = p149:GetAttribute("RRRole")
	local v1053 = attribute ~= "Criminal" and attribute ~= "Police" and "Citizen" or attribute
	local v1054 = string.format("<font color=\"#%s\">%s</font>", Shared.RoleColors[v1053]:ToHex(), p149.DisplayName)

	if p150 == "Carried" then
		local v1055 = Shared.Core.LootState[p149]
		local items

		if v1055 then
			items = v1055.items
		else
			items = v1055
		end

		local v1057 = items or {}
		local bagValue = v1055 and v1055.bagValue or 0
		local v1059 = Shared.Core.sumValue(v1057)
		local v1061 = tonumber(p149:GetAttribute("RRDirtyCash")) or 0
		local v1062 = "bag " .. Shared.Core.fmtMoney(bagValue)
		local v1063 = "gear " .. Shared.Core.fmtMoney(v1059 - bagValue)
		local t28 = {
			v1053,
			#v1057 .. " items",
			v1062,
			v1063
		}

		if not (v1061 > 0) then
			return {
				title = v1054 .. "  ·  CARRIED",
				total = Shared.Core.fmtMoney(v1059 + v1061),
				sub = table.concat(t28, "  ·  "),
				items = v1057,
				emptyText = "Carrying nothing"
			}
		end

		local v1064 = "cash " .. Shared.Core.fmtMoney(v1061)

		table.insert(t28, v1064)

		return {
			title = v1054 .. "  ·  CARRIED",
			total = Shared.Core.fmtMoney(v1059 + v1061),
			sub = table.concat(t28, "  ·  "),
			items = v1057,
			emptyText = "Carrying nothing"
		}
	else
		local v1065 = p151 or Shared.State.playerList(p149, p150)

		if p150 == "Trunk" then
			local t29 = { v1053, #v1065.items .. " in trunk" }
			local cargo = v1065.cargo
			local v1068 = type(cargo) == "string"

			if v1068 then
				v1068 = v1065.cargo ~= ""
			end

			if not v1068 then
				return {
					title = v1054 .. "  ·  TRUNK",
					total = Shared.Core.fmtMoney(v1065.value),
					sub = table.concat(t29, "  ·  "),
					items = v1065.items,
					emptyText = "Trunk is empty"
				}
			end

			local v1069 = "cargo " .. Shared.Core.cargoInfo(v1065.cargo)

			table.insert(t29, v1069)

			return {
				title = v1054 .. "  ·  TRUNK",
				total = Shared.Core.fmtMoney(v1065.value),
				sub = table.concat(t29, "  ·  "),
				items = v1065.items,
				emptyText = "Trunk is empty"
			}
		else
			local t30 = { v1053, #v1065.items .. " items in stash" }

			if not (v1065.cash > 0) then
				return {
					title = v1054 .. "  ·  STASH",
					total = Shared.Core.fmtMoney(v1065.value + v1065.cash),
					sub = table.concat(t30, "  ·  "),
					items = v1065.items,
					emptyText = "Stash is empty"
				}
			end

			local v1071 = "cash " .. Shared.Core.fmtMoney(v1065.cash)

			table.insert(t30, v1071)

			return {
				title = v1054 .. "  ·  STASH",
				total = Shared.Core.fmtMoney(v1065.value + v1065.cash),
				sub = table.concat(t30, "  ·  "),
				items = v1065.items,
				emptyText = "Stash is empty"
			}
		end
	end
end
function Shared.Core.refreshInvPanel()
	if not Shared.Settings.LiveInventory then
		if not Shared.Core.InvPanel.frame.Visible then
			v1214 = Shared.Core
			v1215 = Shared.Core
			v1214.invTarget = nil
			v1215.invKey = nil

			return
		end

		Shared.Core.InvPanel.hide()

		local value114 = Shared.Core
		local value115 = Shared.Core

		value114.invTarget = nil
		value115.invKey = nil

		return
	end

	local v1074 = Shared.Core.pickInvTarget()

	if v1074 then
		local value114 = Shared.Core
		local value115 = Shared.Core
		local now = os.clock()

		value114.invTarget = v1074
		value115.invSeenAt = now
	else
		local invTarget = Shared.Core.invTarget

		if invTarget then
			invTarget = os.clock() - Shared.Core.invSeenAt > 1.5 or not Shared.Core.invTarget.Parent
		end

		if invTarget then
			Shared.Core.invTarget = nil
		end
	end

	if Shared.Core.invTarget then
		local bagValue = Shared.Core.LootState[Shared.Core.invTarget]
		local invTarget = Shared.Core.invTarget
		local v1081 = tonumber(invTarget:GetAttribute("RRDirtyCash")) or 0
		local LivePanelMode = Shared.Settings.LivePanelMode
		local v1083 = LivePanelMode == "Stash" and true or LivePanelMode == "Trunk"
		local v1084

		if v1083 then
			v1084 = Shared.State.playerList(Shared.Core.invTarget, LivePanelMode)
		else
			v1084 = v1083
		end

		local v1085 = v1084 or nil
		local invTarget2 = Shared.Core.invTarget
		local v1087 = tostring(invTarget2)
		local s69 = "|"
		local tostring_ = tostring
		local raw

		if bagValue then
			raw = bagValue.raw
		else
			raw = bagValue
		end

		local v1091 = tostring_(raw)
		local v1092 = Shared.lockedTarget == Shared.Core.invTarget
		local v1093 = tostring(v1092)
		local Visible = Shared.MenuState.Visible
		local v1095 = v1093 .. "|" .. tostring(Visible) .. "|" .. LivePanelMode .. "|" .. (v1085 and (v1085.raw or "") or "")
		local value114 = Shared.Core
		local invKey = v1087 .. s69 .. v1091 .. "|" .. v1081 .. "|" .. v1095
		local v1098 = invKey == value114.invKey

		if v1098 then
			v1098 = Shared.Core.InvPanel.frame.Visible
		end

		if v1098 then
			return
		end

		Shared.Core.invKey = invKey

		if v1083 then
			local v1099 = Shared.State.playerSummary(Shared.Core.invTarget, LivePanelMode, v1085)

			v1099.footer = Shared.MenuState.Visible and "Drag the header to move this panel" or ""
			Shared.Core.InvPanel.show(v1099)

			return
		end

		local items

		if bagValue then
			items = bagValue.items
		else
			items = bagValue
		end

		local v1101 = items or {}

		if bagValue then
			bagValue = bagValue.bagValue
		end

		local v1102 = bagValue or 0
		local v1103 = Shared.Core.sumValue(v1101)
		local attribute = Shared.Core.invTarget:GetAttribute("RRRole")
		local v1105 = attribute ~= "Criminal" and attribute ~= "Police" and "Citizen" or attribute
		local t31 = {
			v1105,
			#v1101 .. " items",
			"bag " .. Shared.Core.fmtMoney(v1102),
			"gear " .. Shared.Core.fmtMoney(v1103 - v1102)
		}

		if not (v1081 > 0) then
			Shared.Core.InvPanel.show({
				title = string.format("<font color=\"#%s\">%s</font>%s", Shared.RoleColors[v1105]:ToHex(), Shared.Core.invTarget.DisplayName, Shared.lockedTarget == Shared.Core.invTarget and "  ·  LOCK" or false or ""),
				total = Shared.Core.fmtMoney(v1103 + v1081),
				sub = table.concat(t31, "  ·  "),
				items = v1101,
				emptyText = "Carrying nothing",
				footer = Shared.MenuState.Visible and "Drag the header to move this panel" or ""
			})

			return
		end

		local v1107 = "cash " .. Shared.Core.fmtMoney(v1081)

		table.insert(t31, v1107)
		Shared.Core.InvPanel.show({
			title = string.format("<font color=\"#%s\">%s</font>%s", Shared.RoleColors[v1105]:ToHex(), Shared.Core.invTarget.DisplayName, Shared.lockedTarget == Shared.Core.invTarget and "  ·  LOCK" or false or ""),
			total = Shared.Core.fmtMoney(v1103 + v1081),
			sub = table.concat(t31, "  ·  "),
			items = v1101,
			emptyText = "Carrying nothing",
			footer = Shared.MenuState.Visible and "Drag the header to move this panel" or ""
		})
	else
		if not Shared.Core.InvPanel.frame.Visible then
			Shared.Core.invKey = nil

			return
		end

		Shared.Core.InvPanel.hide()
		Shared.Core.invKey = nil
	end
end

Shared.Core.LootFolder = Instance.new("Folder")
Shared.Core.LootFolder.Name = "NexbyteLoot"
Shared.Core.mountGui(Shared.Core.LootFolder)
Shared.value45 = {}
Shared.State.lootArray = {}

function Shared.Core.trackLoot(p152, p153)
	if Shared.value45[p152] then
		return
	end

	local Parent = p152.Parent

	if Parent then
		Parent = p152.Parent.Name
	end

	if not p153 then
		local v1109 = p152.Name == "RRDroppedItem" or p152.Name == "RRPlacedItem"

		if v1109 then
			v1109 = p152:IsA("BasePart")
		end

		if v1109 then
			p153 = "item"
		else
			local v1110 = Parent == "RRDeathBags"

			if v1110 then
				v1110 = p152:IsA("BasePart")
			end

			if v1110 then
				p153 = "bag"
			else
				local v1111 = Parent == "RRCargo"

				if v1111 then
					v1111 = p152:IsA("Model")
				end

				p153 = v1111 and "cargo" or p153
			end
		end
	end

	if not p153 then
		return
	end

	local PrimaryPart

	if p152:IsA("Model") then
		PrimaryPart = p152.PrimaryPart or p152:FindFirstChildWhichIsA("BasePart", true)
	elseif p152:IsA("BasePart") then
		PrimaryPart = p152
	else
		PrimaryPart = p152:FindFirstAncestorWhichIsA("BasePart")
	end

	if not PrimaryPart then
		return
	end

	local v1113 = p153 == "bag"

	if not v1113 then
		Shared.value45[p152] = {
			kind = p153,
			adornee = PrimaryPart,
			isBag = v1113
		}
		v1259 = Shared.State.lootArray
		table.insert(v1259, p152)

		return
	end

	task.spawn(function()
		local n6 = 6330172

		for _ = 1, 50 do
			if not p152.Parent or (Shared.Core.BagInfo[p152] or Shared.Core.claimBag(p152)) then
				return
			end

			n6 = task.wait
			n6(0.1)
		end
	end)
	Shared.value45[p152] = {
		kind = p153,
		adornee = PrimaryPart,
		isBag = v1113
	}

	local lootArray = Shared.State.lootArray

	table.insert(lootArray, p152)
end
function Shared.State.buildLabel(p154, p155)
	local kind = p155.kind
	local adornee = p155.adornee
	local isBag = p155.isBag
	local v1120 = v803
	local value372 = Shared.value37

	if value372 then
		value372 = UDim2.fromOffset(220, isBag and 16 or 13)
	end

	local uDim29 = value372 or UDim2.fromOffset(240, isBag and 20 or 15)
	local vector3New = Vector3.new
	local n7 = 0
	local n8 = 1.3
	local n9 = 2.4

	if isBag then
		n8 = n9 or n8
	end

	local BillboardGui = v1120("BillboardGui", {
		Name = kind,
		Adornee = adornee,
		AlwaysOnTop = true,
		LightInfluence = 0,
		Size = uDim29,
		StudsOffsetWorldSpace = vector3New(n7, n8, 0),
		MaxDistance = Shared.Settings.LootDistance,
		Enabled = false,
		Parent = Shared.Core.LootFolder
	})
	local v1128 = v803
	local vector2 = Vector2.new(0.5, 0.5)
	local uDim210 = UDim2.fromScale(0.5, 0.5)
	local uDim211 = UDim2.fromScale(0, 1)
	local X = Enum.AutomaticSize.X
	local Background2 = Shared.Theme.Background
	local Text = Shared.Theme.Text
	local value373 = Shared.value37
	local TextLabel = v1128("TextLabel", {
		AnchorPoint = vector2,
		Position = uDim210,
		Size = uDim211,
		AutomaticSize = X,
		BackgroundColor3 = Background2,
		BackgroundTransparency = isBag and 0.15 or 0.4,
		BorderSizePixel = 0,
		Text = "",
		TextColor3 = Text,
		TextSize = value373 and (isBag and 9 or 8) or value373 or (isBag and 11 or 10),
		Font = Enum.Font.GothamBold,
		Parent = BillboardGui
	}, { Shared.Core.corner(Shared.value37 and 4 or 5), v803("UIPadding", {
			PaddingLeft = UDim.new(0, Shared.value37 and 4 or 5),
			PaddingRight = UDim.new(0, Shared.value37 and 4 or 5)
		}) })
	local UIStroke = v803("UIStroke", {
		Color = Color3.fromRGB(255, 213, 0),
		Thickness = isBag and 1.5 or 1,
		Transparency = isBag and 0 or 0.45,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		Parent = TextLabel
	})
	local TextButton

	if isBag then
		TextButton = v803("TextButton", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Text = "",
			Visible = Shared.MenuState.Visible,
			Parent = TextLabel
		})

		local function v1139()
			if not Shared.MenuState.Visible then
				return
			end

			Shared.Core.openBagViewer(p154)
		end

		TextButton.Activated:Connect(v1139)
	else
		TextButton = nil
	end

	local s70 = "Active"

	if isBag then
		isBag = Shared.MenuState.Visible
	end

	BillboardGui[s70] = isBag

	local CylinderHandleAdornment = nil

	if kind ~= "power" then
		p155.gui = BillboardGui
		p155.label = TextLabel
		p155.hit = TextButton
		p155.ring = CylinderHandleAdornment
		p155.outline = UIStroke
		v1290 = Shared.Settings.LootDistance
		p155.on = false
		p155.maxD = v1290
		p155.text = nil
		p155.shownColor = nil

		return
	end

	local v1142 = tonumber(p154:GetAttribute("Radius")) or 0

	if not (v1142 > 0) then
		p155.gui = BillboardGui
		p155.label = TextLabel
		p155.hit = TextButton
		p155.ring = CylinderHandleAdornment
		p155.outline = UIStroke
		v1290 = Shared.Settings.LootDistance
		p155.on = false
		p155.maxD = v1290
		p155.text = nil
		p155.shownColor = nil

		return
	end

	local v1143 = v803
	local v1144 = v1142 - 0.8

	CylinderHandleAdornment = v1143("CylinderHandleAdornment", {
		Adornee = adornee,
		Radius = v1142,
		InnerRadius = math.max(v1144, 0),
		Height = 0.3,
		CFrame = CFrame.new(0, -adornee.Size.Y / 2, 0) * CFrame.Angles(1.5707963267948966, 0, 0),
		Color3 = Color3.fromRGB(255, 200, 40),
		Transparency = 0.35,
		AlwaysOnTop = false,
		ZIndex = 1,
		Visible = false,
		Parent = Shared.Core.LootFolder
	})
	p155.gui = BillboardGui
	p155.label = TextLabel
	p155.hit = TextButton
	p155.ring = CylinderHandleAdornment
	p155.outline = UIStroke

	local LootDistance = Shared.Settings.LootDistance

	p155.on = false
	p155.maxD = LootDistance
	p155.text = nil
	p155.shownColor = nil
end

Shared.track(Shared.MenuState:GetPropertyChangedSignal("Visible"):Connect(function()
	Shared.MenuState.Active = Shared.MenuState.Visible

	local hit

	if not Shared.State.RadarFrame then
		for _, v in pairs(Shared.value45) do
			hit = v.hit

			if hit then
				hit = v.gui
			end

			if hit then
				v.hit.Visible = Shared.MenuState.Visible
				v.gui.Active = Shared.MenuState.Visible
			end
		end

		return
	end

	Shared.State.RadarFrame.Active = Shared.MenuState.Visible

	for _, v in pairs(Shared.value45) do
		hit = v.hit

		if hit then
			hit = v.gui
		end

		if hit then
			v.hit.Visible = Shared.MenuState.Visible
			v.gui.Active = Shared.MenuState.Visible
		end
	end
end))

function Shared.Core.untrackLoot(p156)
	local v1155 = Shared.value45[p156]

	if not v1155 then
		return
	end

	if v1155.gui then
		v1155.gui:Destroy()
	end

	if v1155.ring then
		v1155.ring:Destroy()
	end

	Shared.value45[p156] = nil

	local lootArray = Shared.State.lootArray

	for i = #lootArray, 1, -1 do
		if lootArray[i] == p156 then
			lootArray[i] = lootArray[#lootArray]
			lootArray[#lootArray] = nil

			return
		end
	end
end

local value97 = Shared.State

Temp.value30 = { "Deposit Box", 3 }
value97.SPOTS = {
	bank_gold = { "Bank Gold", 3 },
	lootobj_gold = { "Gold", 3 },
	bank_cash = { "Bank Cash", 3 },
	bank_cash_1 = { "Bank Cash", 3 },
	bank_cell = Temp.value30,
	safe = { "Safe", 3 },
	atm = { "ATM", 3 },
	weapon_case = { "Weapon Case", 3 },
	crate_jewelry = { "Jewelry Crate", 3 },
	jewelry_01 = { "Jewelry", 3 },
	jewelry_02 = { "Jewelry", 3 },
	jewelry_03 = { "Jewelry", 3 },
	earrings = { "Earrings", 3 },
	necklace = { "Necklaces", 3 },
	rings = { "Rings", 3 },
	watches = { "Watches", 3 },
	lootobj_picture = { "Painting", 3 },
	electronics_01 = { "Electronics", 2 },
	electronics_02 = { "Electronics", 2 },
	crate_carparts = { "Car Parts", 2 },
	shelving_carparts = { "Car Parts", 2 },
	equipment = { "Equipment", 2 },
	grenades = { "Grenades", 2 },
	ammo = { "Ammo", 2 },
	lootobj_antique = { "Antique", 2 },
	cash_register = { "Cashbox", 2 },
	table_statues = { "Statue", 2 },
	vase = { "Vase", 2 }
}
Shared.State.SPOT_MIN_TIER = {
	High = 3,
	["High + Mid"] = 2
}
Shared.State.TIER_COLORS = { Color3.fromRGB(200, 200, 200), Color3.fromRGB(80, 230, 120), Color3.fromRGB(255, 213, 0) }

local value98 = Shared.State

function Temp.value30()
	return Shared.Settings.SecurityESP
end

value98.LOOT_CAT = {
	item = function()
		local LootESP = Shared.Settings.LootESP

		if not LootESP then
			return LootESP
		end

		LootESP = Shared.Settings.LootDropped or Shared.Settings.LootPlaced

		return LootESP
	end,
	bag = function()
		local LootESP = Shared.Settings.LootESP

		if not LootESP then
			return LootESP
		end

		LootESP = Shared.Settings.LootBags

		return LootESP
	end,
	cargo = function()
		local LootESP = Shared.Settings.LootESP

		if not LootESP then
			return LootESP
		end

		LootESP = Shared.Settings.LootCargo

		return LootESP
	end,
	spot = function()
		return Shared.Settings.SpotESP
	end,
	power = Temp.value30,
	cam = function()
		return Shared.Settings.SecurityESP
	end,
	poi = function()
		return Shared.Settings.POIESP
	end
}

function Shared.State.distText(p157)
	if p157 < 50 then
		return math.floor(p157)
	elseif p157 < 300 then
		local v1159 = p157 / 5

		return math.floor(v1159) * 5
	else
		local v1160 = p157 / 10

		return math.floor(v1160) * 10
	end
end
function Shared.value46(p158, p159)
	if not Shared.State.LOOT_CAT[p159.kind]() then
		if not p159.on then
			return
		end

		p159.on = false
		p159.gui.Enabled = false

		if not p159.ring then
			return
		end

		p159.ring.Visible = false

		return
	end

	local CurrentCamera = workspace.CurrentCamera
	local adornee = p159.adornee
	local LootDistance = p159.kind == "poi" and 6000 or false or Shared.Settings.LootDistance
	local gui = p159.gui

	if gui then
		gui = p159.maxD ~= LootDistance
	end

	local gui2

	if gui then
		p159.maxD = LootDistance
		gui2 = p159.gui
		gui2.MaxDistance = LootDistance
	else
		gui2 = adornee
	end

	local Parent

	if CurrentCamera then
		if adornee then
			Parent = adornee.Parent

			if Parent then
				Parent = (adornee.Position - CurrentCamera.CFrame.Position).Magnitude > LootDistance + 200
			end
		else
			Parent = adornee
		end
	else
		Parent = CurrentCamera
	end

	if Parent then
		return
	end

	local LootESP = Shared.Settings.LootESP
	local v1168

	if p159.kind == "item" then
		local attribute = p158:GetAttribute("Item")
		local v1170 = tonumber(p158:GetAttribute("Count")) or 1
		local key = tostring(attribute) .. "*" .. v1170

		if key ~= p159.key then
			p159.key = key

			local s71 = "entry"
			local v1173

			if attribute then
				v1173 = Shared.Core.lootEntry(attribute, v1170)
			else
				v1173 = attribute
			end

			p159[s71] = v1173 or nil

			if p159.entry then
				local entry = p159.entry
				local s72 = "base"
				local name = entry.name
				local v1177

				if entry.count > 1 then
					v1177 = " ×" .. entry.count
				else
					v1177 = false
				end

				p159[s72] = name .. (v1177 or "") .. "  " .. Shared.Core.fmtMoney(entry.value)

				local s73 = "color"
				local rarityColor = Shared.Core.rarityColor
				local info = entry.info

				if info then
					info = entry.info.rarity
				end

				p159[s73] = rarityColor(info)
			end
		end

		if LootESP then
			v1168 = p159.entry ~= nil

			if v1168 then
				v1168 = p159.entry.value >= Shared.Settings.LootMinValue

				if v1168 then
					v1168 = p158.Name == "RRDroppedItem"

					if v1168 then
						v1168 = Shared.Settings.LootDropped
					end

					if not v1168 then
						v1168 = p158.Name == "RRPlacedItem"

						if v1168 then
							v1168 = Shared.Settings.LootPlaced
						end
					end
				end
			end
		else
			v1168 = LootESP
		end

		LootESP = attribute
	elseif p159.kind == "bag" then
		local v1181 = Shared.Core.BagInfo[p158]
		local v1182 = Shared.Core.bagKey(p158)

		if v1182 ~= p159.key then
			p159.key = v1182

			local v1183 = p158.GetAttribute(p158, "RROpenAt") ~= nil
			local s74 = "base"
			local s75 = "BAG  ·  "
			local v1189

			if v1181 then
				v1189 = v1181.owner .. "  ·  " .. Shared.Core.fmtMoney(v1181.total)
			else
				v1189 = v1181
			end

			p159[s74] = s75 .. (v1189 or "?") .. (v1183 and "  ·  opened" or v1183 or "")
			p159.color = Color3.fromRGB(255, 213, 0)
		end

		if LootESP then
			v1168 = Shared.Settings.LootBags

			if v1168 then
				v1168 = v1181 ~= nil
			end
		else
			v1168 = LootESP
		end
	elseif p159.kind == "cargo" then
		local attribute = p158:GetAttribute("Cargo") or p158.Name:gsub("^Cargo_", "")

		if p159.key ~= attribute then
			p159.key = attribute

			local v1190, v1191, v1192 = Shared.Core.cargoInfo(attribute)
			local s76 = "base"
			local s77 = "CARGO  ·  "

			if v1191 then
				v1191 = "  " .. Shared.Core.fmtMoney(v1191)
			end

			p159[s76] = s77 .. v1190 .. (v1191 or "")

			local s78 = "color"

			if v1192 then
				v1192 = Shared.Core.rarityColor(v1192)
			end

			p159[s78] = v1192 or Color3.fromRGB(255, 160, 60)
		end

		if LootESP then
			v1168 = Shared.Settings.LootCargo
		else
			v1168 = LootESP
		end
	else
		local base = nil
		local color310 = nil

		if p159.kind == "spot" then
			local attribute = p158:GetAttribute("Node")
			local v1197 = Shared.State.SPOTS[attribute]
			local v1198

			if v1197 then
				v1198 = v1197[2]
			else
				v1198 = v1197
			end

			local v1199 = v1198 or 0
			local v1200 = tonumber(p158:GetAttribute("RREmptyUntil"))

			if v1200 then
				local v1201 = v1200 - workspace:GetServerTimeNow()

				v1200 = math.ceil(v1201)
			end

			local v1202 = v1200 or 0
			local v1203 = v1202 <= 0

			v1168 = Shared.Settings.SpotESP

			if v1168 then
				v1168 = v1197 ~= nil

				if v1168 then
					v1168 = (Shared.State.SPOT_MIN_TIER[Shared.Settings.SpotTier] or 3) <= v1199

					if v1168 then
						v1168 = v1203 or not Shared.Settings.SpotReadyOnly
					end
				end
			end

			if v1168 then
				local v1204 = v1197[1]
				local s79 = "  ·  "
				local v1206 = v1203 and "READY" or v1203

				if not v1206 then
					local format = string.format
					local v1208 = v1202 / 60

					v1206 = format("%d:%02d", math.floor(v1208), v1202 % 60)
				end

				local v1209 = not v1203

				base = v1204 .. s79 .. v1206

				if v1209 then
					v1209 = Shared.Theme.SubText
				end

				color310 = v1209 or Shared.State.TIER_COLORS[v1199]
			end
		elseif p159.kind == "power" then
			local v1210 = p158:GetAttribute("RRAlarmOn") == true

			base = "POWER BOX" .. (v1210 and "  ·  ALARM ON" or "")

			if v1210 then
				v1210 = Color3.fromRGB(255, 70, 70)
			end

			color310 = v1210 or Color3.fromRGB(255, 200, 40)
			v1168 = Shared.Settings.SecurityESP
		elseif p159.kind == "cam" then
			local RRCamLamp = p158:FindFirstChild("RRCamLamp")

			if RRCamLamp then
				RRCamLamp = RRCamLamp.Transparency >= 1
			end

			local v1212 = not RRCamLamp

			base = v1212 and "CAMERA" or "CAMERA OFF"

			if v1212 then
				v1212 = Color3.fromRGB(255, 70, 70)
			end

			color310 = v1212 or Shared.Theme.SubText
			v1168 = Shared.Settings.SecurityESP
		elseif p159.kind == "poi" then
			base = p159.poiName or "?"

			if p159.poiCash then
				local v1213 = tonumber(p158:GetAttribute("RRVanCash")) or 0
				local v1216 = v1213 > 0

				if v1216 then
					v1216 = "  ·  " .. Shared.Core.fmtMoney(v1213)
				end

				base = base .. (v1216 or "")
			end

			color310 = Color3.fromRGB(120, 200, 255)
			v1168 = Shared.Settings.POIESP
		else
			v1168 = LootESP
		end

		if base then
			p159.base = base
		end

		if color310 then
			p159.color = color310
		end
	end

	local on = v1168 and true or false
	local v1217

	if on then
		v1217 = not p159.gui
	else
		v1217 = on
	end

	if v1217 then
		Shared.State.buildLabel(p158, p159)
	end

	if not p159.gui then
		return
	end

	if p159.on ~= on then
		p159.on = on
		p159.gui.Enabled = on

		if p159.ring then
			p159.ring.Visible = on
		end
	end

	local LootDistance2 = p159.kind == "poi" and 6000 or false or Shared.Settings.LootDistance

	if p159.maxD ~= LootDistance2 then
		p159.maxD = LootDistance2
		p159.gui.MaxDistance = LootDistance2
	end

	if on then
		on = p159.base
	end

	if not on then
		return
	end

	local base = p159.base
	local CurrentCamera2 = workspace.CurrentCamera
	local adornee2 = p159.adornee
	local Parent2

	if CurrentCamera2 then
		if adornee2 then
			Parent2 = adornee2.Parent
		else
			Parent2 = adornee2
		end
	else
		Parent2 = CurrentCamera2
	end

	if Parent2 then
		local Magnitude = (adornee2.Position - CurrentCamera2.CFrame.Position).Magnitude

		if LootDistance2 + 200 < Magnitude then
			return
		end

		base = base .. "  ·  " .. Shared.State.distText(Magnitude) .. "m"
	end

	if p159.text ~= base then
		p159.text = base
		p159.label.Text = base
	end

	local color = p159.color

	if color then
		color = p159.shownColor ~= p159.color
	end

	if not color then
		return
	end

	p159.shownColor = p159.color
	p159.label.TextColor3 = p159.color

	if not p159.outline then
		return
	end

	p159.outline.Color = p159.color
end

Shared.State.LOOT_PER_FRAME = 40

function Shared.value47()
	local n10 = 1
	local lootArray = Shared.State.lootArray
	local v1226 = #lootArray
	local v1227 = n10 < 0
	local v1228 = 1 - n10

	while true do
		v1228 = n10 + v1228

		local v1229 = v1228 <= v1226
		local v1230 = (v1227 and v1226 <= v1228 and true or not v1227 and v1229) and lootArray[v1228]

		if not v1230 then
			break
		end

		local v1231 = Shared.value45[v1230]

		if v1231 then
			if v1230.Parent and v1230:IsDescendantOf(workspace) then
				pcall(Shared.value46, v1230, v1231)
			else
				Shared.Core.untrackLoot(v1230)
			end
		end

		if v1228 % Shared.State.LOOT_PER_FRAME == 0 then
			task.wait()
		end
	end

	if not Shared.Gui.Parent then
		return
	end

	local Visible = Shared.Core.Viewer.frame.Visible

	if Visible then
		Visible = Shared.Core.viewerBag
	end

	if Visible then
		if Shared.Core.viewerBag.Parent then
			if Shared.Core.bagKey(Shared.Core.viewerBag) ~= Shared.Core.viewerKey then
				Shared.Core.renderViewer()
			end
		else
			Shared.Core.closeViewer()
		end
	end

	local viewPlayer = Shared.State.viewPlayer

	if not (Shared.Core.Viewer.frame.Visible and viewPlayer) then
		return
	end

	local raw = Shared.Core.LootState[viewPlayer.player]

	if raw then
		raw = Shared.Core.LootState[viewPlayer.player].raw
	end

	local v1235 = raw or ""
	local s80 = "|"
	local v1237 = viewPlayer.mode ~= "Carried"

	if v1237 then
		v1237 = Shared.State.playerList(viewPlayer.player, viewPlayer.mode).raw
	end

	if not v1237 then
		local player = viewPlayer.player

		v1237 = "" .. "|" .. tostring(player:GetAttribute("RRDirtyCash"))
	end

	if not (v1235 .. s80 .. v1237 ~= viewPlayer.key or not viewPlayer.player.Parent) then
		return
	end

	Shared.State.showPlayerWindow()
end
function Shared.Core.hookLootFolder(p160)
	if not (p160.Name == "RRDeathBags" or p160.Name == "RRCargo") then
		return
	end

	for _, child in ipairs(p160:GetChildren()) do
		Shared.Core.trackLoot(child)
	end

	Shared.track(p160.ChildAdded:Connect(Shared.Core.trackLoot))
end

for _, child in ipairs(workspace:GetChildren()) do
	pcall(Shared.Core.trackLoot, child)
	pcall(Shared.Core.hookLootFolder, child)
end

Shared.track(workspace.ChildAdded:Connect(function(child)
	pcall(Shared.Core.trackLoot, child)
	pcall(Shared.Core.hookLootFolder, child)
end));
(function()
	local CollectionService = game:GetService("CollectionService")
	local handlers = {
		RRTrader = function(p161)
			return "TRADER  ·  " .. Shared.Core.prettyId(p161:GetAttribute("Shop") or "shop")
		end,
		RRVault = function()
			return "VAULT"
		end,
		RRCargoVan = function()
			return "CARGO VAN"
		end,
		RRHeliTerminal = function()
			return "HELI TERMINAL"
		end,
		RRHoldingCell = function()
			return "HOLDING CELL"
		end
	}

	local function v1245(p162, p163)
		if p162 == "RRLootNode" then
			if Shared.State.SPOTS[p163:GetAttribute("Node")] then
				Shared.Core.trackLoot(p163, "spot")

				return
			else
				return
			end
		end

		if p162 == "RRAlarmBox" then
			Shared.Core.trackLoot(p163, "power")

			return
		end

		if p162 == "RRCamera" then
			Shared.Core.trackLoot(p163, "cam")

			return
		end

		if not handlers[p162] then
			return
		end

		Shared.Core.trackLoot(p163, "poi")

		local v1246 = Shared.value45[p163]

		if not v1246 then
			return
		end

		v1246.poiName = handlers[p162](p163)
		v1246.poiCash = p162 == "RRCargoVan"
	end

	for _, v in ipairs({
		"RRLootNode",
		"RRAlarmBox",
		"RRCamera",
		"RRTrader",
		"RRVault",
		"RRCargoVan",
		"RRHeliTerminal",
		"RRHoldingCell"
	}) do
		for _, v2 in ipairs(CollectionService.GetTagged(CollectionService, v)) do
			pcall(v1245, v, v2)
		end

		Shared.track(CollectionService.GetInstanceAddedSignal(CollectionService, v):Connect(function(p164)
			pcall(v1245, v, p164)
		end))
	end
end)()

function Shared.Core.nearestBag()
	local Character = Shared.LocalPlayer.Character

	if Character then
		Character = Shared.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
	end

	local v1252, Magnitude

	if not Character then
		v1407 = Character or Shared.Camera.CFrame.Position
		v1408 = nil
		v1409 = nil

		for k, v in pairs(Shared.value45) do
			v1252 = v.kind == "bag"

			if v1252 then
				v1252 = k.Parent

				if v1252 then
					v1252 = Shared.Core.BagInfo[k]
				end
			end

			if v1252 then
				Magnitude = (k.Position - v1407).Magnitude

				if not v1408 or Magnitude < v1408 then
					v1409 = k
					v1408 = Magnitude
				end
			end
		end

		return v1409
	end

	Character = Character.Position

	local Position = Character or Shared.Camera.CFrame.Position
	local v1257 = nil
	local v1258 = nil

	for k, v in pairs(Shared.value45) do
		v1252 = v.kind == "bag"

		if v1252 then
			v1252 = k.Parent

			if v1252 then
				v1252 = Shared.Core.BagInfo[k]
			end
		end

		if v1252 then
			Magnitude = (k.Position - Position).Magnitude

			if not v1257 or Magnitude < v1257 then
				v1258 = k
				v1257 = Magnitude
			end
		end
	end

	return v1258
end

task.spawn(function()
	while Shared.Gui.Parent do
		pcall(Shared.Core.pollInventories)
		pcall(Shared.value47)
		pcall(Shared.Core.refreshInvPanel)
		task.wait(0.25)
	end
end)

function Shared.State.setSetting(p165, p166)
	Shared.Settings[p165] = p166

	local v1261, v1262, v1263 = ipairs(Shared.State.ToggleRenderers[p165] or {})

	while true do
		local v1264

		v1263, v1264 = v1261(v1262, v1263)

		if not v1263 then
			break
		end

		v1264()
	end

	local v1265 = Shared.State.EXCLUSIVE[p165]

	if v1265 then
		if p166 then
			p166 = Shared.Settings[v1265]
		end
	else
		p166 = v1265
	end

	if p166 then
		Shared.State.setSetting(v1265, false)
	end

	if v1265 then
		v1265 = not Shared.Settings.SilentAim
	end

	if not v1265 then
		return
	end

	Shared.setAiming(false)
end

(function()
	local fc = {
		on = false,
		pos = Vector3.zero,
		yaw = 0,
		pitch = 0,
		stick = Vector2.zero,
		touchLook = Vector2.zero,
		ctxs = {},
		ctxWas = {}
	}

	Shared.State.FC = fc
	Shared.State.freecamWant = false

	local function v1267()
		local v1268 = nil

		local function v1269()
			local InputContexts = game:GetService("StarterPlayer").PlayerModule.InputContexts

			for _, v in ipairs({ "CharacterContext", "VehicleContext" }) do
				local v1273 = InputContexts:FindFirstChild(v)
				local isInputContext

				if v1273 then
					isInputContext = v1273:IsA("InputContext")
				else
					isInputContext = v1273
				end

				if isInputContext then
					local v1275 = v1268

					table.insert(v1275, v1273)
				end
			end
		end

		v1268 = {}
		pcall(v1269)

		return v1268
	end

	local Frame, Frame2

	if Shared.hasTouch then
		Frame = v803("Frame", {
			Name = "FreecamStick",
			Size = UDim2.fromOffset(130, 130),
			AnchorPoint = Vector2.new(0, 1),
			Position = UDim2.new(0, 40, 1, -40),
			BackgroundColor3 = Shared.Theme.Background,
			BackgroundTransparency = 0.45,
			Active = true,
			Visible = false,
			ZIndex = 15,
			Parent = Shared.Gui
		}, { v803("UICorner", {
				CornerRadius = UDim.new(1, 0)
			}), Shared.Core.stroke(Shared.Theme.Accent) })
		Frame2 = v803("Frame", {
			Size = UDim2.fromOffset(54, 54),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			BackgroundColor3 = Shared.Theme.Accent,
			BackgroundTransparency = 0.2,
			ZIndex = 16,
			Parent = Frame
		}, { v803("UICorner", {
				CornerRadius = UDim.new(1, 0)
			}) })
		v803("TextLabel", {
			Size = UDim2.new(1, 0, 0, 16),
			Position = UDim2.new(0, 0, 0, -20),
			BackgroundTransparency = 1,
			Text = "FREECAM  ·  drag screen to look",
			TextColor3 = Shared.Theme.Text,
			TextStrokeTransparency = 0.4,
			TextSize = 11,
			Font = Enum.Font.GothamBold,
			ZIndex = 16,
			Parent = Frame
		})

		local u1278 = nil

		Frame.InputBegan:Connect(function(input)
			local v1279

			if input.UserInputType == Enum.UserInputType.Touch then
				v1279 = not u1278
			else
				v1279 = false
			end

			if not v1279 then
				return
			end

			u1278 = input
		end)

		local u1280 = nil
		local u1281 = nil

		Shared.track(Shared.UserInputService.InputBegan:Connect(function(input, gameProcessed)
			local on = fc.on

			if on then
				on = not gameProcessed

				if on then
					on = input.UserInputType == Enum.UserInputType.Touch

					if on then
						if input == u1278 then
							on = false
						else
							on = not u1280
						end
					end
				end
			end

			if not on then
				return
			end

			local Position = input.Position

			u1280 = input
			u1281 = Position
		end))
		Shared.track(Shared.UserInputService.InputChanged:Connect(function(input)
			if input == u1278 then
				local AbsolutePosition = Frame.AbsolutePosition
				local v1285 = Frame.AbsoluteSize / 2
				local Vector2_ = Vector2
				local v1287 = AbsolutePosition + v1285
				local v1288 = Vector2_.new(input.Position.X, input.Position.Y) - v1287
				local v1289 = Frame.AbsoluteSize.X / 2

				if not (v1289 < v1288.Magnitude) then
					fc.stick = v1288 / v1289
					Frame2.Position = UDim2.new(0.5, v1288.X, 0.5, v1288.Y)

					return
				end

				v1288 = v1288.Unit * v1289
				fc.stick = v1288 / v1289
				Frame2.Position = UDim2.new(0.5, v1288.X, 0.5, v1288.Y)
			else
				if input ~= u1280 then
					return
				end

				local vector2 = Vector2.new(input.Position.X, input.Position.Y)

				fc.touchLook = fc.touchLook + (vector2 - Vector2.new(u1281.X, u1281.Y))

				local _ = input.Position
			end
		end))
		Shared.track(Shared.UserInputService.InputEnded:Connect(function(input)
			if input == u1278 then
				fc.stick = Vector2.zero
				Frame2.Position = UDim2.fromScale(0.5, 0.5)
			else
				local _ = input == u1280
			end
		end))
	else
		Frame = nil
		Frame2 = nil
	end

	function fc.take(p167)
		if not table.find(fc.ctxs, p167) then
			local ctxs = fc.ctxs

			table.insert(ctxs, p167)
			fc.ctxWas[p167] = p167.Enabled
			p167.Enabled = false
		end
	end

	local function v1294()
		local CurrentCamera = workspace.CurrentCamera
		local v1296, v1297 = CurrentCamera.CFrame:ToEulerAnglesYXZ()
		local v1298 = fc
		local v1299 = fc

		fc.pos = CurrentCamera.CFrame.Position
		v1298.pitch = v1296
		v1299.yaw = v1297

		local v1300 = fc
		local v1301 = fc
		local vector2 = Vector2.zero
		local vector22 = Vector2.zero

		v1300.stick = vector2
		v1301.touchLook = vector22

		local v1304 = fc
		local v1305 = fc
		local CameraType = CurrentCamera.CameraType
		local CameraSubject = CurrentCamera.CameraSubject

		v1304.camType = CameraType
		v1305.camSubject = CameraSubject

		local v1308 = fc

		fc.ctxs = {}
		v1308.ctxWas = {}
		fc.ctxCheck = 0

		local v1309, v1310, v1311 = ipairs(v1267())

		while true do
			local v1312

			v1311, v1312 = v1309(v1310, v1311)

			if not v1311 then
				break
			end

			fc.take(v1312)
		end

		Shared.setAiming(false)
		fc.on = true

		if not Frame then
			return
		end

		Frame.Visible = Shared.isTouch
	end
	local function exit()
		fc.on = false

		local ipairs_ = ipairs

		for _, ctx in ipairs_(fc.ctxs) do
			local enabled = fc.ctxWas[ctx]

			if enabled == nil then
				enabled = true
				ipairs_ = true
			else
				ipairs_ = enabled
			end

			local function v1318()
				ctx.Enabled = enabled
			end

			pcall(v1318)
		end

		local v1319 = fc

		fc.ctxs = {}
		v1319.ctxWas = {}

		if fc.mouseLocked then
			fc.mouseLocked = false
			Shared.UserInputService.MouseBehavior = Enum.MouseBehavior.Default
		end

		local CurrentCamera = workspace.CurrentCamera
		local Character = Shared.LocalPlayer.Character

		if Character then
			Character = Character:FindFirstChildOfClass("Humanoid")
		end

		local camSubject = fc.camSubject
		local v1323 = camSubject ~= nil

		if v1323 then
			v1323 = camSubject.Parent ~= nil

			if v1323 then
				local isHumanoid = camSubject:IsA("Humanoid")

				if isHumanoid then
					isHumanoid = camSubject ~= Character
				end

				v1323 = not isHumanoid
			end
		end

		local camType = fc.camType

		if not camType or camType == Enum.CameraType.Scriptable then
			camType = Enum.CameraType.Custom
		end

		CurrentCamera.CameraType = camType

		if v1323 then
			CurrentCamera.CameraSubject = camSubject
		elseif Character then
			CurrentCamera.CameraSubject = Character
		end

		local v1326 = fc

		fc.camType = nil
		v1326.camSubject = nil

		if not Frame then
			return
		end

		Frame.Visible = false
		fc.stick = Vector2.zero
		Frame2.Position = UDim2.fromScale(0.5, 0.5)
	end

	fc.exit = exit

	local W = Enum.KeyCode.W
	local t32 = { Vector3.new(0, 0, -1) }
	local Enum_ = Enum
	local t33 = { W, unpack_(t32) }
	local t34 = { Enum_.KeyCode.S, Vector3.new(0, 0, 1) }
	local A = Enum.KeyCode.A
	local t35 = { Vector3.new(-1, 0, 0) }
	local Enum_2 = Enum
	local t36 = {
		t33,
		t34,
		{ A, unpack_(t35) },
		{ Enum_2.KeyCode.D, Vector3.new(1, 0, 0) },
		{ Enum.KeyCode.Up, Vector3.new(0, 0, -1) },
		{ Enum.KeyCode.Down, Vector3.new(0, 0, 1) },
		{ Enum.KeyCode.Left, Vector3.new(-1, 0, 0) },
		{ Enum.KeyCode.Right, Vector3.new(1, 0, 0) }
	}

	local function v1336(p168)
		if not Shared.Settings.Freecam then
			Shared.State.freecamWant = false
		end

		if Shared.State.freecamWant ~= fc.on then
			if Shared.State.freecamWant then
				v1294()
			else
				exit()
			end
		end

		if not fc.on then
			return
		end

		local CurrentCamera = workspace.CurrentCamera
		local v1338 = fc

		v1338.ctxCheck = (fc.ctxCheck or 0) + p168

		local value4, s81, LockCurrentPosition, mouseDelta

		if not (fc.ctxCheck >= 1) then
			for _, ctx in ipairs(fc.ctxs) do
				if ctx.Enabled then
					fc.ctxWas[ctx] = true
					ctx.Enabled = false
				end
			end

			v1504 = Shared.UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)

			if v1504 ~= (fc.mouseLocked or false) then
				fc.mouseLocked = v1504
				value4 = Shared.UserInputService
				s81 = "MouseBehavior"

				if v1504 then
					LockCurrentPosition = Enum.MouseBehavior.LockCurrentPosition
				else
					LockCurrentPosition = v1504
				end

				value4[s81] = LockCurrentPosition or Enum.MouseBehavior.Default
			end

			if v1504 or Shared.UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter then
				mouseDelta = Shared.UserInputService:GetMouseDelta()
				fc.yaw = fc.yaw - mouseDelta.X * 0.0045
				fc.pitch = fc.pitch - mouseDelta.Y * 0.0045
			end

			fc.yaw = fc.yaw - fc.touchLook.X * 0.006
			fc.pitch = math.clamp(fc.pitch - fc.touchLook.Y * 0.006, -1.5, 1.5)
			fc.touchLook = Vector2.zero
			v1505 = CFrame.fromEulerAnglesYXZ(fc.pitch, fc.yaw, 0)
			v1506 = Vector3.zero
			v1507 = 0
			v1508 = Shared.UserInputService

			if not v1508.GetFocusedTextBox(v1508) then
				for _, v in ipairs(t36) do
					if Shared.UserInputService:IsKeyDown(v[1]) then
						v1506 = v1506 + v[2]
					end
				end

				if Shared.UserInputService:IsKeyDown(Enum.KeyCode.E) then
					v1507 = v1507 + 1
				end

				if Shared.UserInputService:IsKeyDown(Enum.KeyCode.Q) then
					v1507 = v1507 - 1
				end
			end

			v1510 = v1506 + Vector3.new(fc.stick.X, 0, fc.stick.Y)

			if v1510.Magnitude > 1 then
				v1510 = v1510.Unit
			end

			v1511 = Shared.Settings.FreecamSpeed * (Shared.UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) and 3 or 1)
			v1512 = fc
			v1513 = fc
			v1514 = v1505.VectorToWorldSpace
			v1512.pos = v1513.pos + (v1514(v1505, v1510) + Vector3.new(0, v1507, 0)) * v1511 * p168

			if CurrentCamera.CameraType == Enum.CameraType.Scriptable then
				CurrentCamera.CFrame = CFrame.new(fc.pos) * v1505
				CurrentCamera.Focus = CurrentCamera.CFrame

				return
			end

			CurrentCamera.CameraType = Enum.CameraType.Scriptable
			CurrentCamera.CFrame = CFrame.new(fc.pos) * v1505
			CurrentCamera.Focus = CurrentCamera.CFrame

			return
		end

		fc.ctxCheck = 0

		for _, v in ipairs(v1267()) do
			fc.take(v)
		end

		for _, ctx in ipairs(fc.ctxs) do
			if ctx.Enabled then
				fc.ctxWas[ctx] = true
				ctx.Enabled = false
			end
		end

		local v1351 = Shared.UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)

		if v1351 ~= (fc.mouseLocked or false) then
			fc.mouseLocked = v1351
			value4 = Shared.UserInputService
			s81 = "MouseBehavior"

			if v1351 then
				LockCurrentPosition = Enum.MouseBehavior.LockCurrentPosition
			else
				LockCurrentPosition = v1351
			end

			value4[s81] = LockCurrentPosition or Enum.MouseBehavior.Default
		end

		if v1351 or Shared.UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter then
			mouseDelta = Shared.UserInputService:GetMouseDelta()
			fc.yaw = fc.yaw - mouseDelta.X * 0.0045
			fc.pitch = fc.pitch - mouseDelta.Y * 0.0045
		end

		fc.yaw = fc.yaw - fc.touchLook.X * 0.006
		fc.pitch = math.clamp(fc.pitch - fc.touchLook.Y * 0.006, -1.5, 1.5)
		fc.touchLook = Vector2.zero

		local cFrame = CFrame.fromEulerAnglesYXZ(fc.pitch, fc.yaw, 0)
		local vector3 = Vector3.zero
		local n11 = 0
		local value42 = Shared.UserInputService

		if not value42.GetFocusedTextBox(value42) then
			for _, v in ipairs(t36) do
				if Shared.UserInputService:IsKeyDown(v[1]) then
					vector3 = vector3 + v[2]
				end
			end

			if Shared.UserInputService:IsKeyDown(Enum.KeyCode.E) then
				n11 = n11 + 1
			end

			if Shared.UserInputService:IsKeyDown(Enum.KeyCode.Q) then
				n11 = n11 - 1
			end
		end

		local v1358 = vector3 + Vector3.new(fc.stick.X, 0, fc.stick.Y)

		if v1358.Magnitude > 1 then
			v1358 = v1358.Unit
		end

		local v1359 = Shared.Settings.FreecamSpeed * (Shared.UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) and 3 or 1)
		local v1360 = fc
		local v1361 = fc
		local VectorToWorldSpace = cFrame.VectorToWorldSpace

		v1360.pos = v1361.pos + (VectorToWorldSpace(cFrame, v1358) + Vector3.new(0, n11, 0)) * v1359 * p168

		if CurrentCamera.CameraType == Enum.CameraType.Scriptable then
			CurrentCamera.CFrame = CFrame.new(fc.pos) * cFrame
			CurrentCamera.Focus = CurrentCamera.CFrame

			return
		end

		CurrentCamera.CameraType = Enum.CameraType.Scriptable
		CurrentCamera.CFrame = CFrame.new(fc.pos) * cFrame
		CurrentCamera.Focus = CurrentCamera.CFrame
	end

	Shared.RunService:BindToRenderStep("NexbyteFreecam", Enum.RenderPriority.Camera.Value + 20, function(p169)
		local v1363 = not pcall(v1336, p169)

		if v1363 then
			v1363 = fc.on
		end

		if not v1363 then
			return
		end

		Shared.Settings.Freecam = false
		pcall(exit)
	end)
	Shared.track(Shared.UserInputService.InputBegan:Connect(function(input, gameProcessed)
		local v1364 = not gameProcessed

		if v1364 then
			v1364 = not Shared.State.bindingKey

			if v1364 then
				v1364 = input.KeyCode.Name == Shared.Settings.FreecamKey
			end
		end

		if not (v1364 and Shared.Settings.Freecam) then
			return
		end

		Shared.State.freecamWant = not Shared.State.freecamWant
	end))
end)()
Shared.track(Shared.UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed or Shared.State.bindingKey then
		return
	end

	if not Shared.Settings.CarFly then
		return
	end

	if Shared.UserInputService:GetFocusedTextBox() then
		return
	end

	local function v1365()
		return Enum.KeyCode[Shared.Settings.CarFlyKey]
	end

	local ok, result = pcall(v1365)

	if ok then
		if result then
			result = input.KeyCode == result
		end
	else
		result = ok
	end

	if not result then
		return
	end

	Shared.State.toggleCarFly()
end))

local function v1368()
	local Character = Shared.LocalPlayer.Character

	if Character then
		Character = Character:FindFirstChildOfClass("Humanoid")
	end

	if not Character then
		return
	end

	Shared.track(Character:GetPropertyChangedSignal("SeatPart"):Connect(function()
		local carFlying = Shared.State.carFlying

		if carFlying then
			carFlying = not Character.SeatPart
		end

		if not carFlying then
			return
		end

		Shared.State.stopCarFly()
	end))
end

v1368()
Shared.track(Shared.LocalPlayer.CharacterAdded:Connect(function(character)
	character:WaitForChild("Humanoid")
	task.wait(0.5)
	v1368()

	if not Shared.State.carFlying then
		return
	end

	Shared.State.stopCarFly()
end));
(function()
	Shared.State.RADAR_SIZE = 170

	local RADAR_SIZE = Shared.State.RADAR_SIZE
	local v1372 = v803
	local uDim29 = UDim2.fromOffset(RADAR_SIZE, RADAR_SIZE)
	local value372 = Shared.value37

	if value372 then
		value372 = UDim2.fromOffset(80, 60)
	end

	local Frame = v1372("Frame", {
		Name = "Radar",
		Size = uDim29,
		Position = value372 or UDim2.new(0, 16, 1, -(RADAR_SIZE + 120)),
		BackgroundColor3 = Shared.Theme.Background,
		BackgroundTransparency = 0.2,
		BorderSizePixel = 0,
		Active = true,
		Visible = false,
		ZIndex = 5,
		Parent = Shared.Gui
	}, { v803("UICorner", {
			CornerRadius = UDim.new(1, 0)
		}), Shared.Core.stroke() })
	local UIScale = v803("UIScale", {
		Parent = Frame
	});

	(function(p170, p171)
		v803("Frame", {
			Size = UDim2.fromScale(p170, p170),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			BackgroundTransparency = 1,
			ZIndex = 5,
			Parent = Frame
		}, { v803("UICorner", {
				CornerRadius = UDim.new(1, 0)
			}), v803("UIStroke", {
				Color = Shared.Theme.Stroke,
				Transparency = p171
			}) })
	end)(0.5, 0.3)

	for _, v in ipairs({ true, false }) do
		local v1379 = v803
		local s82 = "Frame"
		local s83 = "Size"

		if v then
			local uDim210 = UDim2.new(1, -10, 0, 1)
		end

		v1379(s82, {
			[s83] = v or UDim2.new(0, 1, 1, -10),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			BackgroundColor3 = Shared.Theme.Stroke,
			BackgroundTransparency = 0.4,
			BorderSizePixel = 0,
			ZIndex = 5,
			Parent = Frame
		})
	end

	v803("TextLabel", {
		Size = UDim2.fromOffset(14, 14),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		BackgroundTransparency = 1,
		Text = "▲",
		TextColor3 = Color3.new(1, 1, 1),
		TextSize = 12,
		Font = Enum.Font.GothamBold,
		ZIndex = 8,
		Parent = Frame
	})

	local TextLabel = v803("TextLabel", {
		Size = UDim2.new(1, 0, 0, 14),
		Position = UDim2.new(0, 0, 1, -18),
		BackgroundTransparency = 1,
		Text = "",
		TextColor3 = Shared.Theme.SubText,
		TextSize = 10,
		Font = Enum.Font.GothamMedium,
		ZIndex = 8,
		Parent = Frame
	})
	local t37 = {}

	local function v1385(p172)
		local v1386 = t37[p172]

		if v1386 then
			return v1386
		end

		local Frame2 = v803("Frame", {
			Size = UDim2.fromOffset(7, 7),
			AnchorPoint = Vector2.new(0.5, 0.5),
			BorderSizePixel = 0,
			Visible = false,
			ZIndex = 7,
			Parent = Frame
		}, { v803("UICorner", {
				CornerRadius = UDim.new(1, 0)
			}) })

		v1386 = {
			f = Frame2,
			s = v803("UIStroke", {
				Color = Color3.new(0, 0, 0),
				Thickness = 1,
				Transparency = 0.3,
				Parent = Frame2
			})
		}
		t37[p172] = v1386

		return v1386
	end

	Shared.track(Shared.Players.PlayerRemoving:Connect(function(player)
		local v1388 = t37[player]

		if not v1388 then
			return
		end

		v1388.f:Destroy()
		t37[player] = nil
	end))

	local function v1389(p173, p174, p175, p176, p177, p178)
		if p173.vis ~= p174 then
			p173.vis = p174
			p173.f.Visible = p174
		end

		if not p174 then
			return
		end

		if p173.pos ~= p175 then
			p173.pos = p175
			p173.f.Position = p175
		end

		if p173.color ~= p176 then
			p173.color = p176
			p173.f.BackgroundColor3 = p176
		end

		if p173.big ~= p177 then
			p173.big = p177

			local f = p173.f
			local s84 = "Size"
			local uDim210

			if p177 then
				uDim210 = UDim2.fromOffset(11, 11)
			else
				uDim210 = p177
			end

			f[s84] = uDim210 or UDim2.fromOffset(7, 7)

			local s = p173.s
			local s85 = "Color"
			local color310

			if p177 then
				color310 = Color3.new(1, 1, 1)
			else
				color310 = p177
			end

			s[s85] = color310 or Color3.new(0, 0, 0)
			p173.s.Thickness = p177 and 2 or 1
		end

		if p173.faded == p178 then
			return
		end

		p173.faded = p178
		p173.f.BackgroundTransparency = p178 and 0.55 or 0
	end

	local t38 = {
		Criminal = "RadarCriminals",
		Police = "RadarPolice",
		Citizen = "RadarCitizens"
	}
	local u1397 = false

	function Shared.State.refitRadar()
		u1397 = false
	end

	local function v1398()
		if not Shared.Settings.Radar then
			if not u1397 then
				return
			end

			u1397 = false
			Frame.Visible = false

			return
		end

		if not u1397 then
			u1397 = true
			Frame.Visible = true

			local value125 = Shared.hasTouch

			if value125 then
				value125 = Shared.isTouch
			end

			if value125 then
				local v1400 = UIScale
				local v1401 = Shared.Camera.ViewportSize.Y * 0.3 / RADAR_SIZE
				local v1402 = math.min(v1401, 0.7) * Shared.State.PHONE_SHRINK

				v1400.Scale = math.clamp(v1402, 0.4, 1)
			else
				UIScale.Scale = 0.9
			end
		end

		local CurrentCamera = workspace.CurrentCamera
		local Character = Shared.LocalPlayer.Character

		if Character then
			Character = Shared.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
		end

		local FC = Shared.State.FC

		if FC then
			FC = Shared.State.FC.on
		end

		local v1406 = FC or not Character

		if v1406 then
			v1406 = CurrentCamera.CFrame.Position
		end

		local Position = v1406 or Character.Position
		local LookVector = CurrentCamera.CFrame.LookVector
		local vector3 = Vector3.new(LookVector.X, 0, LookVector.Z)
		local Unit

		if vector3.Magnitude > 0.001 then
			Unit = vector3.Unit
		else
			Unit = false
		end

		local vector32 = Unit or Vector3.new(0, 0, -1)
		local vector33 = Vector3.new(-vector32.Z, 0, vector32.X)
		local RadarRange = Shared.Settings.RadarRange
		local v1414 = RADAR_SIZE / 2 - 6
		local text = math.floor(RadarRange) .. "m"
		local v1416, attribute, v1418, v1419, v1420, v1421, v1422, v1423, v1424, v1425, v1426, v1427, v1428, uDim2New5, v1430, v1431, v1432

		if TextLabel.Text == text then
			for _, cachedPlayer in ipairs(Shared.State.cachedPlayers) do
				if cachedPlayer ~= Shared.LocalPlayer then
					v1416 = v1385(cachedPlayer)
					attribute = cachedPlayer:GetAttribute("RRRole")
					v1418 = attribute ~= "Criminal" and attribute ~= "Police" and "Citizen" or attribute
					v1419, v1420, v1421 = v38(cachedPlayer)

					if v1421 then
						v1422 = Shared.Settings[t38[v1418]]
					else
						v1422 = v1421
					end

					if v1422 then
						v1423 = v1421.Position - Position
						v1424 = v1423.Dot(v1423, vector33)
						v1425 = -v1423:Dot(vector32)
						v1426 = Vector2.new(v1424, v1425) / RadarRange * v1414
						v1427 = v1414 < v1426.Magnitude

						if v1427 then
							v1426 = v1426.Unit * v1414
						end

						v1428 = v1389
						uDim2New5 = UDim2.new
						v1430 = v1426.X + 0.5
						v1431 = math.floor(v1430)
						v1432 = v1426.Y + 0.5
						v1428(v1416, true, uDim2New5(0.5, v1431, 0.5, (math.floor(v1432))), Shared.RoleColors[v1418], cachedPlayer == Shared.lockedTarget, v1427)
					else
						v1389(v1416, false)
					end
				end
			end

			return
		end

		TextLabel.Text = text

		for _, cachedPlayer in ipairs(Shared.State.cachedPlayers) do
			if cachedPlayer ~= Shared.LocalPlayer then
				v1416 = v1385(cachedPlayer)
				attribute = cachedPlayer:GetAttribute("RRRole")
				v1418 = attribute ~= "Criminal" and attribute ~= "Police" and "Citizen" or attribute
				v1419, v1420, v1421 = v38(cachedPlayer)

				if v1421 then
					v1422 = Shared.Settings[t38[v1418]]
				else
					v1422 = v1421
				end

				if v1422 then
					v1423 = v1421.Position - Position
					v1424 = v1423.Dot(v1423, vector33)
					v1425 = -v1423:Dot(vector32)
					v1426 = Vector2.new(v1424, v1425) / RadarRange * v1414
					v1427 = v1414 < v1426.Magnitude

					if v1427 then
						v1426 = v1426.Unit * v1414
					end

					v1428 = v1389
					uDim2New5 = UDim2.new
					v1430 = v1426.X + 0.5
					v1431 = math.floor(v1430)
					v1432 = v1426.Y + 0.5
					v1428(v1416, true, uDim2New5(0.5, v1431, 0.5, (math.floor(v1432))), Shared.RoleColors[v1418], cachedPlayer == Shared.lockedTarget, v1427)
				else
					v1389(v1416, false)
				end
			end
		end
	end

	local n12 = 1
	local value104 = Shared.track

	value104(Shared.RunService.RenderStepped:Connect(function(dt)
		n12 = n12 + dt

		local v1439 = n12 < 0.033333333333333

		if not v1439 then
			if not v1439 then
				pcall(v1398)
			end

			return
		end

		v1439 = u1397 or not Shared.Settings.Radar

		if not v1439 then
			pcall(v1398)
		end
	end))

	local u1440 = value104
	local u1441 = nil
	local u1442 = nil

	Frame.InputBegan:Connect(function(input)
		local v1443 = Shared.Core.isPress(input)

		if v1443 then
			v1443 = not u1440

			if v1443 then
				v1443 = Shared.MenuState.Visible
			end
		end

		if not v1443 then
			return
		end

		local Position = input.Position
		local Position2 = Frame.Position

		u1440 = input
		u1441 = Position
		u1442 = Position2
	end)
	Shared.track(Shared.UserInputService.InputChanged:Connect(function(input)
		if not Shared.Core.isMoveOf(input, u1440) then
			return
		end

		local v1446 = input.Position - u1441

		Frame.Position = UDim2.new(u1442.X.Scale, u1442.X.Offset + v1446.X, u1442.Y.Scale, u1442.Y.Offset + v1446.Y)
	end))
	Shared.track(Shared.UserInputService.InputEnded:Connect(function(input)
		Shared.Core.isReleaseOf(input, u1440)
	end))
	Shared.State.RadarFrame = Frame
end)()
Shared.State.Holds = {}

function Shared.State.hold(p179, p180, p181)
	local v1447 = Shared.State.Holds[p180]

	if not v1447 then
		local t39 = {
			props = {}
		}

		Shared.State.Holds[p180] = t39
		t39.conn = p180.Changed:Connect(function(p182)
			local v1449 = t39.props[p182]
			local v1450

			if v1449 then
				v1450 = v1449.n > 0
			else
				v1450 = v1449
			end

			if not v1450 then
				return
			end

			local function v1451()
				return p180[p182]
			end

			local ok, orig = pcall(v1451)

			if ok then
				ok = orig ~= v1449.value
			end

			if not ok then
				return
			end

			v1449.orig = orig

			local function v1454()
				p180[p182] = v1449.value
			end

			pcall(v1454)
		end)
		v1447 = t39
	end

	for k, v in pairs(p181) do
		local ok, result = pcall(function()
			return p180[k]
		end)

		if ok then
			local v1459 = v1447.props[k]

			if not v1459 or v1459.n == 0 then
				v1459 = {
					orig = result,
					owners = {},
					n = 0
				}
				v1447.props[k] = v1459
			end

			if not v1459.owners[p179] then
				v1459.owners[p179] = true
				v1459.n = v1459.n + 1
			end

			v1459.value = v

			if result ~= v then
				pcall(function()
					p180[k] = v
				end)
			end
		end
	end
end
function Shared.State.release(p183)
	for k, hold in pairs(Shared.State.Holds) do
		local v1462, v1463, v1464 = pairs(hold.props)
		local n13 = 0

		while true do
			local v1466

			v1464, v1466 = v1462(v1463, v1464)

			if not v1464 then
				break
			end

			if v1466.owners[p183] then
				v1466.owners[p183] = nil
				v1466.n = v1466.n - 1

				if v1466.n == 0 then
					pcall(function()
						k[v1464] = v1466.orig
					end)
				end
			end

			if v1466.n > 0 then
				n13 = n13 + 1
			end
		end

		if n13 == 0 then
			hold.conn:Disconnect()
			Shared.State.Holds[k] = nil
		end
	end
end

(function()
	local map = {
		dots = {},
		conn = nil,
		running = false,
		espSaved = nil
	}

	Shared.State.MAP = map

	local t40 = {
		"ESP",
		"Names",
		"TrunkCargo",
		"LootESP",
		"BagValueESP",
		"SpotESP",
		"SecurityESP",
		"POIESP"
	}
	local n14 = 6144
	local v1470 = 2048 - -2048
	local v1471 = Shared.hasTouch and 14 or 10

	local function v1472()
		local PlayerGui = Shared.LocalPlayer:FindFirstChild("PlayerGui")

		if not PlayerGui then
			return nil
		end

		local RRCityMap = PlayerGui:FindFirstChild("RRCityMap")

		if RRCityMap then
			local Survey = RRCityMap:FindFirstChild("Survey", true)
			local isImageLabel

			if Survey then
				isImageLabel = Survey:IsA("ImageLabel")
			else
				isImageLabel = Survey
			end

			if isImageLabel then
				return Survey
			end
		end

		local RRCityMinimap = PlayerGui:FindFirstChild("RRCityMinimap")

		if RRCityMinimap then
			RRCityMinimap = RRCityMinimap:FindFirstChild("OpenCityMap")
		end

		if not RRCityMinimap then
			return RRCityMinimap
		end

		RRCityMinimap = RRCityMinimap:FindFirstChild("Survey")

		return RRCityMinimap
	end
	local function createFrame(p184)
		local Frame = Instance.new("Frame")

		Frame.Name = "NexbyteMapDot"
		Frame.Size = UDim2.fromOffset(v1471, v1471)
		Frame.AnchorPoint = Vector2.new(0.5, 0.5)

		local value8 = Shared.RoleColors
		local attribute = p184:GetAttribute("RRRole")

		Frame.BackgroundColor3 = value8[attribute ~= "Criminal" and attribute ~= "Police" and "Citizen" or attribute] or Color3.new(1, 1, 1)
		Frame.BorderSizePixel = 0
		Frame.ZIndex = 10

		local UICorner = Instance.new("UICorner")

		UICorner.CornerRadius = UDim.new(1, 0)
		UICorner.Parent = Frame

		local UIStroke = Instance.new("UIStroke")

		UIStroke.Color = Color3.new(0, 0, 0)
		UIStroke.Thickness = 1.5
		UIStroke.Transparency = 0.3
		UIStroke.Parent = Frame
		map.dots[p184] = Frame

		return Frame
	end
	local function v1484()
		local v1485 = v1472()

		if v1485 then
			local v1486, v1487, v1488 = ipairs(Shared.State.cachedPlayers)

			while true do
				local v1489

				v1488, v1489 = v1486(v1487, v1488)

				if not v1488 then
					break
				end

				if v1489 ~= Shared.LocalPlayer then
					local Character = v1489.Character

					if Character then
						Character = Character:FindFirstChild("HumanoidRootPart")
					end

					local v1491 = map.dots[v1489]

					if Character then
						local v1492 = v1491 or createFrame(v1489)
						local Position = Character.Position
						local v1494 = (Position.X - -3072) / n14
						local v1495 = (Position.Z - -2048) / v1470

						v1492.Position = UDim2.fromScale(v1494, v1495)

						local value8 = Shared.RoleColors
						local attribute = v1489:GetAttribute("RRRole")

						v1492.BackgroundColor3 = value8[not (attribute == "Criminal" and true or attribute == "Police") and "Citizen" or attribute] or Color3.new(1, 1, 1)
						v1492.Parent = v1485
						v1492.Visible = true
					elseif v1491 then
						v1491.Visible = false
					end
				end
			end

			for k, dot in pairs(map.dots) do
				if not k.Parent then
					dot:Destroy()
					map.dots[k] = nil
				end
			end
		end
	end
	local function v1500()
		if map.running then
			return
		end

		map.running = true
		map.espSaved = {}

		for _, v in ipairs(t40) do
			if Shared.Settings[v] then
				map.espSaved[v] = true
				Shared.State.setSetting(v, false)
			end
		end

		task.spawn(function()
			while true do
				local running = map.running

				if running then
					running = Shared.Gui.Parent
				end

				if not running then
					return
				end

				pcall(v1484)
				task.wait(0.15)
			end
		end)
	end
	local function v1509()
		map.running = false

		local v1515, v1516, v1517 = pairs(map.dots)

		while true do
			local v1518

			v1517, v1518 = v1515(v1516, v1517)

			if not v1517 then
				break
			end

			v1518.Visible = false
		end

		if not map.espSaved then
			return
		end

		for _, v in ipairs(t40) do
			local v1519 = map.espSaved[v]

			if v1519 then
				v1519 = not Shared.Settings[v]
			end

			if v1519 then
				Shared.State.setSetting(v, true)
			end
		end

		map.espSaved = nil
	end

	Shared.track(Shared.LocalPlayer:GetAttributeChangedSignal("RRCityMapOpen"):Connect(function()
		if Shared.LocalPlayer:GetAttribute("RRCityMapOpen") then
			v1500()
		else
			v1509()
		end
	end))

	if Shared.LocalPlayer:GetAttribute("RRCityMapOpen") then
		v1500()
	end

	function map.disable()
		v1509()

		for _, dot in pairs(map.dots) do
			dot:Destroy()
		end

		map.dots = {}
	end
end)();
(function()
	local fovc = {
		on = false,
		prev = nil
	}

	Shared.State.FOVC = fovc

	function fovc.disable()
		fovc.on = false

		local CurrentCamera = workspace.CurrentCamera
		local prev

		if CurrentCamera then
			prev = fovc.prev
		else
			prev = CurrentCamera
		end

		if not prev then
			fovc.prev = nil

			return
		end

		local function v1520()
			CurrentCamera.FieldOfView = fovc.prev
		end

		pcall(v1520)
		fovc.prev = nil
	end

	local function v1521()
		if Shared.Settings.CameraFOVEnabled then
			local v1522

			if fovc.on then
				v1696 = workspace.CurrentCamera

				if v1696 then
					v1522 = v1696.FieldOfView ~= Shared.Settings.CameraFOV
				else
					v1522 = v1696
				end

				if v1522 then
					v1696.FieldOfView = Shared.Settings.CameraFOV

					return
				else
					return
				end
			end

			fovc.on = true

			local CurrentCamera = workspace.CurrentCamera
			local v1523

			if CurrentCamera then
				v1523 = not fovc.prev
			else
				v1523 = CurrentCamera
			end

			if not v1523 then
				v1696 = workspace.CurrentCamera

				if v1696 then
					v1522 = v1696.FieldOfView ~= Shared.Settings.CameraFOV
				else
					v1522 = v1696
				end

				if v1522 then
					v1696.FieldOfView = Shared.Settings.CameraFOV

					return
				else
					return
				end
			end

			fovc.prev = CurrentCamera.FieldOfView

			local CurrentCamera2 = workspace.CurrentCamera

			if CurrentCamera2 then
				v1522 = CurrentCamera2.FieldOfView ~= Shared.Settings.CameraFOV
			else
				v1522 = CurrentCamera2
			end

			if v1522 then
				CurrentCamera2.FieldOfView = Shared.Settings.CameraFOV

				return
			else
				return
			end
		end

		if not fovc.on then
			return
		end

		fovc.on = false

		local CurrentCamera = workspace.CurrentCamera
		local prev

		if CurrentCamera then
			prev = fovc.prev
		else
			prev = CurrentCamera
		end

		if prev then
			local function v1525()
				CurrentCamera.FieldOfView = fovc.prev
			end

			pcall(v1525)
		end

		fovc.prev = nil
	end

	Shared.track(Shared.RunService.RenderStepped:Connect(v1521))
end)();
(function()
	local Lighting = game:GetService("Lighting")
	local fb = {
		on = false
	}

	Shared.State.FB = fb

	local color310 = Color3.fromRGB(150, 150, 150)
	local t41 = {
		Brightness = 2,
		ClockTime = 14,
		FogStart = 0,
		FogEnd = 100000,
		GlobalShadows = false,
		Ambient = color310,
		OutdoorAmbient = color310
	}
	local t42 = {
		Density = 0,
		Haze = 0,
		Glare = 0
	}

	local function v1531()
		fb.on = true
		Shared.State.hold("FB", Lighting, t41)

		local Atmosphere = Lighting:FindFirstChildOfClass("Atmosphere")

		if not Atmosphere then
			return
		end

		Shared.State.hold("FB", Atmosphere, t42)
	end
	local function disable()
		fb.on = false
		Shared.State.release("FB")
	end

	fb.disable = disable
	task.spawn(function()
		while Shared.Gui.Parent do
			if Shared.Settings.Fullbright ~= fb.on then
				local pcall_ = pcall
				local Fullbright = Shared.Settings.Fullbright

				if Fullbright then
					Fullbright = v1531
				end

				pcall_(Fullbright or disable)
			end

			task.wait(0.2)
		end
	end)
end)();
(function()
	local t43 = {
		value1 = game:GetService("Lighting"),
		value2 = UserSettings():GetService("UserGameSettings"),
		value3 = {
			on = false,
			conns = {},
			fxOff = {},
			run = 0
		}
	}

	Shared.State.BP = t43.value3
	t43.value4 = Enum.SavedQualitySetting.QualityLevel1
	t43.value5 = {
		ParticleEmitter = true,
		Trail = true,
		Beam = true,
		Smoke = true,
		Fire = true,
		Sparkles = true
	}

	local value6 = {
		BloomEffect = {
			Enabled = false
		},
		SunRaysEffect = {
			Enabled = false
		},
		DepthOfFieldEffect = {
			Enabled = false
		},
		BlurEffect = {
			Size = 0
		}
	}

	t43.value6 = value6

	function t43.value7(p185, p186)
		Shared.State.hold("BP", p185, p186)
	end
	function t43.value8(p187)
		local Enabled = t43.value5[p187.ClassName]

		if Enabled then
			Enabled = p187.Enabled

			if Enabled then
				Enabled = not t43.value3.fxOff[p187]
			end
		end

		if not Enabled then
			return
		end

		p187.Enabled = false

		local connection = nil

		connection = p187:GetPropertyChangedSignal("Enabled"):Connect(function()
			if not p187.Enabled then
				return
			end

			t43.value3.fxOff[p187] = nil
			connection:Disconnect()
		end)
		t43.value3.fxOff[p187] = connection
	end
	function t43.value9()
		t43.value3.on = true
		t43.value3.run = t43.value3.run + 1

		local run = t43.value3.run

		local function v1541()
			local SavedQualityLevel = t43.value2.SavedQualityLevel
			local BoostPrevQuality = Shared.Settings.BoostPrevQuality
			local prevQuality = nil
			local v1545 = false
			local v1546 = SavedQualityLevel == t43.value4

			if v1546 then
				v1546 = BoostPrevQuality ~= ""
			end

			if v1546 then
				v1545, prevQuality = pcall(function()
					return Enum.SavedQualitySetting[BoostPrevQuality]
				end)
			end

			if v1545 and prevQuality then
				t43.value3.prevQuality = prevQuality
			else
				t43.value3.prevQuality = SavedQualityLevel
			end

			Shared.Settings.BoostPrevQuality = t43.value3.prevQuality.Name
			t43.value2.SavedQualityLevel = t43.value4
			table.insert(t43.value3.conns, t43.value2:GetPropertyChangedSignal("SavedQualityLevel"):Connect(function()
				local on = t43.value3.on

				if on then
					on = t43.value2.SavedQualityLevel ~= t43.value4
				end

				if not on then
					return
				end

				t43.value3.prevQuality = nil
			end))
		end

		pcall(v1541)
		t43.value7(t43.value1, {
			GlobalShadows = false
		})

		local ipairs_ = ipairs
		local value114 = t43.value1

		for _, child in ipairs_(value114.GetChildren(value114)) do
			if t43.value6[child.ClassName] then
				t43.value7(child, t43.value6[child.ClassName])
			end
		end

		table.insert(t43.value3.conns, t43.value1.ChildAdded:Connect(function(child)
			local on = t43.value3.on

			if on then
				on = t43.value6[child.ClassName]
			end

			if not on then
				return
			end

			t43.value7(child, t43.value6[child.ClassName])
		end))
		t43.value7(workspace.Terrain, {
			WaterWaveSize = 0,
			WaterWaveSpeed = 0,
			WaterReflectance = 0,
			Decoration = false
		})

		local conns = t43.value3.conns
		local DescendantAdded = workspace.DescendantAdded

		local function v1555(p188)
			local on = t43.value3.on

			if on then
				on = t43.value5[p188.ClassName]
			end

			if not on then
				return
			end

			pcall(t43.value8, p188)
		end

		table.insert(conns, DescendantAdded:Connect(v1555))
		task.spawn(function()
			local t44 = { workspace }
			local n15 = 1
			local n16 = 0

			while t44[n15] do
				if not t43.value3.on or t43.value3.run ~= run then
					return
				end

				local v1560 = t44[n15]

				t44[n15] = nil
				n15 = n15 + 1

				local ok, result = pcall(v1560.GetChildren, v1560)

				if ok then
					for _, v in ipairs(result) do
						t44[#t44 + 1] = v

						if t43.value5[v.ClassName] then
							pcall(t43.value8, v)
						end
					end

					n16 = n16 + #result
				end

				if n16 >= 3000 then
					task.wait()
					n16 = 0
				end
			end
		end)
	end

	local function v1565()
		t43.value3.on = false

		local v1566, v1567, v1568 = ipairs(t43.value3.conns)

		while true do
			local v1569

			v1568, v1569 = v1566(v1567, v1568)

			if not v1568 then
				break
			end

			v1569:Disconnect()
		end

		t43.value3.conns = {}
		Shared.State.release("BP")

		for k, v in pairs(t43.value3.fxOff) do
			v:Disconnect()

			if k.Parent then
				pcall(function()
					k.Enabled = true
				end)
			end
		end

		t43.value3.fxOff = {}

		if not t43.value3.prevQuality then
			t43.value3.prevQuality = nil
			Shared.Settings.BoostPrevQuality = ""

			return
		end

		pcall(function()
			t43.value2.SavedQualityLevel = t43.value3.prevQuality
		end)
		t43.value3.prevQuality = nil
		Shared.Settings.BoostPrevQuality = ""
	end

	t43.value10 = {
		on = false
	}

	local function v1572()
		t43.value10.on = true

		local setfpscap_ = setfpscap

		if type(setfpscap_) ~= "function" then
			return
		end

		if Shared.isTouch then
			return
		end

		local v1574 = nil
		local pcall_, v1576

		if type(getfpscap) == "function" then
			pcall_ = pcall

			local v1577

			v1577, v1576 = pcall_(getfpscap)

			if v1577 then
				if type(v1576) == "number" then
					v1577 = v1576 > 0
				else
					v1577 = false
				end
			end

			if v1577 then
				pcall_ = v1576
			else
				v1576 = v1574
			end
		else
			v1576 = v1574
			pcall_ = nil
		end

		local prev

		if v1576 then
			prev = v1576
		else
			local ok

			ok, prev = pcall(function()
				return t43.value2.FramerateCap
			end)

			if ok then
				if type(prev) == "number" then
					ok = prev > 0
				else
					ok = false
				end
			end

			if not ok then
				prev = v1576
			end
		end

		local ok

		if prev then
			ok = pcall(setfpscap, 999)
		else
			ok = prev
		end

		if not ok then
			return
		end

		t43.value10.prev = prev
	end
	local function v1581()
		t43.value10.on = false

		local prev = t43.value10.prev

		if prev then
			local setfpscap_ = setfpscap

			prev = type(setfpscap_) == "function"
		end

		if not prev then
			t43.value10.prev = nil

			return
		end

		pcall(setfpscap, t43.value10.prev)
		t43.value10.prev = nil
	end

	t43.value11 = {
		on = false,
		off = {},
		conns = {},
		run = 0
	}
	t43.value12 = {
		PointLight = true,
		SpotLight = true,
		SurfaceLight = true
	}

	function t43.value13(p189)
		local Cars = workspace:FindFirstChild("Cars")

		if Cars then
			Cars = p189:IsDescendantOf(Cars)
		end

		if Cars then
			return true
		end

		local CurrentCamera = workspace.CurrentCamera
		local Model

		if CurrentCamera then
		elseif CurrentCamera then
			return true
		else
			Model = p189:FindFirstAncestorOfClass("Model")

			while Model do
				if Shared.Players:GetPlayerFromCharacter(Model) then
					return true
				end

				Model = Model:FindFirstAncestorOfClass("Model")
			end

			return false
		end

		CurrentCamera = p189:IsDescendantOf(CurrentCamera)

		if CurrentCamera then
			return true
		else
			Model = p189:FindFirstAncestorOfClass("Model")

			while Model do
				if Shared.Players:GetPlayerFromCharacter(Model) then
					return true
				end

				Model = Model:FindFirstAncestorOfClass("Model")
			end

			return false
		end
	end

	local function v1587(p190)
		if not p190:IsA("Light") or (t43.value11.off[p190] or t43.value13(p190)) then
			return
		end

		local t45 = {
			was = p190.Enabled
		}

		t43.value11.off[p190] = t45
		p190.Enabled = false
		t43.value11.conns[p190] = p190:GetPropertyChangedSignal("Enabled"):Connect(function()
			local on = t43.value11.on

			if on then
				on = p190.Enabled
			end

			if not on then
				return
			end

			t45.was = true
			p190.Enabled = false
		end)
	end

	function t43.value14()
		t43.value11.on = true
		t43.value11.run = t43.value11.run + 1

		local run = t43.value11.run

		local function v1591()
			local on = t43.value11.on

			if not on then
				return on
			end

			on = t43.value11.run == run

			return on
		end

		t43.value11.added = workspace.DescendantAdded:Connect(function(descendant)
			local on = t43.value11.on

			if on then
				on = t43.value12[descendant.ClassName]
			end

			if not on then
				return
			end

			task.defer(function()
				if not t43.value11.on then
					return
				end

				pcall(v1587, descendant)
			end)
		end)

		local workspace_ = workspace
		local v1595 = v1587

		task.spawn(function()
			local t46 = { workspace_ }
			local n17 = 1
			local n18 = 0

			while t46[n17] do
				if not v1591() then
					return
				end

				local v1599 = t46[n17]

				t46[n17] = nil
				n17 = n17 + 1

				local ok, result = pcall(v1599.GetChildren, v1599)

				if ok then
					for _, v in ipairs(result) do
						t46[#t46 + 1] = v
						pcall(v1595, v)
					end

					n18 = n18 + #result
				end

				if n18 >= 3000 then
					task.wait()
					n18 = 0
				end
			end
		end)
	end

	local function v1604()
		t43.value11.on = false

		if t43.value11.added then
			t43.value11.added:Disconnect()
			t43.value11.added = nil
		end

		local v1605, v1606, v1607 = pairs(t43.value11.conns)

		while true do
			local v1608

			v1607, v1608 = v1605(v1606, v1607)

			if not v1607 then
				break
			end

			v1608:Disconnect()
		end

		t43.value11.conns = {}

		for k, v in pairs(t43.value11.off) do
			if k.Parent then
				pcall(function()
					k.Enabled = v.was
				end)
			end
		end

		t43.value11.off = {}
	end

	t43.value15 = {
		on = false,
		hidden = {},
		charConns = {},
		conns = {}
	}

	local function v1611(p191)
		if t43.value15.hidden[p191] then
			return
		end

		local t47 = {
			t = p191.Transparency
		}

		t43.value15.hidden[p191] = t47
		p191.Transparency = 1
		t47.conn = p191:GetPropertyChangedSignal("Transparency"):Connect(function()
			local on = t43.value15.on

			if on then
				on = p191.Transparency ~= 1
			end

			if not on then
				return
			end

			t47.t = p191.Transparency
			p191.Transparency = 1
		end)
	end
	local function v1614(p192)
		local on = t43.value15.on

		if not on then
			if on then
				for _, descendant in ipairs(p192:GetDescendants()) do
					if descendant:IsA("BasePart") then
						v1611(descendant)
					end
				end
			end

			return
		end

		on = p192:IsA("Accessory")

		if on then
			for _, descendant in ipairs(p192:GetDescendants()) do
				if descendant:IsA("BasePart") then
					v1611(descendant)
				end
			end
		end
	end
	local function v1620(p193)
		if t43.value15.charConns[p193] then
			return
		end

		local GetChildren = p193.GetChildren

		for _, v in ipairs(GetChildren(p193)) do
			pcall(v1614, v)
		end

		t43.value15.charConns[p193] = p193.ChildAdded:Connect(function(child)
			task.defer(function()
				pcall(v1614, child)
			end)
		end)
	end
	local function v1624(p194)
		if p194 == Shared.LocalPlayer then
			return
		end

		if not p194.Character then
			v1806 = t43.value15.conns
			v1807 = p194.CharacterAdded
			v1808 = v1620
			table.insert(v1806, v1807:Connect(v1808))

			return
		end

		v1620(p194.Character)

		local conns = t43.value15.conns
		local CharacterAdded2 = p194.CharacterAdded
		local v1627 = v1620

		table.insert(conns, CharacterAdded2:Connect(v1627))
	end
	local function v1628()
		t43.value15.on = true

		local ipairs_ = ipairs
		local value22 = Shared.Players

		for _, player in ipairs_(value22.GetPlayers(value22)) do
			pcall(v1624, player)
		end

		local conns = t43.value15.conns
		local PlayerAdded2 = Shared.Players.PlayerAdded
		local v1635 = v1624

		table.insert(conns, PlayerAdded2:Connect(v1635))
	end
	local function v1636()
		t43.value15.on = false

		for _, conn in ipairs(t43.value15.conns) do
			conn:Disconnect()
		end

		t43.value15.conns = {}

		local v1639, v1640, v1641 = pairs(t43.value15.charConns)

		while true do
			local v1642

			v1641, v1642 = v1639(v1640, v1641)

			if not v1641 then
				break
			end

			v1642:Disconnect()
		end

		t43.value15.charConns = {}

		for k, v in pairs(t43.value15.hidden) do
			v.conn:Disconnect()

			if k.Parent then
				pcall(function()
					k.Transparency = v.t
				end)
			end
		end

		t43.value15.hidden = {}
	end
	local function v1645()
		local v1646, v1647, v1648 = pairs(t43.value3.fxOff)

		while true do
			local v1649

			v1648, v1649 = v1646(v1647, v1648)

			if not v1648 then
				break
			end

			if not v1648.Parent then
				v1649:Disconnect()
				t43.value3.fxOff[v1648] = nil
			end
		end

		for k in pairs(t43.value11.off) do
			if not k.Parent then
				if t43.value11.conns[k] then
					t43.value11.conns[k]:Disconnect()
					t43.value11.conns[k] = nil
				end

				t43.value11.off[k] = nil
			end
		end

		local v1651, v1652, v1653 = pairs(t43.value15.hidden)

		while true do
			local v1654

			v1653, v1654 = v1651(v1652, v1653)

			if not v1653 then
				break
			end

			if not v1653.Parent then
				v1654.conn:Disconnect()
				t43.value15.hidden[v1653] = nil
			end
		end

		for k, charConn in pairs(t43.value15.charConns) do
			if not k.Parent then
				charConn:Disconnect()
				t43.value15.charConns[k] = nil
			end
		end
	end

	function t43.value3.disableAll()
		if t43.value10.on then
			pcall(v1581)
		end

		if t43.value11.on then
			pcall(v1604)
		end

		if t43.value15.on then
			pcall(v1636)
		end

		if not t43.value3.on then
			return
		end

		pcall(v1565)
	end

	task.spawn(function()
		local n19 = 0

		while Shared.Gui.Parent do
			n19 = n19 + 1

			if n19 % 25 == 0 then
				pcall(v1645)
			end

			local BoostPerformance = Shared.Settings.BoostPerformance

			if BoostPerformance ~= t43.value3.on then
				local pcall_ = pcall
				local value99

				if BoostPerformance then
					value99 = t43.value9
				else
					value99 = BoostPerformance
				end

				pcall_(value99 or v1565)
			end

			if BoostPerformance ~= t43.value10.on then
				local pcall_ = pcall
				local v1662

				if BoostPerformance then
					v1662 = v1572
				else
					v1662 = BoostPerformance
				end

				pcall_(v1662 or v1581)
			end

			if BoostPerformance ~= t43.value11.on then
				local pcall_ = pcall
				local value142

				if BoostPerformance then
					value142 = t43.value14
				else
					value142 = BoostPerformance
				end

				pcall_(value142 or v1604)
			end

			if BoostPerformance ~= t43.value15.on then
				local pcall_ = pcall

				if BoostPerformance then
					BoostPerformance = v1628
				end

				pcall_(BoostPerformance or v1636)
			end

			task.wait(0.2)
		end
	end)
end)()
Shared.Core.saveResetDone = false
do
	local Core = Shared.Core
	local Colors = Shared.RoleColors

	-- Combat
	local Combat = Core.createTab("Combat", "crosshair", "Combat")

	Core.section(Combat, "Silent Aim", "target")
	Core.Toggle(Combat, "Silent Aim", "SilentAim", nil, "locate-fixed")

	if Shared.hasTouch then
		Core.Choice(Combat, "AIM Button", "MobileAimMode", { "Toggle", "Hold", "Fire Button" }, function()
			if Shared.value11 then pcall(Core.setAutoShoot, false) end
			Shared.setAiming(false)
		end)
		Core.Toggle(Combat, "Auto Shoot", "AutoShoot", nil, "zap")
	end

	Core.Choice(Combat, "Aim Key (PC)", "AimKey", { "Right Mouse", "Left Mouse", "E", "Q", "Left Alt" }, function()
		Shared.setAiming(false)
	end)

	Core.section(Combat, "Silent Aim Circle", "circle-dashed")
	Core.Slider(Combat, "Circle Size", "SilentAimFOV", 30, 500, 0, "px")
	Core.Toggle(Combat, "Show Circle", "ShowSilentFOV", nil, "eye")

	-- Silent aim and camera lock can't run together
	Shared.State.EXCLUSIVE.SilentAim = "CamLock"
	Shared.State.EXCLUSIVE.CamLock = "SilentAim"

	Core.section(Combat, "Aimbot (Camera Lock)", "scan")
	Core.Toggle(Combat, "Aimbot", "CamLock", nil, "crosshair")
	Core.Slider(Combat, "Circle Size", "CamLockFOV", 30, 500, 0, "px")
	Core.Toggle(Combat, "Show Lock Circle", "ShowCamLockFOV", nil, "eye")

	Core.section(Combat, "Gun Mods", "wrench")
	Core.Toggle(Combat, "No Recoil", "NoRecoil", nil, "move-vertical")
	Core.Toggle(Combat, "No Spread", "NoSpread", nil, "focus")
	Core.Toggle(Combat, "Rapid Fire", "RapidFire", nil, "flame")
	Core.Slider(Combat, "Fire Rate Boost", "FireRateBoost", 1, 3, 1, "x", 0.5)

	Core.section(Combat, "Who To Lock On", "users")
	Core.Toggle(Combat, "Team Check", "TeamCheck", nil, "shield")
	Core.Toggle(Combat, "Criminals", "TargetCriminals", Colors.Criminal, "skull")
	Core.Toggle(Combat, "Police", "TargetPolice", Colors.Police, "siren")
	Core.Toggle(Combat, "Citizens", "TargetCitizens", Colors.Citizen, "user")

	-- Players ESP
	local PlayersTab = Core.createTab("Players", "scan-eye", "Visuals")

	Core.section(PlayersTab, "Player ESP", "scan-eye")
	Core.Toggle(PlayersTab, "Player ESP", "ESP", nil, "eye")
	Core.Toggle(PlayersTab, "Names & Info", "Names", nil, "id-card")
	Core.Toggle(PlayersTab, "Trunk Cargo", "TrunkCargo", nil, "package-open")
	Core.Toggle(PlayersTab, "Distance", "Distance", nil, "ruler")
	Core.Slider(PlayersTab, "Max Distance", "MaxDistance", 100, 5000, 0, "m")

	Core.section(PlayersTab, "Look", "brush")
	Core.Toggle(PlayersTab, "Boxes", "Boxes", nil, "square")
	Core.Toggle(PlayersTab, "Health Bars", "HealthBars", nil, "heart-pulse")

	Core.section(PlayersTab, "Who To Show", "users")
	Core.Toggle(PlayersTab, "Team Check", "TeamCheck", nil, "shield")
	Core.Toggle(PlayersTab, "Criminals", "ShowCriminals", Colors.Criminal, "skull")
	Core.Toggle(PlayersTab, "Police", "ShowPolice", Colors.Police, "siren")
	Core.Toggle(PlayersTab, "Citizens", "ShowCitizens", Colors.Citizen, "user")

	-- Radar
	local Radar = Core.createTab("Radar", "radar", "Visuals")

	Core.section(Radar, "Radar", "radar")
	Core.Toggle(Radar, "Radar", "Radar", nil, "radar")
	Core.Slider(Radar, "Radar Range", "RadarRange", 50, 2000, 0, "m")

	Core.section(Radar, "Who To Show", "users")
	Core.Toggle(Radar, "Criminals", "RadarCriminals", Colors.Criminal, "skull")
	Core.Toggle(Radar, "Police", "RadarPolice", Colors.Police, "siren")
	Core.Toggle(Radar, "Citizens", "RadarCitizens", Colors.Citizen, "user")
	Radar:Paragraph({ Title = "Tip", Desc = "Drag the radar to move it while this menu is open.", Image = "info" })

	-- Loot
	local Loot = Core.createTab("Loot", "gem", "Visuals")

	Core.section(Loot, "Loot Labels", "tags")
	Core.Toggle(Loot, "Loot Labels", "LootESP", nil, "tag")
	Core.Toggle(Loot, "Death Bags", "LootBags", nil, "briefcase")
	Core.Toggle(Loot, "Dropped Items", "LootDropped", nil, "arrow-down-to-line")
	Core.Toggle(Loot, "Shop / House Loot", "LootPlaced", nil, "store")
	Core.Toggle(Loot, "Cargo", "LootCargo", nil, "container")
	Core.Slider(Loot, "Min Item Value", "LootMinValue", 250, 20000, 0, "$", 250)
	Core.Slider(Loot, "Label Distance", "LootDistance", 50, 3000, 0, "m")

	Core.section(Loot, "What Players Carry", "backpack")
	Core.Toggle(Loot, "Bag Value on ESP", "BagValueESP", nil, "dollar-sign")
	Core.Toggle(Loot, "Live Inventory Panel", "LiveInventory", nil, "panel-right")
	Core.Choice(Loot, "Panel Shows", "LivePanelMode", { "Carried", "Stash", "Trunk" })

	-- Car
	local Car = Core.createTab("Car", "car", "Movement")

	Core.section(Car, "Car Fly", "plane")
	Core.Toggle(Car, "Car Fly", "CarFly", nil, "plane")
	Core.Slider(Car, "Fly Speed", "CarFlySpeed", 20, 300, 0, "", 5)
	Core.KeyPicker(Car, "Fly Key (PC)", "CarFlyKey", function(name)
		local reserved = { W = true, A = true, S = true, D = true, Space = true, LeftControl = true, RightShift = true, Unknown = true }
		return reserved[name] and "can't be used" or nil
	end)

	Core.section(Car, "Car Modifier", "gauge")
	Core.Toggle(Car, "Car Modifier", "CarModifier", nil, "settings-2")
	Core.Slider(Car, "Speed Boost", "CarSpeedBoost", 0, 50, 0, "%", 5)

	-- Camera
	local Camera = Core.createTab("Camera", "camera", "Movement")

	Core.section(Camera, "FOV Changer", "scan")
	Core.Toggle(Camera, "FOV Changer", "CameraFOVEnabled", nil, "maximize")
	Core.Slider(Camera, "Camera FOV", "CameraFOV", 30, 110, 0, "°")

	Core.section(Camera, "Freecam", "video")
	Core.Toggle(Camera, "Freecam", "Freecam", nil, "video")
	Core.KeyPicker(Camera, "Freecam Key (PC)", "FreecamKey", Shared.State.keyProblem)
	Core.Slider(Camera, "Fly Speed", "FreecamSpeed", 10, 300, 0, "")

	-- World
	local World = Core.createTab("World", "globe", "World")

	Core.section(World, "Rob Spots", "gem")
	Core.Toggle(World, "Rob Spots", "SpotESP", nil, "map-pin")
	Core.Choice(World, "Spot Value", "SpotTier", { "High", "High + Mid" })
	Core.Toggle(World, "Only Ready Spots", "SpotReadyOnly", nil, "timer")

	Core.section(World, "Security", "shield-alert")
	Core.Toggle(World, "Cameras & Power Boxes", "SecurityESP", nil, "cctv")

	Core.section(World, "Map", "map")
	Core.Toggle(World, "Traders / Vault / Van", "POIESP", nil, "landmark")

	Core.section(World, "Lighting", "sun")
	Core.Toggle(World, "Full Bright", "Fullbright", nil, "sun")

	-- Settings
	local SettingsTab = Core.createTab("Settings", "sliders-horizontal", "Misc")

	Core.section(SettingsTab, "Interface", "monitor")
	SettingsTab:Dropdown({
		Title = "UI Theme",
		Values = ThemeNames,
		Value = "Nexbyte",
		Callback = function(name)
			if type(name) == "table" then name = name[1] end
			pcall(WindUI.SetTheme, WindUI, name)
		end
	})
	if not Shared.hasTouch then
		SettingsTab:Keybind({
			Title = "Menu Key",
			Value = Shared.Settings.MenuKey.Name,
			Callback = function(name)
				if typeof(name) == "EnumItem" then name = name.Name end
				local keyCode = Enum.KeyCode[name]
				Shared.Settings.MenuKey = keyCode
				pcall(function() Window:SetToggleKey(keyCode) end)
			end
		})
	end

	Core.section(SettingsTab, "ESP", "scan-eye")
	Core.Choice(SettingsTab, "ESP Mode", "ESPRenderer", { "Drawing", "GUI" }, function()
		Core.rebuildESP()
	end)

	Core.section(SettingsTab, "Performance", "cpu")
	Core.Toggle(SettingsTab, "Boost Performance", "BoostPerformance", nil, "rocket")

	Core.section(SettingsTab, "Script", "file-code")
	if Core.canSave then
		Core.Toggle(SettingsTab, "Save Settings", "SaveSettings", nil, "save")
		Core.Button(SettingsTab, "Reset Saved Settings", "rotate-ccw", function()
			Core.saveResetDone = true
			pcall(function()
				if type(delfile) == "function" and (type(isfile) ~= "function" or isfile(Shared.State.SAVE_FILE)) then
					delfile(Shared.State.SAVE_FILE)
				else
					writefile(Shared.State.SAVE_FILE, "{}")
				end
			end)
			Notify("Settings", "Reset. Defaults load next time you execute.", 4)
		end)
	end
	Core.Button(SettingsTab, "Unload Script", "power", function()
		Shared.State.Unload()
	end)

	-- Discord
	local DiscordTab = Core.createTab("Discord", "message-circle", "Misc")

	Core.section(DiscordTab, "Community", "users-round")
	DiscordTab:Paragraph({
		Title = "Nexbyte Discord",
		Desc = "Key, updates, support and new scripts.\n" .. DISCORD_URL,
		Image = "message-circle",
		Buttons = {
			{ Title = "Join", Icon = "log-in", Callback = OpenDiscord },
			{ Title = "Copy Link", Icon = "copy", Callback = function()
				if setclipboard then setclipboard(DISCORD_URL) end
				Notify("Discord", "Link copied to clipboard.", 3)
			end },
		},
	})
	Core.Button(DiscordTab, "Open Discord Invite", "external-link", OpenDiscord)

	-- Open on the top tab instead of an empty page
	Core.selectTab("Combat")
end
-- WindUI owns the window; keep MenuState.Visible in step with it for the overlay code
do
	local function setMenuOpen(open)
		Shared.MenuState.Visible = open
	end

	local hooked = pcall(function()
		Window:OnOpen(function() setMenuOpen(true) end)
		Window:OnClose(function() setMenuOpen(false) end)
	end)

	if not hooked then
		Shared.track(Shared.UserInputService.InputBegan:Connect(function(input)
			if input.KeyCode == Shared.Settings.MenuKey and not Shared.UserInputService:GetFocusedTextBox() then
				setMenuOpen(not Shared.MenuState.Visible)
			end
		end))
	end

	function Shared.Core.toggleMenu()
		local open = not Shared.MenuState.Visible
		pcall(function()
			if open then Window:Open() else Window:Close() end
		end)
		setMenuOpen(open)
	end
end

function Shared.Core.keepOnScreen() end

do
	local function watchCamera()
		local camera = workspace.CurrentCamera
		if not camera then return end

		Shared.track(camera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
			pcall(Shared.State.refitPanels)
			task.delay(0.3, function()
				pcall(Shared.Core.keepOnScreen)
			end)
		end))
	end

	watchCamera()
	Shared.track(workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(watchCamera))
end
Shared.Core.MobileButtons = {}

if Shared.hasTouch then
	(function()
		local function v1725(p199, p200, p201, p202)
			return v803("TextButton", {
				Size = UDim2.fromOffset(p199, p199),
				Position = p200,
				BackgroundColor3 = Shared.Theme.Background,
				BackgroundTransparency = 0.15,
				AutoButtonColor = false,
				Active = false,
				Text = p201,
				TextColor3 = Shared.Theme.Text,
				TextSize = p202,
				Font = Enum.Font.GothamBold,
				BorderSizePixel = 0,
				ZIndex = 10,
				Parent = Shared.Gui
			}, { v803("UICorner", {
					CornerRadius = UDim.new(1, 0)
				}), v803("UIStroke", {
					Name = "Ring",
					Color = Shared.Theme.Accent,
					Thickness = 2,
					ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				}) })
		end
		local function v1726(p203, p204, p205, p206, p207)
			local u1727 = nil
			local u1728 = nil
			local u1729 = nil
			local u1730 = nil

			p203.InputBegan:Connect(function(input)
				if not Shared.Core.isPress(input) or u1727 then
					return
				end

				local Position = input.Position
				local Position2 = p203.Position

				u1727 = input
				u1728 = Position
				u1729 = Position2
				u1730 = false

				if not p206 then
					return
				end

				p206()
			end)
			Shared.track(Shared.UserInputService.InputChanged:Connect(function(input)
				if not Shared.Core.isMoveOf(input, u1727) then
					return
				end

				local v1733 = input.Position - u1728
				local v1734 = not u1730

				if v1734 then
					if v1733.Magnitude > 12 then
						v1734 = p204()
					else
						v1734 = false
					end
				end

				if v1734 then
					u1730 = true
				end

				if not u1730 then
					return
				end

				p203.Position = UDim2.new(u1729.X.Scale, u1729.X.Offset + v1733.X, u1729.Y.Scale, u1729.Y.Offset + v1733.Y)
			end))
			Shared.track(unpack_({ Shared.UserInputService.InputEnded:Connect(function(input)
					if not Shared.Core.isReleaseOf(input, u1727) then
						return
					end

					if p207 then
						p207()
					end

					local v1735 = not u1730

					if v1735 then
						v1735 = p205
					end

					if not v1735 then
						return
					end

					p205()
				end) }))
		end

		local v1736 = v1725(48, UDim2.new(0, 16, 0.3, 0), "D", 20)

		local function toggleVisible()
			Shared.Core.toggleMenu()
		end

		v1736.TextColor3 = Shared.Theme.Accent
		v1726(v1736, function()
			return true
		end, toggleVisible)

		local cam = v1725(48, UDim2.new(0, 16, 0.3, 58), "CAM", 12)

		local function toggleFreecamWant()
			Shared.State.freecamWant = not Shared.State.freecamWant
		end

		Shared.Core.MobileButtons.CamButton = cam
		v1726(cam, function()
			return Shared.MenuState.Visible
		end, toggleFreecamWant)

		local aim = v1725(72, UDim2.new(1, -110, 0.32, 0), "AIM", 13)
		local MobileButtons = Shared.Core.MobileButtons
		local MobileButtons2 = Shared.Core.MobileButtons

		MobileButtons.MenuButton = v1736
		MobileButtons2.AimButton = aim

		local Ring = aim:FindFirstChild("Ring")

		local function v1744()
			if Shared.Settings.MobileAimMode ~= "Hold" then
				return
			end

			Shared.setAiming(false)
		end

		Ring.Thickness = 3
		v1726(aim, function()
			return Shared.MenuState.Visible
		end, function()
			if Shared.Settings.MobileAimMode ~= "Toggle" then
				return
			end

			local v1745 = not Shared.aiming

			Shared.setAiming(v1745)
		end, function()
			if Shared.Settings.MobileAimMode ~= "Hold" then
				return
			end

			Shared.setAiming(true)
		end, v1744)

		local sa = v1725(72, UDim2.new(1, -110, 0.32, 80), "SA", 13)

		Shared.Core.MobileButtons.SilentButton = sa

		local Ring2 = sa:FindFirstChild("Ring")

		Ring2.Thickness = 3
		v1726(sa, function()
			return Shared.MenuState.Visible
		end, function()
			Shared.State.silentPaused = not Shared.State.silentPaused

			local silentPaused = Shared.State.silentPaused

			if silentPaused then
				silentPaused = Shared.aiming
			end

			if not silentPaused then
				return
			end

			Shared.setAiming(false)
		end)

		local fly = v1725(48, UDim2.new(0, 16, 0.3, 120), "FLY", 10)

		Shared.Core.MobileButtons.FlyButton = fly

		local Ring3 = fly:FindFirstChild("Ring")

		v1726(fly, function()
			return Shared.MenuState.Visible
		end, function()
			Shared.State.toggleCarFly()
		end)

		local up = v1725(52, UDim2.new(1, -60, 0.65, 0), "UP", 12)

		local function v1752()
			Shared.State.carFlyLift = 1
		end

		Shared.Core.MobileButtons.UpButton = up
		v1726(up, function()
			return Shared.MenuState.Visible
		end, nil, v1752, function()
			Shared.State.carFlyLift = 0
		end)

		local down = v1725(52, UDim2.new(1, -60, 0.65, 60), "DOWN", 10)

		local function v1754()
			Shared.State.carFlyLift = 0
		end
		local function v1755()
			Shared.State.carFlyLift = -1
		end

		Shared.Core.MobileButtons.DownButton = down
		v1726(down, function()
			return Shared.MenuState.Visible
		end, nil, v1755, v1754)

		function Shared.Core.onInputModeChanged()
			if not Shared.isTouch then
				Shared.setAiming(false)
			end

			pcall(Shared.State.refitPanels)
			pcall(Shared.State.refreshPhone)
		end
		function Shared.Core.updateMobileButtons()
			local value132 = Shared.isTouch

			if value132 then
				value132 = Shared.Settings.CamLock
			end

			local value133 = Shared.isTouch

			if value133 then
				value133 = Shared.Settings.SilentAim
			end

			local value134 = Shared.isTouch

			if value134 then
				value134 = Shared.Settings.CarFly
			end

			local value135 = Shared.isTouch

			if value135 then
				value135 = Shared.State.carFlying
			end

			local v1761 = (Shared.isTouch and 1 or 0) + (value132 and 2 or 0) + (Shared.aiming and 4 or 0) + (Shared.Settings.Freecam and 16 or 0) + (Shared.State.freecamWant and 8 or 0) + (value133 and 32 or 0) + (Shared.State.silentPaused and 64 or 0) + (Shared.Settings.CamLock and 128 or 0) + (value134 and 256 or 0) + (Shared.State.carFlying and 512 or 0)
			local value22 = Shared.lockedTarget

			if value22 then
				local attribute = Shared.lockedTarget:GetAttribute("RRRole")

				value22 = attribute ~= "Criminal" and attribute ~= "Police" and "Citizen" or attribute
			end

			local v1764 = value22 or ""
			local v1765

			if v1761 == nil then
				v1765 = v1764 == nil
			else
				v1765 = false
			end

			if v1765 then
				return
			end

			v1736.Visible = Shared.isTouch

			local v1766 = cam
			local s88 = "Visible"
			local value136 = Shared.isTouch

			if value136 then
				value136 = Shared.Settings.Freecam
			end

			v1766[s88] = value136

			if cam.Visible then
				local v1769 = cam
				local s89 = "TextColor3"
				local freecamWant = Shared.State.freecamWant

				if freecamWant then
					freecamWant = Shared.Theme.Accent
				end

				v1769[s89] = freecamWant or Shared.Theme.SubText

				local Ring4 = cam.Ring
				local s90 = "Color"
				local freecamWant2 = Shared.State.freecamWant

				if freecamWant2 then
					freecamWant2 = Shared.Theme.Accent
				end

				Ring4[s90] = freecamWant2 or Shared.Theme.Stroke
			end

			fly.Visible = value134

			if value134 then
				local v1775 = fly
				local s91 = "TextColor3"
				local carFlying = Shared.State.carFlying

				if carFlying then
					carFlying = Color3.fromRGB(80, 220, 110)
				end

				v1775[s91] = carFlying or Shared.Theme.SubText

				local v1778 = Ring3
				local s92 = "Color"
				local carFlying2 = Shared.State.carFlying

				if carFlying2 then
					carFlying2 = Color3.fromRGB(80, 220, 110)
				end

				v1778[s92] = carFlying2 or Shared.Theme.Stroke
			end

			up.Visible = value135
			down.Visible = value135
			sa.Visible = value133

			local color310, v1782, value8, attribute

			if not value133 then
				aim.Visible = value132

				if aim.Visible then
					color310 = Color3.fromRGB(255, 80, 80)

					if Shared.lockedTarget then
						v1782 = Ring
						value8 = Shared.RoleColors
						attribute = Shared.lockedTarget:GetAttribute("RRRole")
						v1782.Color = value8[attribute ~= "Criminal" and attribute ~= "Police" and "Citizen" or attribute]
						aim.Text = "LOCK"
						aim.TextColor3 = Ring.Color

						return
					elseif Shared.aiming then
						Ring.Color = color310
						aim.Text = "AIM"
						aim.TextColor3 = color310

						return
					else
						Ring.Color = Shared.Theme.Stroke
						aim.Text = "AIM"
						aim.TextColor3 = Shared.Theme.SubText

						return
					end
				end

				return
			end

			local v1785 = not Shared.State.silentPaused
			local color311 = Color3.fromRGB(255, 170, 50)

			if Shared.lockedTarget and v1785 then
				local v1787 = Ring2
				local value82 = Shared.RoleColors
				local attribute2 = Shared.lockedTarget:GetAttribute("RRRole")

				v1787.Color = value82[attribute2 ~= "Criminal" and attribute2 ~= "Police" and "Citizen" or attribute2]
				sa.Text = "LOCK"
				sa.TextColor3 = Ring2.Color
			elseif v1785 then
				Ring2.Color = color311
				sa.Text = "SA"
				sa.TextColor3 = color311
			else
				Ring2.Color = Shared.Theme.Stroke
				sa.Text = "SA"
				sa.TextColor3 = Shared.Theme.SubText
			end

			aim.Visible = value132

			if aim.Visible then
				color310 = Color3.fromRGB(255, 80, 80)

				if Shared.lockedTarget then
					v1782 = Ring
					value8 = Shared.RoleColors
					attribute = Shared.lockedTarget:GetAttribute("RRRole")
					v1782.Color = value8[attribute ~= "Criminal" and attribute ~= "Police" and "Citizen" or attribute]
					aim.Text = "LOCK"
					aim.TextColor3 = Ring.Color

					return
				elseif Shared.aiming then
					Ring.Color = color310
					aim.Text = "AIM"
					aim.TextColor3 = color310

					return
				else
					Ring.Color = Shared.Theme.Stroke
					aim.Text = "AIM"
					aim.TextColor3 = Shared.Theme.SubText

					return
				end
			end
		end
	end)()
end

function Shared.State.refitPanels()
	local frame

	if not Shared.State.refitRadar then
		v1993 = ipairs

		for _, v in v1993({ Shared.Core.Viewer, Shared.Core.InvPanel }) do
			if v then
				frame = v.frame

				if frame then
					frame = v.frame.Visible

					if frame then
						frame = v.fit
					end
				end
			else
				frame = v
			end

			if frame then
				v1993 = pcall
				v1993(v.fit)
			end
		end

		return
	end

	Shared.State.refitRadar()

	local ipairs_ = ipairs

	for _, v in ipairs_({ Shared.Core.Viewer, Shared.Core.InvPanel }) do
		if v then
			frame = v.frame

			if frame then
				frame = v.frame.Visible

				if frame then
					frame = v.fit
				end
			end
		else
			frame = v
		end

		if frame then
			ipairs_ = pcall
			ipairs_(v.fit)
		end
	end
end

local value114 = Shared.Core
local MenuButton = Shared.Core.MobileButtons.MenuButton
local AimButton = Shared.Core.MobileButtons.AimButton

Temp.value30 = Shared.Core.MobileButtons.SilentButton

local CamButton = Shared.Core.MobileButtons.CamButton
local FlyButton = Shared.Core.MobileButtons.FlyButton
local UpButton = Shared.Core.MobileButtons.UpButton
local DownButton = Shared.Core.MobileButtons.DownButton
local RadarFrame = Shared.State.RadarFrame
local frame = Shared.Core.InvPanel.frame
local frame2 = Shared.Core.Viewer.frame

value114.Movable = {
	MenuButton = MenuButton,
	AimButton = AimButton,
	SilentButton = Temp.value30,
	CamButton = CamButton,
	FlyButton = FlyButton,
	FlyUpButton = UpButton,
	FlyDownButton = DownButton,
	Radar = RadarFrame,
	LiveInventory = frame,
	BagViewer = frame2
}

for k, v in pairs(Shared.Core.Movable) do
	local v1809 = Shared.Core.SavedPositions[k]
	local v1810

	if type(v1809) == "table" then
		v1810 = #v1809 == 4
	else
		v1810 = false
	end

	if v1810 then
		pcall(function()
			v.Position = UDim2.new(v1809[1], v1809[2], v1809[3], v1809[4])
		end)
	end
end

function Shared.Core.keepOnScreen()
	local AbsoluteSize = Shared.Gui.AbsoluteSize

	if not (AbsoluteSize.X < 50 and true or AbsoluteSize.Y < 50) then
		for _, v in pairs(Shared.Core.Movable) do
			local AbsolutePosition = v.AbsolutePosition
			local n21 = 0
			local AbsoluteSize2 = v.AbsoluteSize
			local v1817 = AbsolutePosition.X + AbsoluteSize2.X <= AbsoluteSize.X and 0 or AbsoluteSize.X - (AbsolutePosition.X + AbsoluteSize2.X)

			if AbsolutePosition.X + v1817 < 0 then
				v1817 = -AbsolutePosition.X
			end

			if AbsolutePosition.Y + AbsoluteSize2.Y > AbsoluteSize.Y then
				n21 = AbsoluteSize.Y - (AbsolutePosition.Y + AbsoluteSize2.Y)
			end

			if AbsolutePosition.Y + n21 < 0 then
				n21 = -AbsolutePosition.Y
			end

			if v1817 ~= 0 and true or n21 ~= 0 then
				local Position = v.Position

				v.Position = UDim2.new(Position.X.Scale, Position.X.Offset + math.floor(v1817), Position.Y.Scale, Position.Y.Offset + math.floor(n21))
			end
		end
	end
end

task.delay(0.5, function()
	pcall(Shared.Core.keepOnScreen)
end)
Shared.Core.lastSaved = nil

function Shared.Core.saveNow()
	if not Shared.Core.canSave or Shared.Core.saveResetDone then
		return
	end

	local t51 = {
		settings = {},
		pos = {}
	}

	if Shared.Settings.SaveSettings then
		local v1820, v1821, v1822 = pairs(Shared.Settings)

		while true do
			local v1823

			v1822, v1823 = v1820(v1821, v1822)

			if not v1822 then
				break
			end

			local kind = type(v1823)

			if kind == "boolean" or (kind == "number" and true or kind == "string") then
				t51.settings[v1822] = v1823
			end
		end

		for k, v in pairs(Shared.Core.Movable) do
			if v then
				local Position = v.Position

				t51.pos[k] = {
					Position.X.Scale,
					Position.X.Offset,
					Position.Y.Scale,
					Position.Y.Offset
				}
			end
		end
	else
		t51.settings.SaveSettings = false
	end

	local ok, lastSaved = pcall(Shared.Core.HttpService.JSONEncode, Shared.Core.HttpService, t51)

	if ok then
		ok = lastSaved ~= Shared.Core.lastSaved
	end

	if not (ok and pcall(writefile, Shared.State.SAVE_FILE, lastSaved)) then
		return
	end

	Shared.Core.lastSaved = lastSaved
end

task.spawn(function()
	while Shared.Gui.Parent do
		task.wait(2)

		if Shared.Gui.Parent then
			pcall(Shared.Core.saveNow)
		end
	end
end);
(function()
	local sa = {}

	Shared.State.SA = sa

	function sa.getCombat()
		local combat = Shared.State.SA.combat
		local Parent

		if combat then
			Parent = combat.Parent
		else
			Parent = combat
		end

		if Parent then
			return combat
		end

		local RobRushWeapons = Shared.Core.ReplicatedStorage:FindFirstChild("RobRushWeapons")
		local isRemoteEvent

		if not RobRushWeapons then
			v2034 = Shared.State.SA

			if RobRushWeapons then
				isRemoteEvent = RobRushWeapons:IsA("RemoteEvent")
			else
				isRemoteEvent = RobRushWeapons
			end

			v2034.combat = isRemoteEvent and RobRushWeapons or nil

			return Shared.State.SA.combat
		end

		RobRushWeapons = RobRushWeapons:FindFirstChild("Combat")

		local SA = Shared.State.SA

		if RobRushWeapons then
			isRemoteEvent = RobRushWeapons:IsA("RemoteEvent")
		else
			isRemoteEvent = RobRushWeapons
		end

		SA.combat = isRemoteEvent and RobRushWeapons or nil

		return Shared.State.SA.combat
	end
	function sa.findTarget()
		if not Shared.Settings.SilentAim or Shared.State.silentPaused then
			return nil
		end

		local Character = Shared.LocalPlayer.Character
		local CurrentCamera, v1838, v1839, SilentAimFOV, v1841, v1842, v1843, v1844, v1845, v1846, v1847, v1848

		if Character then
		elseif Character then
			CurrentCamera = workspace.CurrentCamera
			v1838 = Shared.value14()
			v1839 = Shared.State.fovScale()
			SilentAimFOV = Shared.Settings.SilentAimFOV
			v1841 = nil

			for _, cachedPlayer in ipairs(Shared.State.cachedPlayers) do
				v1842, v1843, v1844 = Shared.value25(cachedPlayer)

				if v1842 then
					v1845, v1846 = CurrentCamera:WorldToViewportPoint(v1842.Position)

					if v1846 then
						v1846 = v1845.Z > 0
					end

					if v1846 then
						v1847 = (Vector2.new(v1845.X, v1845.Y) - v1838).Magnitude * v1839

						if v1847 <= SilentAimFOV then
							v1848 = Shared.value20(v1843, v1844, v1842)
						else
							v1848 = false
						end

						if v1848 then
							v1841 = v1842
							SilentAimFOV = v1847
						end
					end
				end
			end

			return v1841
		else
			return nil
		end

		Character = Character:FindFirstChild("Head")

		if Character then
			CurrentCamera = workspace.CurrentCamera
			v1838 = Shared.value14()
			v1839 = Shared.State.fovScale()
			SilentAimFOV = Shared.Settings.SilentAimFOV
			v1841 = nil

			for _, cachedPlayer in ipairs(Shared.State.cachedPlayers) do
				v1842, v1843, v1844 = Shared.value25(cachedPlayer)

				if v1842 then
					v1845, v1846 = CurrentCamera:WorldToViewportPoint(v1842.Position)

					if v1846 then
						v1846 = v1845.Z > 0
					end

					if v1846 then
						v1847 = (Vector2.new(v1845.X, v1845.Y) - v1838).Magnitude * v1839

						if v1847 <= SilentAimFOV then
							v1848 = Shared.value20(v1843, v1844, v1842)
						else
							v1848 = false
						end

						if v1848 then
							v1841 = v1842
							SilentAimFOV = v1847
						end
					end
				end
			end

			return v1841
		else
			return nil
		end
	end
	function sa.reportAim(p208)
		local v1853 = Shared.State.SA.getCombat()

		if v1853 then
			local CurrentCamera = workspace.CurrentCamera
			local ViewportSize = CurrentCamera.ViewportSize
			local Origin = CurrentCamera:ViewportPointToRay(ViewportSize.X / 2, ViewportSize.Y / 2).Origin
			local v1857 = p208.Position - Origin

			if v1857.Magnitude < 0.05 then
				return
			else
				v1853:FireServer("aim", p208:FindFirstAncestorWhichIsA("Model"), v1857.Unit, Origin)

				return
			end
		end
	end
	function sa.makeCircle()
		return Shared.value35("Circle", {
			Thickness = 1.5,
			NumSides = 64,
			Filled = false,
			Transparency = 0.8,
			Color = Color3.fromRGB(255, 170, 50),
			Visible = false
		})
	end

	Shared.State.SA.circle = Shared.State.SA.makeCircle()
end)()

local value99 = Shared.State
local value35 = Shared.value35

local color310 = Color3.fromRGB(255, 80, 80)

value99.camLockCircle = value35("Circle", {
	Thickness = 2,
	NumSides = 64,
	Filled = false,
	Transparency = 0.7,
	Color = color310,
	Visible = false
})
Shared.Core.unloaded = false

function Shared.Core.Unload()
	if Shared.Core.unloaded then
		return
	end

	Shared.Core.unloaded = true
	pcall(Shared.Core.saveNow)

	local function v1861()
		Shared.RunService:UnbindFromRenderStep("NexbyteAimbot")
	end

	pcall(v1861)

	local function v1862()
		Shared.RunService:UnbindFromRenderStep("NexbyteFreecam")
	end

	pcall(v1862)

	local FC = Shared.State.FC

	if FC then
		FC = Shared.State.FC.on
	end

	if FC then
		pcall(Shared.State.FC.exit)
	end

	if Shared.State.carFlying then
		pcall(Shared.State.stopCarFly)
	end

	if Shared.State.MAP then
		pcall(Shared.State.MAP.disable)
	end

	local FOVC = Shared.State.FOVC

	if FOVC then
		FOVC = Shared.State.FOVC.on
	end

	if FOVC then
		pcall(Shared.State.FOVC.disable)
	end

	local FB = Shared.State.FB

	if FB then
		FB = Shared.State.FB.on
	end

	if FB then
		pcall(Shared.State.FB.disable)
	end

	if Shared.State.BP then
		pcall(Shared.State.BP.disableAll)
	end

	local SA = Shared.State.SA

	if SA then
		SA = Shared.State.SA.circle
	end

	if SA then
		local function v1867()
			Shared.State.SA.circle:Remove()
		end

		pcall(v1867)
	end

	if Shared.State.camLockCircle then
		local function v1868()
			Shared.State.camLockCircle:Remove()
		end

		pcall(v1868)
	end

	local oldNamecall = Shared.Core.oldNamecall

	if oldNamecall then
		local hookmetamethod_2 = hookmetamethod

		oldNamecall = type(hookmetamethod_2) == "function"
	end

	if oldNamecall then
		local function v1871()
			hookmetamethod(game, "__namecall", Shared.Core.oldNamecall)
		end

		pcall(v1871)
	end

	pcall(Shared.Core.saveNow)

	if Shared.value27 then
		pcall(Shared.Core.setAutoShoot, false)
	end

	pcall(Shared.State.disableNoRecoil)
	pcall(Shared.State.restoreRapidFire)

	local function v1872()
		local PlayerGui = Shared.LocalPlayer:FindFirstChild("PlayerGui")

		if PlayerGui then
			PlayerGui = PlayerGui:FindFirstChild("RRHud")
		end

		if PlayerGui then
			PlayerGui = PlayerGui:FindFirstChild("Canvas")
		end

		if PlayerGui then
			PlayerGui = PlayerGui:FindFirstChild("Health")
		end

		if PlayerGui then
			PlayerGui = PlayerGui:FindFirstChild("TextLabel")
		end

		if not PlayerGui then
			return
		end

		PlayerGui.Text = Shared.LocalPlayer.DisplayName
	end

	pcall(v1872)
	pcall(function()
		if not Shared.State.carOrigStep then
			return
		end

		local RobRushCars3 = Shared.Core.ReplicatedStorage:FindFirstChild("RobRushCars")

		if RobRushCars3 then
			RobRushCars3 = RobRushCars3:FindFirstChild("CarPhysics")
		end

		if RobRushCars3 then
			RobRushCars3 = require(RobRushCars3)
		end

		local __index2

		if RobRushCars3 then
			__index2 = RobRushCars3.__index
		else
			__index2 = RobRushCars3
		end

		if not __index2 then
			return
		end

		RobRushCars3.__index.step = Shared.State.carOrigStep
	end)

	if Shared.Core.GunFeel then
		local hookfunction_ = hookfunction

		if type(hookfunction_) == "function" then
			if Shared.Core.originalComputeShot then
				pcall(hookfunction, Shared.Core.GunFeel.computeShot, Shared.Core.originalComputeShot)
			end
		elseif Shared.Core.originalComputeShot then
			local function v1877()
				Shared.Core.GunFeel.computeShot = Shared.Core.originalComputeShot
			end

			pcall(v1877)
		end

		if Shared.Core.originalSpreadEase then
			pcall(function()
				Shared.Core.GunFeel.SPREAD_EASE = Shared.Core.originalSpreadEase
			end)
		end
	end

	if getgenv then
		getgenv()._NEXBYTE_STATE = nil
		getgenv()._NEXBYTE_ORIG_CS = nil
	end

	local function v1878()
		Shared.LocalPlayer:SetAttribute("RRAimAssistOff", Shared.Core.previousAimAssist)
	end

	pcall(v1878)

	local v1879, v1880, v1881 = ipairs(Shared.Core.Connections)

	while true do
		local v1882

		v1881, v1882 = v1879(v1880, v1881)

		if not v1881 then
			break
		end

		pcall(function()
			v1882:Disconnect()
		end)
	end

	for k in pairs(Shared.value36) do
		pcall(Shared.Core.removeESP, k)
	end

	pcall(function()
		Window:Destroy()
	end)
	pcall(function()
		Shared.Gui:Destroy()
	end)
	pcall(function()
		Shared.Core.LootFolder:Destroy()
	end)

	if Shared.value34 then
		pcall(function()
			Shared.value34:Destroy()
		end)
	end

	if not getgenv then
		return
	end

	getgenv().NexbyteRobRush = nil
end

Shared.State.Unload = Shared.Core.Unload

if not getgenv then
	return
end

local genv = getgenv()
local Unload = Shared.Core.Unload
local value72 = Shared.Settings

Temp.value30 = Shared.Core.BagInfo

local LootState = Shared.Core.LootState
local openBagViewer = Shared.Core.openBagViewer

genv.NexbyteRobRush = {
	Unload = Unload,
	Settings = value72,
	Loot = {
		BagInfo = Temp.value30,
		State = LootState,
		Open = openBagViewer
	}
}
