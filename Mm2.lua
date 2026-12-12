local _0x4220 = game:GetService("Players")
local _0x3012 = game:GetService("Workspace")
local _0xA073 = game:GetService("CoreGui")
local _0x2296 = game:GetService("RunService")
local _0x1392 = game:GetService("TweenService")
local _0x9A16 = game:GetService("UserInputService")
local _0x93F4 = game:GetService("Lighting")
local _0x346A = game:GetService("HttpService")
local _0xB05F = game:GetService("Stats")
local _0xDB0B = game:GetService("VirtualUser")
local _0x585F = _0x3012.CurrentCamera
local _0x2A89 = _0x4220.LocalPlayerlocal _0x81CA = {
Version ="V5.6-Apex-Balanced",
BootTime = os.clock(),
Subsystems = {},
Connections = {},
CleanupCallbacks = {},
IsDestroyed = false
}
function _0x81CA:RegisterSubsystem(name, moduleTable)
self.Subsystems[name] = moduleTable
return moduleTable
end
function _0x81CA:BindConnection(signal, callback, label)
if self.IsDestroyed or not signal then return nil end
local _0x62D1
_0x62D1 = signal:Connect(function(...)
if self.IsDestroyed then
if _0x62D1 and _0x62D1.Connected then _0x62D1:Disconnect() end
return
end
local _0xAB74, _0xCD6F = xpcall(callback, function(e)
return debug.traceback(tostring(e), 2)
end, ...)
if not _0xAB74 and self.Subsystems.Logger then
self.Subsystems.Logger:Error("Signal:".. tostring(label or"Event"), tostring(_0xCD6F))
end
end)
table.insert(self.Connections, _0x62D1)
return _0x62D1
end
function _0x81CA:OnCleanup(fn)
if type(fn) =="function"then
table.insert(self.CleanupCallbacks, fn)
end
end
function _0x81CA:Teardown()
if self.IsDestroyed then return end
self.IsDestroyed = true
for _0x1370, _0x62D1 in ipairs(self.Connections) do
pcall(function()
if _0x62D1 and _0x62D1.Connected then _0x62D1:Disconnect() end
end)
end
table.clear(self.Connections)
for _0x1370, fn in ipairs(self.CleanupCallbacks) do
pcall(fn)
end
table.clear(self.CleanupCallbacks)
endlocal _0xE7FE = _0x81CA:RegisterSubsystem("Logger", {
MaxEntries = 300,
Logs = {},
LevelRank = { DEBUG = 1, INFO = 2, WARN = 3, ERROR = 4 },
MinLevel ="INFO"})
function _0xE7FE:Record(level, _0x48DB, message)
local _0x30CC = tostring(level or"INFO")
local _0xF8B0 = self.LevelRank[_0x30CC] or 2
local _0x2944 = self.LevelRank[self.MinLevel] or 2
if _0xF8B0 < _0x2944 then return end
table.insert(self.Logs, {
Timestamp = os.clock() - _0x81CA.BootTime,
Level = _0x30CC,
Tag = tostring(_0x48DB or"Core"),
Message = tostring(message or"")
})
if #self.Logs > self.MaxEntries then
table.remove(self.Logs, 1)
end
end
function _0xE7FE:Debug(_0x48DB, msg) self:Record("DEBUG", _0x48DB, msg) end
function _0xE7FE:Info(_0x48DB, msg) self:Record("INFO", _0x48DB, msg) end
function _0xE7FE:Warn(_0x48DB, msg) self:Record("WARN", _0x48DB, msg) end
function _0xE7FE:Error(_0x48DB, msg) self:Record("ERROR", _0x48DB, msg) end
function _0xE7FE:GetRecentSummary(limit)
if #self.Logs == 0 then return"[0.00s][INFO][Core] System nominal - zero errors."end
local _0x7CD2 = math.clamp(tonumber(limit) or 8, 1, #self.Logs)
local _0xE800 = {}
local _0x549A = math.max(1, #self.Logs - _0x7CD2 + 1)
for i = _0x549A, #self.Logs do
local _0x0E19 = self.Logs[i]
table.insert(_0xE800, string.format("[+%.1fs][%s][%s] %s", _0x0E19.Timestamp, _0x0E19.Level, _0x0E19.Tag, _0x0E19.Message))
end
return table.concat(_0xE800,"\n")
endlocal _0xE4E0 = _0x81CA:RegisterSubsystem("ErrorBoundary", {
ErrorCount = 0,
LastError = nil
})
local function _0x7F71(contextLabel, tryFn, catchFn)
if type(tryFn) ~="function"then
_0xE7FE:Warn("TryCatch","Invalid tryFn for context: ".. tostring(contextLabel))
return false, nil
end
local _0xAB74, _0x1A84 = xpcall(tryFn, function(_0xCD6F)
local _0x6425 = debug.traceback(tostring(_0xCD6F), 2)
_0xE4E0.ErrorCount = _0xE4E0.ErrorCount + 1
_0xE4E0.LastError = {
Context = tostring(contextLabel or"Unknown"),
Error = tostring(_0xCD6F),
Trace = _0x6425,
Time = os.clock()
}
_0xE7FE:Error(tostring(contextLabel or"TryCatch"), tostring(_0xCD6F))
return _0x6425
end)
if not _0xAB74 then
if type(catchFn) =="function"then
pcall(catchFn, _0x1A84)
end
return false, _0x1A84
end
return true, _0x1A84
end
local function _0x2166(contextLabel, fn)
local _0xAB74, _0x87BD = _0x7F71(contextLabel, fn, nil)
return _0xAB74 and _0x87BD or nil
endlocal _0xBE6F = _0x81CA:RegisterSubsystem("Validator", {})
function _0xBE6F:IsValidNumber(_0x725B, minBound, maxBound)
local _0x3BE9 = tonumber(_0x725B)
if not _0x3BE9 or _0x3BE9 ~= _0x3BE9 or _0x3BE9 == math.huge or _0x3BE9 == -math.huge then
return false, nil
end
if minBound ~= nil and _0x3BE9 < minBound then return false, nil end
if maxBound ~= nil and _0x3BE9 > maxBound then return false, nil end
return true, _0x3BE9
end
function _0xBE6F:ClampNumber(_0x725B, minBound, maxBound, fallback)
local _0xAB74, _0x3BE9 = self:IsValidNumber(_0x725B, nil, nil)
if not _0xAB74 then return fallback end
if minBound ~= nil and maxBound ~= nil then
return math.clamp(_0x3BE9, minBound, maxBound)
elseif minBound ~= nil and _0x3BE9 < minBound then
return minBound
elseif maxBound ~= nil and _0x3BE9 > maxBound then
return maxBound
end
return _0x3BE9
end
function _0xBE6F:IsAliveCharacter(plr)
if not plr or typeof(plr) ~="Instance"or not plr:IsA("Player") then return false end
local _0x4FB9 = plr.Character
if not _0x4FB9 or not _0x4FB9.Parent then return false end
local _0x00A5 = _0x4FB9:FindFirstChildOfClass("Humanoid")
local _0x52C8 = _0x4FB9:FindFirstChild("HumanoidRootPart")
return _0x00A5 ~= nil and _0x52C8 ~= nil and _0x00A5.Health > 0
end
function _0xBE6F:IsLiveInstance(_0x1EF3)
return typeof(_0x1EF3) =="Instance"and _0x1EF3.Parent ~= nil
endlocal _0xCA40 = _0x81CA:RegisterSubsystem("CacheStore", {
Entries = {}
})
function _0xCA40:Get(key)
local _0x8EC8 = self.Entries[key]
if not _0x8EC8 then return nil, false end
if os.clock() > _0x8EC8.ExpiresAt then
self.Entries[key] = nil
return nil, false
end
return _0x8EC8.Value, true
end
function _0xCA40:Set(key, value, ttlSeconds)
local _0x022E = _0xBE6F:ClampNumber(ttlSeconds, 0.01, 300, 0.25)
self.Entries[key] = {
Value = value,
ExpiresAt = os.clock() + _0x022E
}
return value
end
function _0xCA40:Invalidate(key)
if key then
self.Entries[key] = nil
else
table.clear(self.Entries)
end
endlocal _0x4138 = _0x81CA:RegisterSubsystem("AsyncScheduler", {
ActiveLoops = {}
})
function _0x4138:SpawnOnce(loopKey, intervalSec, fn)
if self.ActiveLoops[loopKey] then return false end
self.ActiveLoops[loopKey] = true
local _0x6CD2 = _0xBE6F:ClampNumber(intervalSec, 0.01, 3600, 0.2)
task.spawn(function()
_0x7F71("AsyncLoop:".. tostring(loopKey), function()
while self.ActiveLoops[loopKey] and not _0x81CA.IsDestroyed do
fn()
task.wait(_0x6CD2)
end
end, function()
self.ActiveLoops[loopKey] = false
end)
end)
return true
end
function _0x4138:Stop(loopKey)
self.ActiveLoops[loopKey] = false
end
_0x81CA:OnCleanup(function()
table.clear(_0x4138.ActiveLoops)
_0xCA40:Invalidate(nil)
end)local _0xD4A7 = _0x81CA:RegisterSubsystem("PerformanceGuard", {
MaxWorkspaceScanPerTick = 1200
})
local function _0x8BC9(gunInstance)
local _0x8C24 = {}
if not _0xBE6F:IsLiveInstance(gunInstance) then return _0x8C24 end
if gunInstance:IsA("BasePart") then
table.insert(_0x8C24, gunInstance)
return _0x8C24
end
local _0x9F17 = gunInstance:FindFirstChild("Handle", true)
if _0x9F17 and _0x9F17:IsA("BasePart") then
table.insert(_0x8C24, _0x9F17)
end
for _0x1370, desc in ipairs(gunInstance:GetDescendants()) do
if desc:IsA("BasePart") and desc ~= _0x9F17 then
table.insert(_0x8C24, desc)
end
end
return _0x8C24
end
local function _0xCDC3(_0xC465, _0x8C24)
if not _0xBE6F:IsLiveInstance(_0xC465) then return end
for _0x1370, _0x38D6 in ipairs(_0x8C24) do
if _0xBE6F:IsLiveInstance(_0x38D6) and _0x38D6:IsA("BasePart") then
if firetouchinterest then
pcall(function()
firetouchinterest(_0xC465, _0x38D6, 0)
task.wait(0.015)
firetouchinterest(_0xC465, _0x38D6, 1)
end)
end
for _0x1370, child in ipairs(_0x38D6:GetDescendants()) do
if child:IsA("ProximityPrompt") and fireproximityprompt then
pcall(function() fireproximityprompt(child) end)
end
end
end
end
end
function _0xD4A7:FindFirstGunDrop()
local _0x6FAF, _0xFD53 = _0xCA40:Get("GunDropPart")
if _0xFD53 and _0xBE6F:IsLiveInstance(_0x6FAF) then
return _0x6FAF
end
local _0x955C = nil
local _0x115E = 0
for _0x1370, v in ipairs(_0x3012:GetDescendants()) do
_0x115E = _0x115E + 1
if v.Name =="GunDrop"then
local _0x8C24 = _0x8BC9(v)
if #_0x8C24 > 0 then
_0x955C = _0x8C24[1]
break
end
end
if _0x115E >= self.MaxWorkspaceScanPerTick then break end
end
if _0x955C then
_0xCA40:Set("GunDropPart", _0x955C, 0.15)
end
return _0x955C
endlocal _0xAF52 ="MeridianHub_MM2_Config_V5.6.json"local _0x75B1 = {
WalkSpeed = 16,
JumpPower = 50,
DashPower = 100,
FOVRadius = 150,
FlySpeed = 16,
FlyMode ="ปกติ",
GunGrabMode ="วาปปืนเข้าตัว",
HitboxSize = 12,
MeleePredictionEnabled = false,
MeleeReachStuds = 11,
ThreatRadarRadius = 28,
SafeGunRescueMargin = 16,
LockFloatingButtons = false,
AutoSaveConfig = true
}
local _0xC1CD = {}
for k, v in pairs(_0x75B1) do _0xC1CD[k] = v end
_0x7F71("ConfigLoad", function()
if readfile and isfile and isfile(_0xAF52) then
local _0xCAD4 = readfile(_0xAF52)
if type(_0xCAD4) =="string"and #_0xCAD4 > 0 then
local _0x4633 = _0x346A:JSONDecode(_0xCAD4)
if type(_0x4633) =="table"then
for k, v in pairs(_0x4633) do
if _0x75B1[k] ~= nil then
if type(_0x75B1[k]) =="number"then
local _0x89A7, _0xA59F = _0xBE6F:IsValidNumber(v, -10000, 10000)
if _0x89A7 then _0xC1CD[k] = _0xA59F end
elseif type(_0x75B1[k]) == type(v) then
_0xC1CD[k] = v
end
end
end
_0xE7FE:Info("Config","Loaded saved profile from ".. _0xAF52)
end
end
end
end, function(_0xCD6F)
_0xE7FE:Warn("ConfigLoad","Using defaults: ".. tostring(_0xCD6F))
end)
local function _0x0064(silent)
_0x7F71("ConfigSave", function()
if writefile then
writefile(_0xAF52, _0x346A:JSONEncode(_0xC1CD))
if not silent then
_0xE7FE:Info("Config","Saved profile to ".. _0xAF52)
end
end
end)
end_0x2166("CleanupExistingGuis", function()
local _0x5971 = {"MeridianApexStructuralContainer","MM2FloatButtonsGui","MeridianLoadingGui","MeridianLangGui","MeridianTracersGui","MeridianToggleHubGui","MeridianNewShootFovGui","MeridianToastGui"}
for _0x1370, guiName in ipairs(_0x5971) do
local _0x7345 = _0xA073:FindFirstChild(guiName)
if _0x7345 then _0x7345:Destroy() end
local _0xA7C5 = _0x2A89:FindFirstChildOfClass("PlayerGui")
if _0xA7C5 then
local _0xFC76 = _0xA7C5:FindFirstChild(guiName)
if _0xFC76 then _0xFC76:Destroy() end
end
end
end)local function _0x3BDB(guiInstance)
pcall(function() guiInstance.Parent = _0xA073 end)
if not guiInstance.Parent then
local _0xA7C5 = _0x2A89:FindFirstChildOfClass("PlayerGui") or _0x2A89:WaitForChild("PlayerGui")
guiInstance.Parent = _0xA7C5
end
end
local function _0x6095(targetObj, dragHandle, checkLockFn)
local _0x9F17 = dragHandle or targetObj
local _0x4F85 = false
local _0x866F = nil
local _0x31E4 = nil
local _0xFCCF = nil
local _0x80E5 = false
_0x81CA:BindConnection(_0x9F17.InputBegan, function(input)
if checkLockFn and checkLockFn() then return end
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
_0x4F85 = true
_0x80E5 = false
_0x866F = input
_0x31E4 = input.Position
_0xFCCF = targetObj.Position
end
end,"DragBegan")
_0x81CA:BindConnection(_0x9A16.InputChanged, function(input)
if not _0x4F85 or input ~= _0x866F then return end
if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
local _0x6B05 = input.Position - _0x31E4
if _0x6B05.Magnitude > 4 then _0x80E5 = true end
local _0x8CF0 = (_0x3012.CurrentCamera and _0x3012.CurrentCamera.ViewportSize) or Vector2.new(1280, 720)
local _0x5A26 = targetObj.AbsoluteSize
local _0xEEA9 = targetObj.AnchorPoint
local _0x435D = (_0xFCCF.X.Scale * _0x8CF0.X) + _0xFCCF.X.Offset + _0x6B05.X
local _0x00B0 = (_0xFCCF.Y.Scale * _0x8CF0.Y) + _0xFCCF.Y.Offset + _0x6B05.Y
local _0xE556 = (_0x5A26.X * _0xEEA9.X) + 8
local _0xBB91 = math.max(_0xE556, _0x8CF0.X - (_0x5A26.X * (1 - _0xEEA9.X)) - 8)
local _0x20AF = (_0x5A26.Y * _0xEEA9.Y) + 8
local _0xAFE5 = math.max(_0x20AF, _0x8CF0.Y - (_0x5A26.Y * (1 - _0xEEA9.Y)) - 8)
local _0x52FF = math.clamp(_0x435D, _0xE556, _0xBB91)
local _0x587B = math.clamp(_0x00B0, _0x20AF, _0xAFE5)
targetObj.Position = UDim2.fromOffset(_0x52FF, _0x587B)
end
end,"DragChanged")
_0x81CA:BindConnection(_0x9A16.InputEnded, function(input)
if input == _0x866F then
_0x4F85 = false
_0x866F = nil
end
end,"DragEnded")
return function()
return _0x80E5
end
end
local _0x7314 = (_0x3012.CurrentCamera and _0x3012.CurrentCamera.ViewportSize) or Vector2.new(1280, 720)
local _0x3A31 = Instance.new("ScreenGui")
_0x3A31.Name ="MeridianApexStructuralContainer"_0x3A31.IgnoreGuiInset = true
_0x3A31.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_0x3A31.Enabled = false
_0x3BDB(_0x3A31)
local _0x6951 = Instance.new("ScreenGui")
_0x6951.Name ="MeridianToastGui"_0x6951.IgnoreGuiInset = true
_0x6951.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_0x6951.DisplayOrder = 220
_0x6951.Enabled = true
_0x3BDB(_0x6951)
local _0x9974 = Instance.new("ScreenGui")
_0x9974.Name ="MM2FloatButtonsGui"_0x9974.IgnoreGuiInset = true
_0x9974.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_0x9974.DisplayOrder = 110
_0x9974.Enabled = false
_0x3BDB(_0x9974)
local _0x9D9E = Instance.new("ScreenGui")
_0x9D9E.Name ="MeridianTracersGui"_0x9D9E.IgnoreGuiInset = true
_0x9D9E.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_0x9D9E.Enabled = false
_0x3BDB(_0x9D9E)
local _0x0DCE = Instance.new("ScreenGui")
_0x0DCE.Name ="MeridianNewShootFovGui"_0x0DCE.IgnoreGuiInset = true
_0x0DCE.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_0x0DCE.Enabled = false
_0x3BDB(_0x0DCE)
_0x81CA:OnCleanup(function()
for _0x1370, g in ipairs({ _0x3A31, _0x6951, _0x9974, _0x9D9E, _0x0DCE }) do
if g and g.Parent then g:Destroy() end
end
end)local _0x7812 = Instance.new("Frame")
_0x7812.Name ="ToastHub"_0x7812.Parent = _0x6951
_0x7812.BackgroundTransparency = 1
_0x7812.Position = UDim2.new(1, -312, 0, 16)
_0x7812.Size = UDim2.new(0, 296, 0, 280)
_0x7812.ZIndex = 50
local _0xDC13 = Instance.new("UIListLayout")
_0xDC13.Parent = _0x7812
_0xDC13.SortOrder = Enum.SortOrder.LayoutOrder
_0xDC13.Padding = UDim.new(0, 6)
_0xDC13.VerticalAlignment = Enum.VerticalAlignment.Top
local function _0x4783(notificationType)
if notificationType =="SUCCESS"then
return Color3.fromRGB(74, 222, 128)
elseif notificationType =="WARNING"then
return Color3.fromRGB(251, 191, 36)
elseif notificationType =="ERROR"then
return Color3.fromRGB(248, 113, 113)
end
return Color3.fromRGB(125, 211, 252)
end
local function _0xE4AF(messageTitle, messageBody, notificationType)
_0xE7FE:Debug("Toast", tostring(messageTitle) .." - ".. tostring(messageBody))
task.spawn(function()
_0x7F71("ChristmasToast", function()
local _0x5E4D = _0x4783(notificationType)
local _0x743E = Instance.new("Frame")
_0x743E.Parent = _0x7812
_0x743E.BackgroundColor3 = Color3.fromRGB(15, 17, 28)
_0x743E.BackgroundTransparency = 0.06
_0x743E.Size = UDim2.new(1, 0, 0, 50)
_0x743E.Position = UDim2.new(1, 40, 0, 0)
_0x743E.ZIndex = 51
Instance.new("UICorner", _0x743E).CornerRadius = UDim.new(0, 10)
local _0xEA54 = Instance.new("Frame")
_0xEA54.Parent = _0x743E
_0xEA54.BackgroundColor3 = _0x5E4D
_0xEA54.BorderSizePixel = 0
_0xEA54.Size = UDim2.new(0, 4, 0.72, 0)
_0xEA54.Position = UDim2.new(0, 0, 0.14, 0)
_0xEA54.ZIndex = 52
Instance.new("UICorner", _0xEA54).CornerRadius = UDim.new(0, 2)
local _0x6539 = Instance.new("UIStroke")
_0x6539.Color = _0x5E4D
_0x6539.Thickness = 1.2
_0x6539.Transparency = 0.35
_0x6539.Parent = _0x743E
local _0xEDB3 = Instance.new("TextLabel")
_0xEDB3.Parent = _0x743E
_0xEDB3.BackgroundTransparency = 1
_0xEDB3.Position = UDim2.new(0, 14, 0, 7)
_0xEDB3.Size = UDim2.new(1, -22, 0, 16)
_0xEDB3.Font = Enum.Font.GothamBold
_0xEDB3.Text = tostring(messageTitle or"SYSTEM") .." // MERIDIAN"_0xEDB3.TextColor3 = _0x5E4D
_0xEDB3.TextSize = 10
_0xEDB3.TextXAlignment = Enum.TextXAlignment.Left
_0xEDB3.ZIndex = 52
local _0xF50A = Instance.new("TextLabel")
_0xF50A.Parent = _0x743E
_0xF50A.BackgroundTransparency = 1
_0xF50A.Position = UDim2.new(0, 14, 0, 24)
_0xF50A.Size = UDim2.new(1, -22, 0, 18)
_0xF50A.Font = Enum.Font.Gotham
_0xF50A.Text = tostring(messageBody or"")
_0xF50A.TextColor3 = Color3.fromRGB(241, 245, 249)
_0xF50A.TextSize = 10
_0xF50A.TextXAlignment = Enum.TextXAlignment.Left
_0xF50A.TextTruncate = Enum.TextTruncate.AtEnd
_0xF50A.ZIndex = 52
_0x1392:Create(_0x743E, TweenInfo.new(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Position = UDim2.new(0, 0, 0, 0) }):Play()
task.wait(1.1)
_0x1392:Create(_0x743E, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Position = UDim2.new(1, 40, 0, 0), BackgroundTransparency = 1 }):Play()
task.wait(0.22)
if _0xBE6F:IsLiveInstance(_0x743E) then
_0x743E:Destroy()
end
end)
end)
endlocal _0x0573 = {
bg = Color3.fromRGB(13, 15, 26),
panel = Color3.fromRGB(21, 24, 40),
panel2 = Color3.fromRGB(30, 35, 56),
pink = Color3.fromRGB(244, 63, 122),
purple = Color3.fromRGB(129, 140, 248),
cyan = Color3.fromRGB(56, 189, 248),
gold = Color3.fromRGB(251, 191, 36),
_0x6EE7 = Color3.fromRGB(248, 250, 252),
sub = Color3.fromRGB(168, 179, 207),
green = Color3.fromRGB(74, 222, 128),
red = Color3.fromRGB(248, 113, 113),
orange = Color3.fromRGB(251, 146, 60),
border = Color3.fromRGB(71, 85, 105),
}
local function _0xA218(_0x66B2, dur, props, style, _0x8F8B)
if not _0xBE6F:IsLiveInstance(_0x66B2) then return end
local _0xA524 = _0x1392:Create(
_0x66B2,
TweenInfo.new(dur or 0.22, style or Enum.EasingStyle.Quint, _0x8F8B or Enum.EasingDirection.Out),
props
)
_0xA524:Play()
return _0xA524
end
local function _0x365A(className, props, parent)
local _0x1EF3 = Instance.new(className)
for k, v in pairs(props or {}) do
_0x1EF3[k] = v
end
if parent then _0x1EF3.Parent = parent end
return _0x1EF3
end
local function _0x5CB8(parent, radius)
return _0x365A("UICorner", { CornerRadius = UDim.new(0, radius or 10) }, parent)
end
local function _0x04F8(parent, _0x7AA6, thickness, transparency)
return _0x365A("UIStroke", {
Color = _0x7AA6 or _0x0573.border,
Thickness = thickness or 1,
Transparency = transparency or 0.35,
ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
}, parent)
end
local function _0x8594(parent, c0, c1, rot)
return _0x365A("UIGradient", {
Color = ColorSequence.new(c0 or _0x0573.pink, c1 or _0x0573.cyan),
Rotation = rot or 0,
}, parent)
end
local function _0x8D02(_0x4B36, x, y)
if not _0xBE6F:IsLiveInstance(_0x4B36) or not _0x4B36.AbsolutePosition then return end
local _0x657D = _0x4B36.AbsolutePosition
local _0x9221 = (typeof(x) =="number") and (x - _0x657D.X) or (_0x4B36.AbsoluteSize.X * 0.5)
local _0xA373 = (typeof(y) =="number") and (y - _0x657D.Y) or (_0x4B36.AbsoluteSize.Y * 0.5)
local _0x60CB = _0x365A("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromOffset(_0x9221, _0xA373),
Size = UDim2.fromOffset(0, 0),
BackgroundColor3 = Color3.new(1, 1, 1),
BackgroundTransparency = 0.78,
ZIndex = (_0x4B36.ZIndex or 6) + 1,
}, _0x4B36)
_0x5CB8(_0x60CB, 999)
local _0xC198 = math.max(_0x4B36.AbsoluteSize.X, _0x4B36.AbsoluteSize.Y) * 2.1
_0xA218(_0x60CB, 0.38, { Size = UDim2.fromOffset(_0xC198, _0xC198), BackgroundTransparency = 1 }, Enum.EasingStyle.Quad)
task.delay(0.4, function()
if _0xBE6F:IsLiveInstance(_0x60CB) then _0x60CB:Destroy() end
end)
end
local function _0xA81B(parentContainer, baseZIndex, isCompact)
local _0x3A70 = baseZIndex or 10
local _0xA712 = _0x365A("Frame", {
Name ="SakuraTenLayerStage",
Size = UDim2.fromScale(1, 1),
BackgroundTransparency = 1,
ClipsDescendants = true,
ZIndex = _0x3A70,
}, parentContainer)local _0x9DC2 = _0x365A("Frame", {
Name ="Layer1_AuroraSky",
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.45),
Size = UDim2.fromScale(1.35, 1.35),
BackgroundColor3 = Color3.new(1, 1, 1),
BackgroundTransparency = 0.78,
BorderSizePixel = 0,
ZIndex = _0x3A70 + 1,
}, _0xA712)
local _0x8A0E = _0x365A("UIGradient", {
Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, Color3.fromRGB(244, 63, 122)),
ColorSequenceKeypoint.new(0.5, Color3.fromRGB(99, 102, 241)),
ColorSequenceKeypoint.new(1, Color3.fromRGB(56, 189, 248)),
}),
Rotation = 25,
}, _0x9DC2)local _0x44DD = isCompact and 72 or 126
local _0x5B6E = _0x365A("Frame", {
Name ="Layer2_MoonHalo",
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(0.78, 0, 0.22, 0),
Size = UDim2.fromOffset(_0x44DD * 1.5, _0x44DD * 1.5),
BackgroundColor3 = Color3.fromRGB(244, 114, 182),
BackgroundTransparency = 0.88,
BorderSizePixel = 0,
ZIndex = _0x3A70 + 2,
}, _0xA712)
_0x5CB8(_0x5B6E, 999)
local _0x20A6 = _0x365A("Frame", {
Name ="Layer2_SakuraMoon",
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.fromOffset(_0x44DD, _0x44DD),
BackgroundColor3 = Color3.fromRGB(255, 241, 242),
BackgroundTransparency = 0.16,
BorderSizePixel = 0,
ZIndex = _0x3A70 + 3,
}, _0x5B6E)
_0x5CB8(_0x20A6, 999)
local _0x235F = _0x04F8(_0x20A6, Color3.fromRGB(244, 114, 182), 2, 0.3)local _0x670A = _0x365A("Frame", {
Name ="Layer3_Starlight",
Size = UDim2.fromScale(1, 1),
BackgroundTransparency = 1,
ZIndex = _0x3A70 + 3,
}, _0xA712)
local _0x2B90 = {}
local _0xFAC3 = isCompact and 10 or 22
for i = 1, _0xFAC3 do
local _0xF988 = math.random(2, 4)
local _0x9DE4 = _0x365A("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(math.random(), 0, math.random() * 0.72, 0),
Size = UDim2.fromOffset(_0xF988, _0xF988),
BackgroundColor3 = (i % 3 == 0) and Color3.fromRGB(125, 211, 252) or Color3.fromRGB(251, 207, 232),
BackgroundTransparency = math.random(2, 7) / 10,
Rotation = 45,
BorderSizePixel = 0,
ZIndex = _0x3A70 + 3,
}, _0x670A)
_0x5CB8(_0x9DE4, 999)
table.insert(_0x2B90, {
_0x66B2 = _0x9DE4,
phase = math.random() * math.pi * 2,
speed = 1.4 + math.random() * 2.0,
baseTr = _0x9DE4.BackgroundTransparency,
})
endlocal _0x9882 = _0x365A("Frame", {
Name ="Layer4_DistantMountain",
AnchorPoint = Vector2.new(0, 1),
Position = UDim2.new(-0.05, 0, 1.04, 0),
Size = UDim2.new(1.1, 0, isCompact and 0.30 or 0.26, 0),
BackgroundColor3 = Color3.fromRGB(17, 24, 39),
BackgroundTransparency = 0.2,
BorderSizePixel = 0,
ZIndex = _0x3A70 + 4,
}, _0xA712)
_0x5CB8(_0x9882, isCompact and 44 or 84)
_0x04F8(_0x9882, Color3.fromRGB(99, 102, 241), 1, 0.7)local _0x84BD = _0x365A("Frame", {
Name ="Layer5_SakuraMist",
Position = UDim2.new(-0.2, 0, 0.54, 0),
Size = UDim2.new(1.4, 0, 0.32, 0),
BackgroundColor3 = Color3.fromRGB(244, 114, 182),
BackgroundTransparency = 0.92,
BorderSizePixel = 0,
ZIndex = _0x3A70 + 5,
}, _0xA712)
_0x5CB8(_0x84BD, 999)local _0xAA03 = _0x365A("Frame", {
Name ="Layer6_SakuraTree",
BackgroundTransparency = 1,
Size = UDim2.fromScale(1, 1),
ZIndex = _0x3A70 + 6,
}, _0xA712)
local _0x330A = _0x365A("Frame", {
Name ="MainTrunk",
AnchorPoint = Vector2.new(0, 1),
Position = UDim2.new(0.05, 0, 1.02, 0),
Size = UDim2.fromOffset(isCompact and 14 or 24, isCompact and 140 or 230),
BackgroundColor3 = Color3.fromRGB(38, 22, 39),
Rotation = -11,
BorderSizePixel = 0,
ZIndex = _0x3A70 + 6,
}, _0xAA03)
_0x5CB8(_0x330A, 10)
_0x04F8(_0x330A, Color3.fromRGB(120, 53, 96), 1, 0.55)
local _0xA92B = {
{ _0x7513 = UDim2.new(0.08, 0, isCompact and 0.66 or 0.62, 0), sz = UDim2.fromOffset(isCompact and 68 or 120, isCompact and 7 or 11), rot = -24 },
{ _0x7513 = UDim2.new(0.11, 0, isCompact and 0.54 or 0.48, 0), sz = UDim2.fromOffset(isCompact and 54 or 96, isCompact and 6 or 9), rot = -36 },
{ _0x7513 = UDim2.new(0.14, 0, isCompact and 0.74 or 0.72, 0), sz = UDim2.fromOffset(isCompact and 48 or 80, isCompact and 6 or 8), rot = -12 },
}
local _0x83D6 = {}
for _0x1370, b in ipairs(_0xA92B) do
local _0xD5BD = _0x365A("Frame", {
Position = b.pos,
Size = b.sz,
BackgroundColor3 = Color3.fromRGB(48, 27, 48),
Rotation = b.rot,
BorderSizePixel = 0,
ZIndex = _0x3A70 + 6,
}, _0xAA03)
_0x5CB8(_0xD5BD, 6)
table.insert(_0x83D6, { _0x66B2 = _0xD5BD, baseRot = b.rot })
endlocal _0x1C25 = _0x365A("Frame", {
Name ="Layer7_SakuraCanopy",
BackgroundTransparency = 1,
Size = UDim2.fromScale(1, 1),
ZIndex = _0x3A70 + 7,
}, _0xA712)
local _0xC39C = {}
local _0x846D = {
Color3.fromRGB(244, 114, 182),
Color3.fromRGB(251, 168, 212),
Color3.fromRGB(236, 72, 153),
Color3.fromRGB(252, 207, 232),
}
local _0xCA0C = {
{ 0.04, 0.56, isCompact and 38 or 68 },
{ 0.11, 0.46, isCompact and 46 or 82 },
{ 0.18, 0.52, isCompact and 36 or 62 },
{ 0.22, 0.39, isCompact and 40 or 72 },
{ 0.08, 0.38, isCompact and 34 or 58 },
{ 0.17, 0.65, isCompact and 30 or 50 },
}
for idx, c in ipairs(_0xCA0C) do
local _0xD1B8 = _0x365A("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(c[1], 0, c[2], 0),
Size = UDim2.fromOffset(c[3], c[3] * 0.72),
BackgroundColor3 = _0x846D[((idx - 1) % #_0x846D) + 1],
BackgroundTransparency = 0.24,
Rotation = math.random(-18, 18),
BorderSizePixel = 0,
ZIndex = _0x3A70 + 7,
}, _0x1C25)
_0x5CB8(_0xD1B8, 999)
_0x04F8(_0xD1B8, Color3.fromRGB(255, 228, 242), 1, 0.6)
table.insert(_0xC39C, {
_0x66B2 = _0xD1B8,
basePos = _0xD1B8.Position,
phase = idx * 0.85,
})
endlocal _0x8CBF = _0x365A("Frame", {
Name ="Layer8_FallingPetals",
Size = UDim2.fromScale(1, 1),
BackgroundTransparency = 1,
ZIndex = _0x3A70 + 8,
}, _0xA712)
local _0x4CDB = {}
local _0x2C34 = isCompact and 10 or 24
for i = 1, _0x2C34 do
local _0x29C5 = math.random(isCompact and 6 or 8, isCompact and 9 or 12)
local _0xDB8E = math.max(4, math.floor(_0x29C5 * 0.65))
local _0xA0B1 = _0x365A("Frame", {
Position = UDim2.new(math.random(), 0, math.random(), 0),
Size = UDim2.fromOffset(_0x29C5, _0xDB8E),
BackgroundColor3 = (i % 3 == 0) and Color3.fromRGB(186, 230, 253) or Color3.fromRGB(244, 114, 182),
BackgroundTransparency = math.random(16, 46) / 100,
Rotation = math.random(0, 360),
BorderSizePixel = 0,
ZIndex = _0x3A70 + 8,
}, _0x8CBF)
_0x5CB8(_0xA0B1, 6)
table.insert(_0x4CDB, {
_0x66B2 = _0xA0B1,
x = math.random(),
y = math.random(),
fallSpeed = 0.08 + math.random() * 0.1,
driftAmp = 0.03 + math.random() * 0.04,
spinSpeed = (math.random() < 0.5 and -1 or 1) * (50 + math.random() * 85),
phase = math.random() * math.pi * 2,
})
endlocal _0xAE9E = _0x365A("Frame", {
Name ="Layer9_LanternSparks",
Size = UDim2.fromScale(1, 1),
BackgroundTransparency = 1,
ZIndex = _0x3A70 + 9,
}, _0xA712)
local _0x1E2D = {}
local _0xD88B = isCompact and 6 or 12
for i = 1, _0xD88B do
local _0xD522 = math.random(isCompact and 4 or 6, isCompact and 7 or 10)
local _0x3BA3 = _0x365A("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(math.random(), 0, math.random(), 0),
Size = UDim2.fromOffset(_0xD522, _0xD522),
BackgroundColor3 = (i % 2 == 0) and Color3.fromRGB(251, 191, 36) or Color3.fromRGB(244, 114, 182),
BackgroundTransparency = 0.42,
BorderSizePixel = 0,
ZIndex = _0x3A70 + 9,
}, _0xAE9E)
_0x5CB8(_0x3BA3, 999)
table.insert(_0x1E2D, {
_0x66B2 = _0x3BA3,
x = math.random(),
y = math.random(),
riseSpeed = 0.05 + math.random() * 0.07,
phase = math.random() * math.pi * 2,
})
endlocal _0x7DED = _0x365A("Frame", {
Name ="Layer10_TopVignette",
Size = UDim2.fromScale(1, 1),
BackgroundColor3 = Color3.new(1, 1, 1),
BackgroundTransparency = 0.88,
BorderSizePixel = 0,
ZIndex = _0x3A70 + 10,
}, _0xA712)
_0x365A("UIGradient", {
Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 0.3),
NumberSequenceKeypoint.new(0.5, 0.94),
NumberSequenceKeypoint.new(1, 0.25),
}),
Rotation = 90,
}, _0x7DED)
local _0xA567 = true
local _0x62D1 = _0x81CA:BindConnection(_0x2296.RenderStepped, function(dt)
if not _0xA567 or not _0xBE6F:IsLiveInstance(_0xA712) then return end
local _0x7C48 = os.clock()
_0x8A0E.Rotation = (_0x7C48 * 12) % 360
_0x8A0E.Offset = Vector2.new(math.sin(_0x7C48 * 0.65) * 0.2, math.cos(_0x7C48 * 0.45) * 0.12)
local _0xF367 = 1 + math.sin(_0x7C48 * 1.6) * 0.035
_0x5B6E.Size = UDim2.fromOffset(_0x44DD * 1.5 * _0xF367, _0x44DD * 1.5 * _0xF367)
_0x235F.Transparency = 0.24 + (math.sin(_0x7C48 * 2.0) + 1) * 0.14
for _0x1370, _0xFF0A in ipairs(_0x2B90) do
local _0x56B3 = (math.sin(_0x7C48 * _0xFF0A.speed + _0xFF0A.phase) + 1) * 0.5
_0xFF0A.obj.BackgroundTransparency = math.clamp(_0xFF0A.baseTr - _0x56B3 * 0.32 + (1 - _0x56B3) * 0.18, 0.08, 0.95)
end
_0x84BD.Position = UDim2.new(-0.18 + math.sin(_0x7C48 * 0.4) * 0.05, 0, 0.54 + math.cos(_0x7C48 * 0.65) * 0.02, 0)
for idx, _0xD5BD in ipairs(_0x83D6) do
_0xD5BD.obj.Rotation = _0xD5BD.baseRot + math.sin(_0x7C48 * 1.4 + idx) * 2.0
end
for _0x1370, _0xD1B8 in ipairs(_0xC39C) do
local _0x6519 = math.sin(_0x7C48 * 1.2 + _0xD1B8.phase) * 0.007
local _0x83F2 = math.cos(_0x7C48 * 1.6 + _0xD1B8.phase) * 0.005
_0xD1B8.obj.Position = UDim2.new(_0xD1B8.basePos.X.Scale + _0x6519, 0, _0xD1B8.basePos.Y.Scale + _0x83F2, 0)
end
for _0x1370, pt in ipairs(_0x4CDB) do
pt.y = pt.y + pt.fallSpeed * dt
if pt.y > 1.08 then
pt.y = -0.08
pt.x = math.random()
end
local _0x77DD = math.sin(_0x7C48 * 2.0 + pt.phase) * pt.driftAmp
pt.obj.Position = UDim2.new(math.clamp(pt.x + _0x77DD, -0.05, 1.05), 0, pt.y, 0)
pt.obj.Rotation = (pt.obj.Rotation + pt.spinSpeed * dt) % 360
end
for _0x1370, _0x3BA3 in ipairs(_0x1E2D) do
_0x3BA3.y = _0x3BA3.y - _0x3BA3.riseSpeed * dt
if _0x3BA3.y < -0.08 then
_0x3BA3.y = 1.08
_0x3BA3.x = math.random()
end
local _0xF648 = math.cos(_0x7C48 * 1.5 + _0x3BA3.phase) * 0.022
_0x3BA3.obj.Position = UDim2.new(math.clamp(_0x3BA3.x + _0xF648, 0.02, 0.98), 0, _0x3BA3.y, 0)
end
end,"SakuraStageLoop")
return {
Stage = _0xA712,
Destroy = function()
_0xA567 = false
if _0x62D1 and _0x62D1.Connected then _0x62D1:Disconnect() end
if _0xBE6F:IsLiveInstance(_0xA712) then _0xA712:Destroy() end
end
}
endlocal _0x7AF7 = _0x365A("ScreenGui", {
Name ="MeridianLoadingGui",
IgnoreGuiInset = true,
ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
DisplayOrder = 150,
}, nil)
_0x3BDB(_0x7AF7)
local _0x59A3 = _0x365A("Frame", {
Name ="SakuraNightBackdrop",
Size = UDim2.fromScale(1, 1),
BackgroundColor3 = Color3.fromRGB(13, 15, 26),
BorderSizePixel = 0,
ZIndex = 100,
}, _0x7AF7)
_0x365A("UIGradient", {
Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, Color3.fromRGB(28, 22, 48)),
ColorSequenceKeypoint.new(0.55, Color3.fromRGB(16, 19, 34)),
ColorSequenceKeypoint.new(1, Color3.fromRGB(10, 12, 22)),
}),
Rotation = 135,
}, _0x59A3)
local _0x70E3 = _0xA81B(_0x59A3, 101, false)
local _0x1BD3 = _0x365A("Frame", {
Name ="SakuraLoadingCard",
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.fromOffset(math.min(436, _0x7314.X - 32), 232),
BackgroundColor3 = Color3.fromRGB(19, 22, 38),
BackgroundTransparency = 0.1,
ZIndex = 115,
}, _0x59A3)
_0x5CB8(_0x1BD3, 16)
local _0x87BB = _0x04F8(_0x1BD3, Color3.new(1, 1, 1), 1.8, 0.15)
_0x8594(_0x87BB, _0x0573.pink, _0x0573.cyan, 45)
local _0x1271 = _0x365A("TextLabel", {
BackgroundTransparency = 1,
Position = UDim2.fromOffset(22, 18),
Size = UDim2.new(1, -44, 0, 26),
Font = Enum.Font.GothamBlack,
Text ="MERIDIAN HUB // V5.6 APEX BALANCED",
TextColor3 = Color3.new(1, 1, 1),
TextSize = 14,
TextXAlignment = Enum.TextXAlignment.Left,
TextTruncate = Enum.TextTruncate.AtEnd,
ZIndex = 116,
}, _0x1BD3)
_0x8594(_0x1271, _0x0573.pink, _0x0573.cyan, 0)
local _0x5732 = _0x365A("TextLabel", {
BackgroundTransparency = 1,
Position = UDim2.fromOffset(22, 46),
Size = UDim2.new(1, -44, 0, 32),
Font = Enum.Font.Gotham,
Text ="กำลังเตรียมแกนกลาง Kernel, ระบบตรวจจับภัยคุกคาม และจัดองค์ประกอบอินเทอร์เฟซ...",
TextColor3 = _0x0573.sub,
TextSize = 11,
TextWrapped = true,
TextXAlignment = Enum.TextXAlignment.Left,
ZIndex = 116,
}, _0x1BD3)
local _0xF2E0 = _0x365A("Frame", {
BackgroundColor3 = Color3.fromRGB(11, 13, 24),
Position = UDim2.new(0, 22, 0, 90),
Size = UDim2.new(1, -44, 0, 26),
ZIndex = 116,
}, _0x1BD3)
_0x5CB8(_0xF2E0, 9)
_0x04F8(_0xF2E0, _0x0573.border, 1, 0.35)
local _0xF28E = _0x365A("Frame", {
BackgroundColor3 = Color3.new(1, 1, 1),
Size = UDim2.new(0, 0, 1, 0),
ZIndex = 117,
}, _0xF2E0)
_0x5CB8(_0xF28E, 9)
_0x8594(_0xF28E, _0x0573.pink, _0x0573.cyan, 0)
local _0x1731 = _0x365A("TextLabel", {
BackgroundTransparency = 1,
Size = UDim2.fromScale(1, 1),
Font = Enum.Font.GothamBold,
Text ="0%",
TextColor3 = Color3.new(1, 1, 1),
TextSize = 12,
ZIndex = 118,
}, _0xF2E0)
local _0x9431 = _0x365A("TextButton", {
BackgroundColor3 = _0x0573.panel2,
BackgroundTransparency = 0.12,
Position = UDim2.new(0, 22, 0, 130),
Size = UDim2.new(1, -44, 0, 36),
Font = Enum.Font.GothamBold,
Text ="ข้ามขั้นตอนการโหลดทันที (Skip Initialization)",
TextColor3 = _0x0573.cyan,
TextSize = 11,
AutoButtonColor = false,
ZIndex = 116,
}, _0x1BD3)
_0x5CB8(_0x9431, 9)
_0x04F8(_0x9431, _0x0573.cyan, 1.2, 0.35)
_0x365A("TextLabel", {
BackgroundTransparency = 1,
Position = UDim2.fromOffset(22, 174),
Size = UDim2.new(1, -44, 0, 42),
Font = Enum.Font.Gotham,
Text ="Zero-Leak Signal Architecture • Auto-Sync Profile • Clamped Touch Controls\nสามารถกดข้ามได้ทันทีโดยไม่กระทบการตั้งค่า",
TextColor3 = _0x0573.sub,
TextSize = 10,
TextWrapped = true,
TextXAlignment = Enum.TextXAlignment.Left,
ZIndex = 116,
}, _0x1BD3)
local _0x1D6E = false
_0x9431.MouseButton1Click:Connect(function()
_0x1D6E = true
end)
_0x7F71("LoadingProgressBarV56", function()
local _0x390C = 2.2
local _0x6FF5 = os.clock()
while not _0x1D6E do
local _0x7F83 = os.clock() - _0x6FF5
local _0x8C5E = math.clamp(_0x7F83 / _0x390C, 0, 1)
local _0xD78F = math.floor(_0x8C5E * 100)
_0xF28E.Size = UDim2.new(_0x8C5E, 0, 1, 0)
_0x1731.Text = _0xD78F .."%"if _0xD78F < 35 then
_0x5732.Text ="กำลังจัดองค์ประกอบฉาก 10 เลเยอร์และตรวจสอบความเสถียรของระบบ..."elseif _0xD78F < 75 then
_0x5732.Text ="กำลังซิงค์โปรไฟล์การตั้งค่าและระบบคำนวณระยะดักหน้าแบบเรียลไทม์..."else
_0x5732.Text ="พร้อมเปิดใช้งานหน้าต่างเลือกภาษาและแดชบอร์ดหลัก..."end
if _0x8C5E >= 1 then break end
task.wait(0.03)
end
if _0x70E3 and _0x70E3.Destroy then _0x70E3.Destroy() end
if _0xBE6F:IsLiveInstance(_0x7AF7) then _0x7AF7:Destroy() end
end)local _0xF61D ="TH"local _0x8F86 = _0x365A("ScreenGui", {
Name ="MeridianLangGui",
IgnoreGuiInset = true,
ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
DisplayOrder = 140,
}, nil)
_0x3BDB(_0x8F86)
local _0x1D12 = _0x365A("Frame", {
BackgroundColor3 = Color3.fromRGB(13, 15, 26),
Size = UDim2.fromScale(1, 1),
BorderSizePixel = 0,
ZIndex = 100,
}, _0x8F86)
_0x365A("UIGradient", {
Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, Color3.fromRGB(28, 22, 48)),
ColorSequenceKeypoint.new(1, Color3.fromRGB(10, 12, 22)),
}),
Rotation = 120,
}, _0x1D12)
local _0xF005 = _0xA81B(_0x1D12, 101, false)
local _0xFA29 = _0x365A("Frame", {
BackgroundColor3 = Color3.fromRGB(19, 22, 38),
BackgroundTransparency = 0.1,
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.fromOffset(math.min(416, _0x7314.X - 32), 240),
ZIndex = 115,
}, _0x1D12)
_0x5CB8(_0xFA29, 16)
local _0x102F = _0x04F8(_0xFA29, Color3.new(1, 1, 1), 1.8, 0.15)
_0x8594(_0x102F, _0x0573.pink, _0x0573.cyan, 45)
local _0xFFA4 = _0x365A("TextLabel", {
BackgroundTransparency = 1,
Position = UDim2.fromOffset(22, 20),
Size = UDim2.new(1, -44, 0, 26),
Font = Enum.Font.GothamBlack,
Text ="LANGUAGE SELECTION // เลือกภาษาใช้งาน",
TextColor3 = Color3.new(1, 1, 1),
TextSize = 14,
TextXAlignment = Enum.TextXAlignment.Left,
ZIndex = 116,
}, _0xFA29)
_0x8594(_0xFFA4, _0x0573.pink, _0x0573.cyan, 0)
_0x365A("TextLabel", {
BackgroundTransparency = 1,
Position = UDim2.fromOffset(22, 48),
Size = UDim2.new(1, -44, 0, 20),
Font = Enum.Font.Gotham,
Text ="กรุณาเลือกภาษาสำหรับอินเทอร์เฟซ Meridian Hub V5.6:",
TextColor3 = _0x0573.sub,
TextSize = 11,
TextXAlignment = Enum.TextXAlignment.Left,
ZIndex = 116,
}, _0xFA29)
local _0xC67E = _0x365A("TextButton", {
BackgroundColor3 = _0x0573.panel2,
BackgroundTransparency = 0.12,
Position = UDim2.new(0, 22, 0, 84),
Size = UDim2.new(1, -44, 0, 48),
Font = Enum.Font.GothamBold,
Text ="ภาษาไทย (Thai)",
TextColor3 = Color3.new(1, 1, 1),
TextSize = 13,
AutoButtonColor = false,
ClipsDescendants = true,
ZIndex = 116,
}, _0xFA29)
_0x5CB8(_0xC67E, 10)
_0x04F8(_0xC67E, _0x0573.pink, 1.4, 0.25)
local _0x4471 = _0x365A("TextButton", {
BackgroundColor3 = _0x0573.panel2,
BackgroundTransparency = 0.12,
Position = UDim2.new(0, 22, 0, 146),
Size = UDim2.new(1, -44, 0, 48),
Font = Enum.Font.GothamBold,
Text ="English (English)",
TextColor3 = Color3.new(1, 1, 1),
TextSize = 13,
AutoButtonColor = false,
ClipsDescendants = true,
ZIndex = 116,
}, _0xFA29)
_0x5CB8(_0x4471, 10)
_0x04F8(_0x4471, _0x0573.cyan, 1.4, 0.25)
local _0x9934 = false
local function _0xC2D3(langCode, x, y)
if _0x9934 then return end
_0xF61D = langCode
_0x8D02(langCode =="TH"and _0xC67E or _0x4471, x, y)
_0x9934 = true
task.delay(0.1, function()
if _0xF005 and _0xF005.Destroy then _0xF005.Destroy() end
if _0xBE6F:IsLiveInstance(_0x8F86) then _0x8F86:Destroy() end
end)
_0xE7FE:Info("Language","Selected ".. tostring(langCode))
end
_0xC67E.MouseButton1Click:Connect(function(x, y) _0xC2D3("TH", x, y) end)
_0x4471.MouseButton1Click:Connect(function(x, y) _0xC2D3("EN", x, y) end)
repeat task.wait(0.03) until _0x9934
_0x3A31.Enabled = true
_0x9974.Enabled = true
_0x9D9E.Enabled = true
_0x0DCE.Enabled = truelocal _0x0BD4 = {
TH = {
hubTitle ="MERIDIAN HUB // V5.6 APEX BALANCED",
hideUI ="ซ่อนหน้าต่าง",
showUIToast ="เปิดใช้งานหน้าต่างหลักเรียบร้อยแล้ว",
hideUIToast ="ย่อหน้าต่างหลักเป็นปุ่มควบคุมลอยเรียบร้อยแล้ว",
_0xE31F ="เมนูหลัก",
_0xFCBC ="ระบบตรวจจับ",
_0x9709 ="นายอำเภอ",
_0x98F0 ="ฆาตรกร",
_0xFF39 ="ระบบวาร์ป",
_0x73D8 ="ฟาร์มของขวัญ",
_0x390E ="บันทึกการอัปเดต",
_0x8FC9 ="ตั้งค่าและระบบ",
_0x8C8E ="คู่มือการใช้งาน",mMoveHead ="การปรับแต่งการเคลื่อนไหวและสมดุล",
mWalk ="ความเร็วในการเคลื่อนที่ (WalkSpeed)",
mJump ="แรงกระโดดตัวละคร (JumpPower)",
mInfJump ="กระโดดต่อเนื่องไม่จำกัด (Infinite Jump)",
mDashHead ="ระบบพุ่งตัวเชิงโมเมนตัมและพรีเซ็ตบทบาท",
mDashToggle ="ปุ่มลอยพุ่งตัวเชิงยุทธวิธี (Tactical Dash)",
mDashPower ="ระยะและแรงพุ่งตัว (Dash Power)",
mPresetSheriff ="โหมดเตรียมพร้อม: นายอำเภอ (FOV + ออโต้เก็บปืน)",
mPresetMurder ="โหมดเตรียมพร้อม: ฆาตรกร (Smart Melee + Hitbox)",
mPresetFarm ="โหมดเตรียมพร้อม: ฟาร์มของขวัญปลอดภัย (Safe Speed + Anti-AFK)",
mUtilHead ="ระบบป้องกัน การเอาตัวรอด และประสิทธิภาพ",
mWalkThrough ="เดินผ่านตัวละครผู้เล่นอื่น (Walk Through)",
mAntiFling ="ระบบป้องกันแรงเหวี่ยงและตกนอกขอบเขต (Anti-Fling)",
mThreatAlert ="ระบบแจ้งเตือนเมื่อฆาตรกรเข้าใกล้ (Proximity Alert)",
mThreatRadius ="ระยะแจ้งเตือนภัยคุกคาม (Studs)",
mFullbright ="ปรับความสว่างสภาพแวดล้อมสูงสุด (Fullbright)",
mNoclip ="ทะลุสิ่งกีดขวางทั่วพื้นที่ (Global Noclip)",
mFpsBoost ="เพิ่มประสิทธิภาพเฟรมเรตและลดเอฟเฟกต์หนัก (FPS Boost)",espHead ="ระบบแสดงผลตำแหน่งและบทบาท (Role & Item ESP)",
_0xF55A ="แสดงผู้เล่นทั่วไป (Innocent)",
espMurder ="แสดงผู้เล่นฆาตรกร (Murderer)",
_0xD813 ="แสดงผู้เล่นนายอำเภอ (Sheriff / Gun)",
_0x1B80 ="แสดงตำแหน่งปืนที่ตกบนพื้น (GunDrop ESP)",
_0x95E7 ="แสดงเส้นนำสายตาไปยังเป้าหมาย (Tracer Lines)",
_0x4621 ="แสดงกรอบเน้นตัวละคร (Highlight Outline)",gunHead ="ระบบปฏิบัติการนายอำเภอและการเก็บอาวุธ",
gunGrabMode ="รูปแบบการเก็บอาวุธที่ตกบนพื้น",
gunGrabBtn ="ปุ่มลอยเก็บอาวุธฉุกเฉิน",
gunShootBtn ="ปุ่มลอยยิงดักหน้าความแม่นยำสูง (Pro Aimbot)",
gunNewShootHead ="ระบบเล็งและยิงศีรษะในกรอบ FOV (FOV Head-Lock)",
gunNewShootToggle ="ยิงแบบใหม่",
gunNewShootFov ="รัศมีกรอบเล็ง FOV (10 - 1000)",
gunAutoGrabToggle ="เก็บอาวุธตกพื้นอัตโนมัติ (Auto Grab Gun)",
gunSafeRescueToggle ="ประเมินระยะปลอดภัยก่อนเก็บปืน (Smart Gun Rescue)",
gunSafeMargin ="ระยะปลอดภัยห่างจากฆาตรกร (Studs)",
gunAutoFovShootToggle ="ยิงดักหน้าอัตโนมัติเมื่อเป้าหมายอยู่ในกรอบ FOV",
gunCamSnapHead ="ระบบจัดแนวกล้องอัตโนมัติ (Camera Snap)",
gunCamSnapBtn ="ปุ่มลอยจัดแนวกล้องและยิงเป้าหมาย",murdHead ="การขยายขอบเขตปะทะ (Hitbox Extender)",
murdHitbox ="ขนาดขอบเขตปะทะของเป้าหมาย (Hitbox Size)",
murdMeleeHead ="ระบบโจมตีระยะประชิดอัจฉริยะ (Smart Melee)",
murdMeleeToggle ="โจมตีระยะประชิดอัตโนมัติเมื่อเป้าหมายเข้าระยะ",
murdMeleeFaceTarget ="หันทิศตัวละครเข้าหาเป้าหมายในระยะฟันอัตโนมัติ",
murdMeleeReach ="ระยะตรวจจับการโจมตีประชิด (Studs)",
murdLegacyNoticeTitle ="หมายเหตุ: ระงับระบบปามีดดักหน้าเดิม",
murdLegacyNoticeDesc ="ระบบนี้มุ่งเน้นความเสถียรและความแม่นยำของการโจมตีระยะประชิดและการขยายขอบเขตปะทะเป็นหลัก",
murdMassHead ="ระบบจัดการเป้าหมายแบบกลุ่ม (Mass Engagement)",
murdKillAll ="ดำเนินการจัดการเป้าหมายทั้งหมดทันที",
murdAutoKill ="ดำเนินการจัดการเป้าหมายทั้งหมดต่อเนื่อง",tpHead ="การเคลื่อนย้ายตำแหน่งไปยังบทบาทสำคัญ",
tpSheriff ="เคลื่อนย้ายไปยังตำแหน่งนายอำเภอ",
tpMurder ="เคลื่อนย้ายไปยังตำแหน่งฆาตรกร",
tpFriendHead ="การเคลื่อนย้ายไปยังผู้เล่นที่ระบุ",
tpDropdown ="รายชื่อผู้เล่นในเซสชัน",
tpButton ="เคลื่อนย้ายไปยังผู้เล่นที่เลือก",farmHead ="ระบบเก็บสะสมไอเทมอีเว้นท์อย่างต่อเนื่อง",
farmWarnTitle ="ข้อควรระวังด้านความปลอดภัย",
farmWarnDesc ="แนะนำให้กำหนดความเร็วไม่เกิน 19 เพื่อรักษาเสถียรภาพและลดความเสี่ยงต่อการตรวจจับ",
farmSpeed ="ความเร็วในการเคลื่อนที่เก็บไอเทม",
farmMode ="รูปแบบการจัดท่าทางตัวละคร",
farmReset ="รีเซ็ตตัวละครอัตโนมัติเมื่อเก็บไอเทมครบชุด",
farmToggle ="เริ่มการทำงานระบบเก็บไอเทมอัตโนมัติ",
farmSecHead ="ระบบรักษาสถานะการเชื่อมต่อ",
farmAntiAfk ="ป้องกันการตัดการเชื่อมต่อจากสถานะไม่เคลื่อนไหว (Anti-AFK)",upHead ="บันทึกการพัฒนาเวอร์ชัน V5.6 Apex Balanced",
up1Title ="การยกระดับอินเทอร์เฟซและสัดส่วนการจัดวาง",
up1Desc ="ปรับสัดส่วนหน้าต่าง แถบเมนูด้านซ้าย การ์ดข้อมูล และปุ่มควบคุมให้เป็นระเบียบ อ่านง่าย และใช้ถ้อยคำที่เป็นทางการชัดเจนยิ่งขึ้น",
up2Title ="ระบบสมดุลเชิงยุทธวิธี (Proximity Alert, Smart Gun Rescue & Face Target)",
up2Desc ="เพิ่มระบบแจ้งเตือนระยะฆาตรกรเข้าใกล้ ระบบประเมินระยะปลอดภัยก่อนเก็บปืน และการหันทิศตัวละครเข้าหาเป้าหมายในระยะฟัน",
up3Title ="พรีเซ็ตบทบาทแบบกดครั้งเดียวและการจัดเรียงปุ่มลอย",
up3Desc ="เพิ่มปุ่มเตรียมพร้อมตามบทบาท (นายอำเภอ / ฆาตรกร / ฟาร์มของขวัญ) และปุ่มจัดเรียงปุ่มลอยบนหน้าจออัตโนมัติ",cfgHead ="การจัดการโปรไฟล์การตั้งค่าและปุ่มควบคุมลอย",
cfgLockFloat ="ล็อกตำแหน่งปุ่มควบคุมลอยทั้งหมดบนหน้าจอ",
cfgArrangeFloat ="จัดเรียงตำแหน่งปุ่มควบคุมลอยให้เป็นระเบียบอัตโนมัติ",
cfgAutoSave ="บันทึกการเปลี่ยนแปลงการตั้งค่าอัตโนมัติ",
cfgSave ="บันทึกการตั้งค่าปัจจุบันลงไฟล์ทันที",
cfgReset ="คืนค่าการตั้งค่าเริ่มต้นทั้งหมด",
cfgDiagHead ="การวินิจฉัยสถานะระบบและการทำงาน (Diagnostics)",
cfgRefreshDiag ="อัปเดตข้อมูลสถานะระบบและบันทึกการทำงานล่าสุด",guHead ="แนวทางการใช้งาน MERIDIAN HUB V5.6",
gu1Title ="1. การจัดการหน้าต่างและปุ่มควบคุมลอย",
gu1Desc ="สามารถลากส่วนหัวเพื่อย้ายตำแหน่งหน้าต่าง กดปุ่มพับเพื่อย่อส่วนเนื้อหา หรือกดซ่อนหน้าต่างเพื่อเรียกใช้ปุ่มลอยที่มุมล่างซ้าย",
gu2Title ="2. การใช้งานโหมดนายอำเภอและระบบ FOV Head-Lock",
gu2Desc ="เปิดใช้งาน 'ยิงแบบใหม่' เพื่อแสดงกรอบ FOV บนหน้าจอ ระบบจะคำนวณตำแหน่งศีรษะเป้าหมายโดยพิจารณาค่าปิง เฟรมเรต และสิ่งกีดขวาง",
gu3Title ="3. การใช้งานโหมดฆาตรกรและระบบป้องกันภัยคุกคาม",
gu3Desc ="เปิดใช้งานระบบโจมตีประชิดอัจฉริยะร่วมกับการหันทิศเข้าหาเป้าหมาย และตั้งค่าระยะแจ้งเตือนภัยคุกคามเพื่อเพิ่มความได้เปรียบในรอบเกม"},
EN = {
hubTitle ="MERIDIAN HUB // V5.6 APEX BALANCED",
hideUI ="Hide Window",
showUIToast ="Main interface restored",
hideUIToast ="Minimized to floating control button",
_0xE31F ="Main Menu",
_0xFCBC ="Detection ESP",
_0x9709 ="Sheriff",
_0x98F0 ="Murderer",
_0xFF39 ="Teleport",
_0x73D8 ="Event Farm",
_0x390E ="Update Log",
_0x8FC9 ="Settings & Sys",
_0x8C8E ="User Guide",mMoveHead ="Movement & Locomotion Balance",
mWalk ="Movement Speed (WalkSpeed)",
mJump ="Jump Force (JumpPower)",
mInfJump ="Continuous Jump (Infinite Jump)",
mDashHead ="Momentum Dash & Role Presets",
mDashToggle ="Tactical Dash Floating Button",
mDashPower ="Dash Impulse Power",
mPresetSheriff ="Preset: Sheriff Ready (FOV + Auto Grab)",
mPresetMurder ="Preset: Murderer Ready (Smart Melee + Hitbox)",
mPresetFarm ="Preset: Safe Event Farm (Safe Speed + Anti-AFK)",
mUtilHead ="Survival, Threat Awareness & Performance",
mWalkThrough ="Pass Through Other Players",
mAntiFling ="Anti-Fling & Boundary Guard",
mThreatAlert ="Proximity Threat Alert (Murderer Near)",
mThreatRadius ="Threat Detection Radius (Studs)",
mFullbright ="Maximum Environment Lighting (Fullbright)",
mNoclip ="Global Collision Bypass (Noclip)",
mFpsBoost ="Frame Rate Optimization (FPS Boost)",espHead ="Role & Dropped Weapon Detection",
_0xF55A ="Show Innocent Players",
espMurder ="Show Murderer Player",
_0xD813 ="Show Sheriff / Armed Player",
_0x1B80 ="Show Dropped Weapon (GunDrop ESP)",
_0x95E7 ="Target Sightlines (Tracer Lines)",
_0x4621 ="Character Highlight Outline",gunHead ="Sheriff Operations & Weapon Retrieval",
gunGrabMode ="Weapon Retrieval Mode",
gunGrabBtn ="Emergency Weapon Grab Button",
gunShootBtn ="High-Precision Lead Shot (Pro Aimbot)",
gunNewShootHead ="FOV Head-Lock Targeting System",
gunNewShootToggle ="ยิงแบบใหม่",
gunNewShootFov ="FOV Targeting Radius (10 - 1000)",
gunAutoGrabToggle ="Automatic Dropped Weapon Retrieval",
gunSafeRescueToggle ="Safe Distance Check Before Retrieval",
gunSafeMargin ="Minimum Safe Distance from Murderer (Studs)",
gunAutoFovShootToggle ="Automatic Lead Shot When Target in FOV",
gunCamSnapHead ="Camera Alignment & Engagement",
gunCamSnapBtn ="Camera Align & Fire Button",murdHead ="Hitbox Extender",
murdHitbox ="Target Collision Size (Hitbox Size)",
murdMeleeHead ="Smart Close-Quarters Melee",
murdMeleeToggle ="Auto Melee Attack Within Range",
murdMeleeFaceTarget ="Auto-Face Target Within Melee Range",
murdMeleeReach ="Close-Quarters Trigger Reach (Studs)",
murdLegacyNoticeTitle ="Notice: Legacy Knife Throw Suspended",
murdLegacyNoticeDesc ="This release prioritizes close-quarters melee consistency, target alignment, and hitbox reliability.",
murdMassHead ="Multi-Target Engagement",
murdKillAll ="Engage All Targets Immediately",
murdAutoKill ="Continuous Multi-Target Engagement",tpHead ="Role Position Teleport",
tpSheriff ="Teleport to Sheriff",
tpMurder ="Teleport to Murderer",
tpFriendHead ="Targeted Player Teleport",
tpDropdown ="Active Session Players",
tpButton ="Teleport to Selected Player",farmHead ="Automated Event Item Collection",
farmWarnTitle ="Operational Safety Advisory",
farmWarnDesc ="Keep movement speed at or below 19 to maintain stability and minimize detection risk.",
farmSpeed ="Collection Flight Speed",
farmMode ="Character Posture Mode",
farmReset ="Auto-Reset Character After Collection Cycle",
farmToggle ="Start Automated Item Collection",
farmSecHead ="Session Continuity",
farmAntiAfk ="Idle Disconnect Prevention (Anti-AFK)",upHead ="Release Notes // V5.6 Apex Balanced",
up1Title ="Refined Interface Hierarchy & Formal Terminology",
up1Desc ="Upgraded window proportions, sidebar navigation, cards, and formal Thai/English labels for cleaner readability.",
up2Title ="Tactical Balance Systems",
up2Desc ="Added Proximity Threat Alert, Smart Gun Rescue safety check, and auto-facing melee alignment.",
up3Title ="One-Tap Role Presets & Auto-Arrange Floating Controls",
up3Desc ="Added instant role presets and one-click floating button arrangement.",cfgHead ="Configuration Profile & Floating Controls",
cfgLockFloat ="Lock All Floating Control Positions",
cfgArrangeFloat ="Auto-Arrange Floating Controls Cleanly",
cfgAutoSave ="Auto-Save Configuration Changes",
cfgSave ="Save Current Configuration Now",
cfgReset ="Restore Default Settings",
cfgDiagHead ="System Diagnostics & Telemetry",
cfgRefreshDiag ="Refresh System Telemetry & Recent Logs",guHead ="MERIDIAN HUB V5.6 User Guide",
gu1Title ="1. Window & Floating Control Management",
gu1Desc ="Drag the header to reposition the window, collapse with the minimize button, or hide to the bottom-left pill.",
gu2Title ="2. Sheriff Operations & FOV Head-Lock",
gu2Desc ="Enable 'ยิงแบบใหม่' to display the FOV ring with ping, frame rate, and line-of-sight compensation.",
gu3Title ="3. Murderer Melee & Threat Awareness",
gu3Desc ="Combine auto melee and target alignment with proximity threat alerts for balanced round control."}
}
local _0x9002 = _0x0BD4[_0xF61D]local _0xB91E = Vector2.new(math.min(620, math.max(344, _0x7314.X - 24)), math.min(438, math.max(296, _0x7314.Y - 28)))
local _0xBE98 = 50
local _0x0745 = false
local _0x7899 = true
local _0x9CBB = _0x365A("Frame", {
Name ="MeridianPrimaryInterface",
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromOffset(_0x7314.X * 0.5, _0x7314.Y * 0.5),
Size = UDim2.fromOffset(_0xB91E.X, _0xB91E.Y),
BackgroundColor3 = _0x0573.bg,
BackgroundTransparency = 0.03,
Visible = true,
Active = true,
ZIndex = 5,
}, _0x3A31)
_0x5CB8(_0x9CBB, 16)
local _0xF87B = _0x365A("UIScale", { Scale = 1 }, _0x9CBB)
local _0x6857 = _0x365A("UIStroke", {
Color = Color3.new(1, 1, 1),
Thickness = 2,
Transparency = 0.12,
}, _0x9CBB)
local _0xCC41 = _0x365A("UIGradient", {
Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, _0x0573.pink),
ColorSequenceKeypoint.new(0.5, _0x0573.purple),
ColorSequenceKeypoint.new(1, _0x0573.cyan),
}),
Rotation = 0,
}, _0x6857)
_0x81CA:BindConnection(_0x2296.Heartbeat, function(dt)
if _0xCC41 and _0xCC41.Parent then
_0xCC41.Rotation = (_0xCC41.Rotation + dt * 42) % 360
end
end,"BorderGradientSpin")
local _0x088C = _0xA81B(_0x9CBB, 5, true)
_0x5CB8(_0x088C.Stage, 16)
local _0x7FFB = _0x365A("Frame", {
Name ="HeaderPanel",
Size = UDim2.new(1, 0, 0, _0xBE98),
BackgroundColor3 = _0x0573.panel,
BackgroundTransparency = 0.18,
ZIndex = 20,
}, _0x9CBB)
_0x5CB8(_0x7FFB, 16)
_0x365A("Frame", {
Position = UDim2.new(0, 0, 0.68, 0),
Size = UDim2.new(1, 0, 0.32, 0),
BackgroundColor3 = _0x0573.panel,
BackgroundTransparency = 0.18,
BorderSizePixel = 0,
ZIndex = 20,
}, _0x7FFB)_0x365A("Frame", {
Position = UDim2.new(0, 12, 1, -1),
Size = UDim2.new(1, -24, 0, 1),
BackgroundColor3 = _0x0573.border,
BackgroundTransparency = 0.55,
BorderSizePixel = 0,
ZIndex = 21,
}, _0x7FFB)
local _0xB78F = _0x365A("Frame", {
Position = UDim2.fromOffset(14, 13),
Size = UDim2.fromOffset(6, 24),
BackgroundColor3 = Color3.new(1, 1, 1),
BorderSizePixel = 0,
ZIndex = 21,
}, _0x7FFB)
_0x5CB8(_0xB78F, 3)
_0x8594(_0xB78F, _0x0573.pink, _0x0573.cyan, 90)
local _0x8C3D = _0x365A("TextLabel", {
BackgroundTransparency = 1,
Position = UDim2.fromOffset(28, 0),
Size = UDim2.new(1, -172, 1, 0),
Font = Enum.Font.GothamBold,
Text = _0x9002.hubTitle,
TextColor3 = Color3.new(1, 1, 1),
TextSize = 13,
TextXAlignment = Enum.TextXAlignment.Left,
TextTruncate = Enum.TextTruncate.AtEnd,
ZIndex = 21,
}, _0x7FFB)
_0x8594(_0x8C3D, _0x0573.pink, _0x0573.cyan, 0)
local _0x6988 = _0x365A("TextButton", {
Name ="MinimizeBtn",
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, -106, 0.5, 0),
Size = UDim2.fromOffset(30, 28),
BackgroundColor3 = _0x0573.panel2,
AutoButtonColor = false,
Font = Enum.Font.GothamBold,
Text ="—",
TextColor3 = _0x0573.text,
TextSize = 14,
ZIndex = 21,
}, _0x7FFB)
_0x5CB8(_0x6988, 8)
_0x04F8(_0x6988, _0x0573.border, 1, 0.35)
local _0x2793 = _0x365A("TextButton", {
Name ="HideBtn",
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, -12, 0.5, 0),
Size = UDim2.fromOffset(86, 28),
BackgroundColor3 = _0x0573.red,
BackgroundTransparency = 0.14,
AutoButtonColor = false,
Font = Enum.Font.GothamBold,
Text = _0x9002.hideUI,
TextColor3 = Color3.new(1, 1, 1),
TextSize = 10,
ZIndex = 21,
}, _0x7FFB)
_0x5CB8(_0x2793, 8)_0x6095(_0x9CBB, _0x7FFB, nil)local _0x6FE1 = math.clamp(math.floor(_0xB91E.X * 0.30), 144, 184)
local _0xA342 = _0x365A("Frame", {
Name ="LeftSidebar",
Position = UDim2.fromOffset(10, _0xBE98 + 8),
Size = UDim2.new(0, _0x6FE1, 1, -(_0xBE98 + 18)),
BackgroundColor3 = _0x0573.panel,
BackgroundTransparency = 0.22,
ZIndex = 20,
}, _0x9CBB)
_0x5CB8(_0xA342, 12)
_0x04F8(_0xA342, _0x0573.border, 1, 0.45)
local _0x0721 = _0x365A("ImageLabel", {
Position = UDim2.fromOffset(10, 10),
Size = UDim2.fromOffset(40, 40),
BackgroundColor3 = _0x0573.panel2,
Image ="rbxassetid://0",
ZIndex = 21,
}, _0xA342)
_0x5CB8(_0x0721, 20)
local _0xA3B1 = _0x04F8(_0x0721, Color3.new(1, 1, 1), 1.8, 0.15)
_0x8594(_0xA3B1, _0x0573.pink, _0x0573.cyan, 45)
task.spawn(function()
_0x7F71("LoadUserThumbnail", function()
local _0x5C22, _0xFD53 = _0xCA40:Get("PlayerHeadshot_".. tostring(_0x2A89.UserId))
if _0xFD53 and _0x5C22 then
_0x0721.Image = _0x5C22
return
end
local _0x3516, _0x7BD6 = _0x4220:GetUserThumbnailAsync(_0x2A89.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
if _0x7BD6 and _0x3516 then
_0x0721.Image = _0x3516
_0xCA40:Set("PlayerHeadshot_".. tostring(_0x2A89.UserId), _0x3516, 300)
end
end)
end)
_0x365A("TextLabel", {
BackgroundTransparency = 1,
Position = UDim2.fromOffset(56, 10),
Size = UDim2.new(1, -62, 0, 17),
Font = Enum.Font.GothamBold,
Text ="@".. _0x2A89.Name,
TextColor3 = _0x0573.text,
TextSize = 10,
TextTruncate = Enum.TextTruncate.AtEnd,
TextXAlignment = Enum.TextXAlignment.Left,
ZIndex = 21,
}, _0xA342)
_0x365A("TextLabel", {
BackgroundTransparency = 1,
Position = UDim2.fromOffset(56, 27),
Size = UDim2.new(1, -62, 0, 17),
Font = Enum.Font.Gotham,
Text = _0x2A89.DisplayName,
TextColor3 = _0x0573.cyan,
TextSize = 10,
TextTruncate = Enum.TextTruncate.AtEnd,
TextXAlignment = Enum.TextXAlignment.Left,
ZIndex = 21,
}, _0xA342)
local _0x36F1 = _0x365A("Frame", {
BackgroundColor3 = _0x0573.bg,
Position = UDim2.fromOffset(10, 58),
Size = UDim2.new(1, -20, 0, 18),
ZIndex = 21,
}, _0xA342)
_0x5CB8(_0x36F1, 6)
_0x04F8(_0x36F1, _0x0573.border, 1, 0.45)
local _0x98E9 = _0x365A("Frame", {
BackgroundColor3 = Color3.new(1, 1, 1),
Size = UDim2.new(1, 0, 1, 0),
ZIndex = 22,
}, _0x36F1)
_0x5CB8(_0x98E9, 6)
_0x8594(_0x98E9, _0x0573.pink, _0x0573.cyan, 0)
local _0xD21A = _0x365A("TextLabel", {
BackgroundTransparency = 1,
Size = UDim2.new(1, 0, 1, 0),
Font = Enum.Font.GothamBold,
Text ="HP: 100 / 100",
TextColor3 = Color3.new(1, 1, 1),
TextSize = 10,
ZIndex = 23,
}, _0x36F1)
_0x4138:SpawnOnce("HealthMonitorLoop", 0.2, function()
_0x2166("HealthMonitorTick", function()
local _0x4FB9 = _0x2A89.Character
if _0x4FB9 then
local _0x0611 = _0x4FB9:FindFirstChildOfClass("Humanoid")
if _0x0611 then
local _0xD3D3 = math.floor(_0x0611.Health)
local _0x262C = math.max(1, math.floor(_0x0611.MaxHealth))
_0xD21A.Text = string.format("HP: %d / %d", _0xD3D3, _0x262C)
_0x98E9.Size = UDim2.new(math.clamp(_0xD3D3 / _0x262C, 0, 1), 0, 1, 0)
end
end
end)
end)
local _0xF566 = _0x365A("ScrollingFrame", {
BackgroundTransparency = 1,
Position = UDim2.fromOffset(10, 84),
Size = UDim2.new(1, -20, 1, -94),
CanvasSize = UDim2.new(0, 0, 0, 0),
AutomaticCanvasSize = Enum.AutomaticSize.Y,
ScrollBarThickness = 3,
ScrollBarImageColor3 = _0x0573.pink,
BorderSizePixel = 0,
ZIndex = 21,
}, _0xA342)
_0x365A("UIListLayout", {
SortOrder = Enum.SortOrder.LayoutOrder,
Padding = UDim.new(0, 5),
}, _0xF566)local _0x272B = _0x365A("Frame", {
BackgroundTransparency = 1,
Position = UDim2.fromOffset(_0x6FE1 + 20, _0xBE98 + 8),
Size = UDim2.new(1, -(_0x6FE1 + 30), 1, -(_0xBE98 + 18)),
ZIndex = 20,
}, _0x9CBB)
local _0x6748 = {}
local _0x9B56 = {}
local _0x06CF = nil
local function _0x7DF8()
if _0xC1CD.AutoSaveConfig then
_0x0064(true)
end
end
local function _0xFC86(tabName)
local _0x680F = _0x365A("ScrollingFrame", {
Name = tostring(tabName) .."_Page",
BackgroundTransparency = 1,
Size = UDim2.fromScale(1, 1),
CanvasSize = UDim2.new(0, 0, 0, 0),
AutomaticCanvasSize = Enum.AutomaticSize.Y,
ScrollBarThickness = 3,
ScrollBarImageColor3 = _0x0573.pink,
BorderSizePixel = 0,
Visible = false,
ZIndex = 20,
}, _0x272B)
_0x365A("UIListLayout", {
SortOrder = Enum.SortOrder.LayoutOrder,
Padding = UDim.new(0, 8),
}, _0x680F)
_0x365A("UIPadding", {
PaddingTop = UDim.new(0, 2),
PaddingBottom = UDim.new(0, 12),
PaddingRight = UDim.new(0, 6),
}, _0x680F)
_0x6748[tabName] = _0x680F
local _0xD14B = _0x365A("TextButton", {
BackgroundColor3 = _0x0573.panel2,
BackgroundTransparency = 0.22,
Size = UDim2.new(1, 0, 0, 34),
Font = Enum.Font.GothamBold,
Text ="  ".. tostring(tabName),
TextColor3 = _0x0573.sub,
TextSize = 11,
TextXAlignment = Enum.TextXAlignment.Left,
TextTruncate = Enum.TextTruncate.AtEnd,
AutoButtonColor = false,
ClipsDescendants = true,
ZIndex = 21,
}, _0xF566)
_0x5CB8(_0xD14B, 8)
_0x04F8(_0xD14B, _0x0573.border, 1, 0.5)
_0x9B56[tabName] = _0xD14B
_0xD14B.MouseButton1Click:Connect(function(x, y)
_0x7F71("SwitchTab:".. tostring(tabName), function()
_0x8D02(_0xD14B, x, y)
_0x06CF = tabName
for name, page in pairs(_0x6748) do
page.Visible = (name == tabName)
end
for name, _0x4B36 in pairs(_0x9B56) do
if name == tabName then
_0xA218(_0x4B36, 0.2, { BackgroundColor3 = _0x0573.pink, BackgroundTransparency = 0.06, TextColor3 = Color3.new(1, 1, 1) })
else
_0xA218(_0x4B36, 0.2, { BackgroundColor3 = _0x0573.panel2, BackgroundTransparency = 0.22, TextColor3 = _0x0573.sub })
end
end
end)
end)
if not _0x06CF then
_0x06CF = tabName
_0x680F.Visible = true
_0xD14B.BackgroundColor3 = _0x0573.pink
_0xD14B.BackgroundTransparency = 0.06
_0xD14B.TextColor3 = Color3.new(1, 1, 1)
end
return _0x680F
end
local function _0xCC53(parent, _0x6EE7)
local _0xB93B = _0x365A("Frame", {
BackgroundTransparency = 1,
Size = UDim2.new(1, 0, 0, 22),
ZIndex = 20,
}, parent)
_0x365A("Frame", {
Position = UDim2.new(0, 0, 0.5, -5),
Size = UDim2.fromOffset(3, 10),
BackgroundColor3 = _0x0573.cyan,
BorderSizePixel = 0,
ZIndex = 21,
}, _0xB93B)
_0x365A("TextLabel", {
BackgroundTransparency = 1,
Position = UDim2.fromOffset(9, 0),
Size = UDim2.new(1, -9, 1, 0),
Font = Enum.Font.GothamBold,
Text = tostring(_0x6EE7 or""),
TextColor3 = _0x0573.text,
TextSize = 11,
TextXAlignment = Enum.TextXAlignment.Left,
TextTruncate = Enum.TextTruncate.AtEnd,
ZIndex = 21,
}, _0xB93B)
return _0xB93B
end
local function _0x8685(parent, title, desc)
local _0xCE97 = _0x365A("Frame", {
BackgroundColor3 = _0x0573.panel,
BackgroundTransparency = 0.22,
Size = UDim2.new(1, 0, 0, 56),
AutomaticSize = Enum.AutomaticSize.Y,
ZIndex = 20,
}, parent)
_0x5CB8(_0xCE97, 10)
_0x04F8(_0xCE97, _0x0573.border, 1, 0.45)
_0x365A("UIPadding", {
PaddingTop = UDim.new(0, 7),
PaddingBottom = UDim.new(0, 8),
PaddingLeft = UDim.new(0, 12),
PaddingRight = UDim.new(0, 12),
}, _0xCE97)
_0x365A("TextLabel", {
BackgroundTransparency = 1,
Size = UDim2.new(1, 0, 0, 16),
Font = Enum.Font.GothamBold,
Text = tostring(title or""),
TextColor3 = _0x0573.cyan,
TextSize = 11,
TextXAlignment = Enum.TextXAlignment.Left,
TextTruncate = Enum.TextTruncate.AtEnd,
ZIndex = 21,
}, _0xCE97)
local _0x3E6D = _0x365A("TextLabel", {
BackgroundTransparency = 1,
Position = UDim2.fromOffset(0, 18),
Size = UDim2.new(1, 0, 0, 24),
AutomaticSize = Enum.AutomaticSize.Y,
Font = Enum.Font.Gotham,
Text = tostring(desc or""),
TextColor3 = _0x0573.sub,
TextSize = 10,
TextWrapped = true,
TextXAlignment = Enum.TextXAlignment.Left,
TextYAlignment = Enum.TextYAlignment.Top,
ZIndex = 21,
}, _0xCE97)
return _0xCE97, _0x3E6D
end
local function _0xF651(parent, _0x6EE7, callback)
local _0x4B36 = _0x365A("TextButton", {
BackgroundColor3 = _0x0573.panel2,
BackgroundTransparency = 0.20,
Size = UDim2.new(1, 0, 0, 38),
Font = Enum.Font.GothamBold,
Text ="  ".. tostring(_0x6EE7 or""),
TextColor3 = _0x0573.text,
TextSize = 11,
TextXAlignment = Enum.TextXAlignment.Left,
TextTruncate = Enum.TextTruncate.AtEnd,
AutoButtonColor = false,
ClipsDescendants = true,
ZIndex = 20,
}, parent)
_0x5CB8(_0x4B36, 9)
local _0xFF0A = _0x04F8(_0x4B36, _0x0573.border, 1, 0.45)
_0x4B36.MouseEnter:Connect(function()
_0xA218(_0x4B36, 0.16, { BackgroundTransparency = 0.06 })
_0xA218(_0xFF0A, 0.16, { Color = _0x0573.cyan, Transparency = 0.15 })
end)
_0x4B36.MouseLeave:Connect(function()
_0xA218(_0x4B36, 0.16, { BackgroundTransparency = 0.20 })
_0xA218(_0xFF0A, 0.16, { Color = _0x0573.border, Transparency = 0.45 })
end)
_0x4B36.MouseButton1Click:Connect(function(x, y)
_0x8D02(_0x4B36, x, y)
if callback then
_0x7F71("ButtonCallback:".. tostring(_0x6EE7), function()
callback(_0x4B36)
end)
end
end)
return _0x4B36
end
local function _0x0A5A(parent, _0x6EE7, defaultState, callback)
local _0xD653 = defaultState and true or false
local _0x4B36 = _0x365A("TextButton", {
BackgroundColor3 = _0xD653 and _0x0573.pink or _0x0573.panel2,
BackgroundTransparency = _0xD653 and 0.06 or 0.22,
Size = UDim2.new(1, 0, 0, 38),
Font = Enum.Font.GothamBold,
Text = _0xD653 and ("  [ เปิดใช้งาน ] ".. tostring(_0x6EE7 or"")) or ("  [ ปิดใช้งาน ] ".. tostring(_0x6EE7 or"")),
TextColor3 = _0xD653 and Color3.new(1, 1, 1) or _0x0573.text,
TextSize = 11,
TextXAlignment = Enum.TextXAlignment.Left,
TextTruncate = Enum.TextTruncate.AtEnd,
AutoButtonColor = false,
ClipsDescendants = true,
ZIndex = 20,
}, parent)
_0x5CB8(_0x4B36, 9)
_0x04F8(_0x4B36, _0xD653 and _0x0573.cyan or _0x0573.border, 1, 0.4)
_0x4B36.MouseButton1Click:Connect(function(x, y)
_0x7F71("ToggleButton:".. tostring(_0x6EE7), function()
_0x8D02(_0x4B36, x, y)
_0xD653 = not _0xD653
if _0xD653 then
_0xA218(_0x4B36, 0.2, { BackgroundColor3 = _0x0573.pink, BackgroundTransparency = 0.06, TextColor3 = Color3.new(1, 1, 1) })
_0x4B36.Text ="  [ เปิดใช้งาน ] ".. tostring(_0x6EE7 or"")
else
_0xA218(_0x4B36, 0.2, { BackgroundColor3 = _0x0573.panel2, BackgroundTransparency = 0.22, TextColor3 = _0x0573.text })
_0x4B36.Text ="  [ ปิดใช้งาน ] ".. tostring(_0x6EE7 or"")
end
if callback then callback(_0xD653) end
_0x7DF8()
end)
end)
return _0x4B36
end
local function _0xB119(parent, _0x6EE7, defaultVal, callback)
local _0x4740 = false
local _0xBEBE = defaultVal or 0
local _0xCE97 = _0x365A("Frame", {
BackgroundColor3 = _0x0573.panel2,
BackgroundTransparency = 0.22,
Size = UDim2.new(1, 0, 0, 40),
ZIndex = 20,
}, parent)
_0x5CB8(_0xCE97, 9)
_0x04F8(_0xCE97, _0x0573.border, 1, 0.45)
local _0xD343 = _0x365A("TextButton", {
BackgroundTransparency = 1,
Size = UDim2.new(1, -76, 1, 0),
Font = Enum.Font.GothamBold,
Text ="  [ ปิดใช้งาน ] ".. tostring(_0x6EE7 or""),
TextColor3 = _0x0573.text,
TextSize = 11,
TextXAlignment = Enum.TextXAlignment.Left,
TextTruncate = Enum.TextTruncate.AtEnd,
AutoButtonColor = false,
ZIndex = 21,
}, _0xCE97)
local _0x3945 = _0x365A("TextBox", {
BackgroundColor3 = _0x0573.bg,
Size = UDim2.new(0, 60, 0, 26),
Position = UDim2.new(1, -68, 0.5, -13),
Font = Enum.Font.GothamBold,
Text = tostring(defaultVal or""),
TextColor3 = _0x0573.cyan,
TextSize = 11,
ZIndex = 21,
}, _0xCE97)
_0x5CB8(_0x3945, 7)
_0x04F8(_0x3945, _0x0573.border, 1, 0.35)
_0xD343.MouseButton1Click:Connect(function()
_0x7F71("ToggleWithInputClick:".. tostring(_0x6EE7), function()
_0x4740 = not _0x4740
if _0x4740 then
_0xA218(_0xCE97, 0.2, { BackgroundColor3 = _0x0573.pink, BackgroundTransparency = 0.06 })
_0xD343.Text ="  [ เปิดใช้งาน ] ".. tostring(_0x6EE7 or"")
_0xD343.TextColor3 = Color3.new(1, 1, 1)
_0x3945.TextColor3 = Color3.new(1, 1, 1)
else
_0xA218(_0xCE97, 0.2, { BackgroundColor3 = _0x0573.panel2, BackgroundTransparency = 0.22 })
_0xD343.Text ="  [ ปิดใช้งาน ] ".. tostring(_0x6EE7 or"")
_0xD343.TextColor3 = _0x0573.text
_0x3945.TextColor3 = _0x0573.cyan
end
if callback then callback(_0x4740, _0xBEBE) end
_0x7DF8()
end)
end)
_0x3945.FocusLost:Connect(function()
_0x7F71("ToggleWithInputFocusLost:".. tostring(_0x6EE7), function()
local _0x1F94, _0x725B = _0xBE6F:IsValidNumber(_0x3945.Text, -100000, 100000)
if _0x1F94 and _0x725B then
_0xBEBE = _0x725B
if callback then callback(_0x4740, _0xBEBE) end
_0x7DF8()
_0xE4AF("SUCCESS","อัปเดตค่าเป็น ".. tostring(_0xBEBE),"SUCCESS")
else
_0x3945.Text = tostring(_0xBEBE)
end
end)
end)
end
local function _0xCBF3(parent, title, minVal, maxVal, defaultVal, callback)
local _0x6C91 = defaultVal or minVal
local _0xCE97 = _0x365A("Frame", {
BackgroundColor3 = _0x0573.panel2,
BackgroundTransparency = 0.22,
Size = UDim2.new(1, 0, 0, 52),
ZIndex = 20,
}, parent)
_0x5CB8(_0xCE97, 9)
_0x04F8(_0xCE97, _0x0573.border, 1, 0.45)
local _0xEA64 = _0x365A("TextLabel", {
BackgroundTransparency = 1,
Position = UDim2.fromOffset(12, 6),
Size = UDim2.new(1, -94, 0, 18),
Font = Enum.Font.GothamBold,
Text = string.format("%s: [%d]", tostring(title or""), _0x6C91),
TextColor3 = _0x0573.text,
TextSize = 11,
TextXAlignment = Enum.TextXAlignment.Left,
TextTruncate = Enum.TextTruncate.AtEnd,
ZIndex = 21,
}, _0xCE97)
local _0x0B84 = _0x365A("Frame", {
BackgroundColor3 = _0x0573.bg,
Position = UDim2.fromOffset(12, 32),
Size = UDim2.new(1, -98, 0, 8),
ZIndex = 21,
}, _0xCE97)
_0x5CB8(_0x0B84, 4)
local _0x32DA = math.clamp((_0x6C91 - minVal) / math.max(1, maxVal - minVal), 0, 1)
local _0x3898 = _0x365A("Frame", {
BackgroundColor3 = Color3.new(1, 1, 1),
Size = UDim2.new(_0x32DA, 0, 1, 0),
ZIndex = 22,
}, _0x0B84)
_0x5CB8(_0x3898, 4)
_0x8594(_0x3898, _0x0573.pink, _0x0573.cyan, 0)
local _0x3945 = _0x365A("TextBox", {
BackgroundColor3 = _0x0573.bg,
Size = UDim2.new(0, 66, 0, 26),
Position = UDim2.new(1, -76, 0.5, -13),
Font = Enum.Font.GothamBold,
Text = tostring(_0x6C91),
TextColor3 = _0x0573.cyan,
TextSize = 11,
ZIndex = 21,
}, _0xCE97)
_0x5CB8(_0x3945, 7)
_0x04F8(_0x3945, _0x0573.border, 1, 0.35)
local function _0xABF4(_0x34D7)
local _0x725B = math.clamp(math.floor(_0x34D7), minVal, maxVal)
_0x6C91 = _0x725B
_0x3945.Text = tostring(_0x725B)
_0xEA64.Text = string.format("%s: [%d]", tostring(title or""), _0x725B)
local _0xBCA9 = math.clamp((_0x725B - minVal) / math.max(1, maxVal - minVal), 0, 1)
_0xA218(_0x3898, 0.15, { Size = UDim2.new(_0xBCA9, 0, 1, 0) })
if callback then callback(_0x725B) end
_0x7DF8()
end
_0x3945.FocusLost:Connect(function()
_0x7F71("SliderFocusLost:".. tostring(title), function()
local _0x1F94, _0x34D7 = _0xBE6F:IsValidNumber(_0x3945.Text, nil, nil)
if _0x1F94 and _0x34D7 then
_0xABF4(_0x34D7)
else
_0x3945.Text = tostring(_0x6C91)
end
end)
end)
local _0xC885 = false
local function _0xCD39(_0x9221)
local _0x657D = _0x0B84.AbsolutePosition.X
local _0x4844 = math.max(1, _0x0B84.AbsoluteSize.X)
local _0xBCA9 = math.clamp((_0x9221 - _0x657D) / _0x4844, 0, 1)
local _0xCAFD = minVal + (maxVal - minVal) * _0xBCA9
_0xABF4(_0xCAFD)
end
_0x0B84.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
_0xC885 = true
_0xCD39(input.Position.X)
end
end)
_0x81CA:BindConnection(_0x9A16.InputChanged, function(input)
if _0xC885 and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
_0xCD39(input.Position.X)
end
end,"SliderDrag")
_0x81CA:BindConnection(_0x9A16.InputEnded, function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
_0xC885 = false
end
end,"SliderDragEnd")
end
local function _0xABD5(parent, title, options, defaultVal, callback)
local _0xCE97 = _0x365A("Frame", {
BackgroundColor3 = _0x0573.panel2,
BackgroundTransparency = 0.22,
Size = UDim2.new(1, 0, 0, 38),
ZIndex = 20,
}, parent)
_0x5CB8(_0xCE97, 9)
_0x04F8(_0xCE97, _0x0573.border, 1, 0.45)
local _0x4B36 = _0x365A("TextButton", {
BackgroundTransparency = 1,
Size = UDim2.new(1, 0, 1, 0),
Font = Enum.Font.GothamBold,
Text = string.format("  %s: < %s >", tostring(title or""), tostring(defaultVal or"None")),
TextColor3 = _0x0573.cyan,
TextSize = 11,
TextXAlignment = Enum.TextXAlignment.Left,
TextTruncate = Enum.TextTruncate.AtEnd,
AutoButtonColor = false,
ClipsDescendants = true,
ZIndex = 21,
}, _0xCE97)
local _0x95FE = 1
options = options or {}
for i, opt in ipairs(options) do
if opt == defaultVal then _0x95FE = i break end
end
local _0xA9CD = {}
function _0xA9CD:Refresh(newOptions)
options = newOptions or {}
if #options > 0 then
_0x95FE = math.clamp(_0x95FE, 1, #options)
local _0xB7C9 = options[_0x95FE]
_0x4B36.Text = string.format("  %s: < %s >", tostring(title or""), tostring(_0xB7C9))
if callback then callback(_0xB7C9) end
else
_0x95FE = 1
_0x4B36.Text = string.format("  %s: < None >", tostring(title or""))
if callback then callback(nil) end
end
end
_0x4B36.MouseButton1Click:Connect(function(x, y)
_0x7F71("DropdownClick:".. tostring(title), function()
_0x8D02(_0x4B36, x, y)
if #options == 0 then return end
_0x95FE = _0x95FE + 1
if _0x95FE > #options then _0x95FE = 1 end
local _0xB7C9 = options[_0x95FE]
_0x4B36.Text = string.format("  %s: < %s >", tostring(title or""), tostring(_0xB7C9))
if callback then callback(_0xB7C9) end
_0x7DF8()
end)
end)
return _0xA9CD
endlocal _0x8CE9 = {}
local function _0xB821()
_0x2166("ArrangeFloatingButtons", function()
local _0x8CF0 = (_0x3012.CurrentCamera and _0x3012.CurrentCamera.ViewportSize) or Vector2.new(1280, 720)
local _0xF0C4 = 152
local _0x802C = 44
local _0x2994 = 12
local _0x2BED = 64
local _0x28A4 = 8
local _0xF55C = math.max(1, math.floor((_0x8CF0.Y - _0x2BED - 72) / (_0x802C + _0x28A4)))
local _0x8864 = 0
for _0x1370, _0x615B in ipairs(_0x8CE9) do
if _0xBE6F:IsLiveInstance(_0x615B) then
local _0x4E03 = math.floor(_0x8864 / _0xF55C)
local _0xB93B = _0x8864 % _0xF55C
local _0x8C5F = math.clamp(_0x2994 + _0x4E03 * (_0xF0C4 + 8), 8, math.max(8, _0x8CF0.X - _0xF0C4 - 8))
local _0x8701 = math.clamp(_0x2BED + _0xB93B * (_0x802C + _0x28A4), 8, math.max(8, _0x8CF0.Y - _0x802C - 8))
_0xA218(_0x615B, 0.22, { Position = UDim2.fromOffset(_0x8C5F, _0x8701) })
_0x8864 = _0x8864 + 1
end
end
end)
end
local function _0xC053(parent, _0x6EE7, defaultPos, themeColor, borderColor, callback, onToggleStateChanged)
local _0x193D = tostring(_0x6EE7 or"Button")
local _0x4B36 = _0x365A("TextButton", {
BackgroundColor3 = _0x0573.panel2,
BackgroundTransparency = 0.22,
Size = UDim2.new(1, 0, 0, 38),
Font = Enum.Font.GothamBold,
Text ="  [ ปิดใช้งาน ] ".. _0x193D,
TextColor3 = _0x0573.text,
TextSize = 11,
TextXAlignment = Enum.TextXAlignment.Left,
TextTruncate = Enum.TextTruncate.AtEnd,
AutoButtonColor = false,
ClipsDescendants = true,
ZIndex = 20,
}, parent)
_0x5CB8(_0x4B36, 9)
_0x04F8(_0x4B36, borderColor or _0x0573.border, 1, 0.45)
local _0x4740 = false
local _0x9CDA = nil
local function _0x5597()
if _0x9CDA then
for i = #_0x8CE9, 1, -1 do
if _0x8CE9[i] == _0x9CDA then
table.remove(_0x8CE9, i)
end
end
_0x2166("RemoveFloatBtn", function()
_0x9CDA:Destroy()
end)
_0x9CDA = nil
end
end
local function _0xECE9()
_0x5597()
local _0x8CF0 = (_0x3012.CurrentCamera and _0x3012.CurrentCamera.ViewportSize) or Vector2.new(1280, 720)
local _0xAAC8 = defaultPos or UDim2.new(0.05, 0, 0.2, 0)
local _0x7E9D = math.clamp((_0xAAC8.X.Scale * _0x8CF0.X) + _0xAAC8.X.Offset, 8, math.max(8, _0x8CF0.X - 160))
local _0x2BED = math.clamp((_0xAAC8.Y.Scale * _0x8CF0.Y) + _0xAAC8.Y.Offset, 8, math.max(8, _0x8CF0.Y - 54))
local _0x615B = _0x365A("TextButton", {
Name ="Float_".. _0x193D,
BackgroundColor3 = _0x0573.bg,
BackgroundTransparency = 0.06,
Size = UDim2.fromOffset(152, 44),
Position = UDim2.fromOffset(_0x7E9D, _0x2BED),
Font = Enum.Font.GothamBold,
Text = _0x193D,
TextColor3 = Color3.new(1, 1, 1),
TextSize = 11,
TextTruncate = Enum.TextTruncate.AtEnd,
Active = true,
ZIndex = 100,
}, _0x9974)
_0x5CB8(_0x615B, 12)
_0x04F8(_0x615B, borderColor or _0x0573.pink, 1.8, 0.15)
local _0x094C = _0x6095(_0x615B, _0x615B, function()
return _0xC1CD.LockFloatingButtons
end)
_0x615B.MouseButton1Click:Connect(function()
if _0x094C and _0x094C() then return end
if callback then
_0x7F71("FloatBtnClick:".. _0x193D, function()
callback(_0x615B)
end)
end
end)
_0x9CDA = _0x615B
table.insert(_0x8CE9, _0x615B)
end
_0x4B36.MouseButton1Click:Connect(function(x, y)
_0x7F71("FloatingToggleClick:".. _0x193D, function()
_0x8D02(_0x4B36, x, y)
_0x4740 = not _0x4740
if _0x4740 then
_0xA218(_0x4B36, 0.2, { BackgroundColor3 = themeColor or _0x0573.pink, BackgroundTransparency = 0.06, TextColor3 = Color3.new(1, 1, 1) })
_0x4B36.Text ="  [ เปิดใช้งาน ] ".. _0x193D
_0xECE9()
if onToggleStateChanged then onToggleStateChanged(true) end
_0xE4AF("SUCCESS","เปิดใช้งานปุ่มลอย [".. _0x193D .."]","SUCCESS")
else
_0xA218(_0x4B36, 0.2, { BackgroundColor3 = _0x0573.panel2, BackgroundTransparency = 0.22, TextColor3 = _0x0573.text })
_0x4B36.Text ="  [ ปิดใช้งาน ] ".. _0x193D
_0x5597()
if onToggleStateChanged then onToggleStateChanged(false) end
_0xE4AF("WARNING","ปิดใช้งานปุ่มลอย [".. _0x193D .."]","WARNING")
end
end)
end)
return _0x4B36
endlocal _0x208E = 0
local _0x9600 = 0
local _0x959E = 60
_0x81CA:BindConnection(_0x2296.RenderStepped, function(dt)
_0x208E = _0x208E + dt
_0x9600 = _0x9600 + 1
if _0x208E >= 0.25 then
_0x959E = math.max(1, math.floor(_0x9600 / _0x208E))
_0x208E = 0
_0x9600 = 0
end
end,"FpsCounter")local _0xE31F = _0xFC86(_0x9002.tabMain)
_0xCC53(_0xE31F, _0x9002.mMoveHead)
local _0x4E2A = false
local _0xFB4E = _0xC1CD.WalkSpeed
local _0x07BB = false
local _0xDD4B = _0xC1CD.JumpPower
local _0x0CDD = false
_0xB119(_0xE31F, _0x9002.mWalk, _0xFB4E, function(_0xD653, value)
_0x4E2A = _0xD653
_0xFB4E = value
_0xC1CD.WalkSpeed = value
end)
_0xB119(_0xE31F, _0x9002.mJump, _0xDD4B, function(_0xD653, value)
_0x07BB = _0xD653
_0xDD4B = value
_0xC1CD.JumpPower = value
end)
_0x0A5A(_0xE31F, _0x9002.mInfJump, false, function(_0xD653)
_0x0CDD = _0xD653
end)
_0xCC53(_0xE31F, _0x9002.mDashHead)
local _0x9DA3 = _0xC1CD.DashPower
_0xCBF3(_0xE31F, _0x9002.mDashPower, 1, 1000, _0x9DA3, function(v)
_0x9DA3 = v
_0xC1CD.DashPower = v
end)
_0xC053(_0xE31F, _0x9002.mDashToggle, UDim2.new(0.05, 0, 0.35, 0), Color3.fromRGB(99, 102, 241), Color3.fromRGB(165, 180, 252), function()
_0x7F71("ProDashAction", function()
local _0x4FB9 = _0x2A89.Character
if _0x4FB9 and _0x4FB9:FindFirstChild("HumanoidRootPart") then
local _0x52C8 = _0x4FB9.HumanoidRootPart
local _0xE99C = _0x585F.CFrame.LookVector
local _0x21A0 = Vector3.new(_0xE99C.X, 0, _0xE99C.Z)
_0x21A0 = (_0x21A0.Magnitude > 0.01) and _0x21A0.Unit or _0x52C8.CFrame.LookVector
local _0x1619 = _0x9DA3 / 4
local _0x8DC5 = RaycastParams.new()
_0x8DC5.FilterType = Enum.RaycastFilterType.Blacklist
_0x8DC5.FilterDescendantsInstances = { _0x4FB9 }
_0x8DC5.IgnoreWater = true
local _0xE00F = _0x3012:Raycast(_0x52C8.Position, _0x21A0 * _0x1619, _0x8DC5)
local _0xEA1B = _0xE00F and math.max(0, (_0xE00F.Position - _0x52C8.Position).Magnitude - 2.5) or _0x1619
_0x52C8.CFrame = _0x52C8.CFrame + (_0x21A0 * _0xEA1B)
_0x52C8.AssemblyLinearVelocity = _0x21A0 * math.clamp(_0x9DA3 * 0.45, 20, 140)
_0xE4AF("SUCCESS", string.format("พุ่งตัวเชิงยุทธวิธีสำเร็จ (%.1f studs)", _0xEA1B),"SUCCESS")
end
end)
end)local _0x1532 = false
local _0xAC88 = true
local _0xF123 = _0xC1CD.SafeGunRescueMargin
local _0xD6FF = {
Enabled = false,
FaceTarget = true,
ReachStuds = _0xBE6F:ClampNumber(_0xC1CD.MeleeReachStuds, 4, 30, 11),
LastSwingTime = 0,
SwingCooldown = 0.28
}
local _0x5FF3 = false
local _0x407F = _0xC1CD.HitboxSize
local _0xCA88 = false
local _0x4CFA = _0xC1CD.FlySpeed
local _0xBF11 = true
_0xF651(_0xE31F, _0x9002.mPresetSheriff, function()
_0x1532 = true
_0xAC88 = true
_0xE4AF("SUCCESS","ปรับสมดุลโหมดนายอำเภอ: เปิดออโต้เก็บปืน + เช็กระยะปลอดภัย","SUCCESS")
end)
_0xF651(_0xE31F, _0x9002.mPresetMurder, function()
_0xD6FF.Enabled = true
_0xD6FF.FaceTarget = true
_0x5FF3 = true
_0xE4AF("SUCCESS","ปรับสมดุลโหมดฆาตรกร: เปิด Smart Melee + หันเป้า + Hitbox","SUCCESS")
end)
_0xF651(_0xE31F, _0x9002.mPresetFarm, function()
_0x4CFA = math.min(_0x4CFA, 18)
_0xC1CD.FlySpeed = _0x4CFA
_0xBF11 = true
_0xE4AF("SUCCESS","ปรับสมดุลโหมดฟาร์มของขวัญ: ความเร็วปลอดภัย + Anti-AFK","SUCCESS")
end)
_0x81CA:BindConnection(_0x2296.RenderStepped, function()
local _0x4FB9 = _0x2A89.Character
if _0x4FB9 then
local _0x00A5 = _0x4FB9:FindFirstChildOfClass("Humanoid")
if _0x00A5 then
if _0x4E2A then _0x00A5.WalkSpeed = _0xFB4E end
if _0x07BB then
_0x00A5.UseJumpPower = true
_0x00A5.JumpPower = _0xDD4B
end
end
end
end,"MovementLoop")
_0x81CA:BindConnection(_0x9A16.JumpRequest, function()
if _0x0CDD then
local _0x4FB9 = _0x2A89.Character
if _0x4FB9 and _0x4FB9:FindFirstChildOfClass("Humanoid") then
_0x4FB9.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
end
end
end,"InfJump")
_0xCC53(_0xE31F, _0x9002.mUtilHead)
local _0x64B0 = false
_0x0A5A(_0xE31F, _0x9002.mWalkThrough, false, function(_0xD653)
_0x64B0 = _0xD653
end)
_0x81CA:BindConnection(_0x2296.Stepped, function()
if not _0x64B0 then return end
for _0x1370, plr in ipairs(_0x4220:GetPlayers()) do
if plr ~= _0x2A89 and plr.Character then
for _0x1370, _0x38D6 in ipairs(plr.Character:GetDescendants()) do
if _0x38D6:IsA("BasePart") then _0x38D6.CanCollide = false end
end
end
end
end,"WalkThroughLoop")
local _0xD48A = false
_0x0A5A(_0xE31F, _0x9002.mAntiFling, false, function(_0xD653)
_0xD48A = _0xD653
end)
_0x81CA:BindConnection(_0x2296.Heartbeat, function()
if not _0xD48A then return end
local _0x4FB9 = _0x2A89.Character
if _0x4FB9 and _0x4FB9:FindFirstChild("HumanoidRootPart") then
local _0x52C8 = _0x4FB9.HumanoidRootPart
if _0x52C8.AssemblyLinearVelocity.Magnitude > 180 or _0x52C8.AssemblyAngularVelocity.Magnitude > 180 then
_0x52C8.AssemblyLinearVelocity = Vector3.zero
_0x52C8.AssemblyAngularVelocity = Vector3.zero
end
if _0x52C8.Position.Y < -120 then
_0x52C8.AssemblyLinearVelocity = Vector3.zero
_0x52C8.CFrame = CFrame.new(_0x52C8.Position.X, 40, _0x52C8.Position.Z)
end
end
end,"AntiFlingLoop")local _0x2C72 = false
local _0xF0D2 = _0xC1CD.ThreatRadarRadius
local _0x4492 = 0
_0x0A5A(_0xE31F, _0x9002.mThreatAlert, false, function(_0xD653)
_0x2C72 = _0xD653
end)
_0xCBF3(_0xE31F, _0x9002.mThreatRadius, 8, 80, _0xF0D2, function(_0x725B)
_0xF0D2 = _0xBE6F:ClampNumber(_0x725B, 8, 80, 28)
_0xC1CD.ThreatRadarRadius = _0xF0D2
end)local _0xFCBC = _0xFC86(_0x9002.tabESP)
_0xCC53(_0xFCBC, _0x9002.espHead)
local _0xF55A = false
local _0x622A = false
local _0xD813 = false
local _0x1B80 = false
local _0x95E7 = false
local _0x4621 = false
_0x0A5A(_0xFCBC, _0x9002.espInnocent, false, function(_0xD653) _0xF55A = _0xD653 end)
_0x0A5A(_0xFCBC, _0x9002.espMurderer, false, function(_0xD653) _0x622A = _0xD653 end)
_0x0A5A(_0xFCBC, _0x9002.espSheriff, false, function(_0xD653) _0xD813 = _0xD653 end)
_0x0A5A(_0xFCBC, _0x9002.espGunDrop, false, function(_0xD653) _0x1B80 = _0xD653 end)
_0x0A5A(_0xFCBC, _0x9002.espTracer, false, function(_0xD653) _0x95E7 = _0xD653 end)
_0x0A5A(_0xFCBC, _0x9002.espBox, false, function(_0xD653) _0x4621 = _0xD653 end)
local function _0x5C2F(plr)
if not plr or not plr.Character then return"Good"end
local _0x0A08 ="Role_".. tostring(plr.UserId)
local _0xFC69, _0xFD53 = _0xCA40:Get(_0x0A08)
if _0xFD53 and _0xFC69 then return _0xFC69 end
local _0x8947 = plr:FindFirstChild("Backpack")
local _0x4FB9 = plr.Character
local _0x4C71 = (_0x4FB9 and _0x4FB9:FindFirstChild("Knife")) or (_0x8947 and _0x8947:FindFirstChild("Knife"))
local _0x6D84 = (_0x4FB9 and (_0x4FB9:FindFirstChild("Gun") or _0x4FB9:FindFirstChild("Revolver") or _0x4FB9:FindFirstChild("SheriffGun"))) or
(_0x8947 and (_0x8947:FindFirstChild("Gun") or _0x8947:FindFirstChild("Revolver") or _0x8947:FindFirstChild("SheriffGun")))
local _0x6947 ="Good"if _0x4C71 then
_0x6947 ="Knife"elseif _0x6D84 then
_0x6947 ="Gun"end
_0xCA40:Set(_0x0A08, _0x6947, 0.12)
return _0x6947
end
_0x4138:SpawnOnce("ProximityThreatRadar", 0.35, function()
if not _0x2C72 then return end
_0x2166("ThreatRadarTick", function()
local _0x6AE2 = _0x2A89.Character and _0x2A89.Character:FindFirstChild("HumanoidRootPart")
if not _0x6AE2 then return end
for _0x1370, plr in ipairs(_0x4220:GetPlayers()) do
if plr ~= _0x2A89 and _0x5C2F(plr) =="Knife"and _0xBE6F:IsAliveCharacter(plr) then
local _0x80AE = plr.Character.HumanoidRootPart
local _0x1303 = (_0x80AE.Position - _0x6AE2.Position).Magnitude
if _0x1303 <= _0xF0D2 and (os.clock() - _0x4492) >= 2.2 then
_0x4492 = os.clock()
_0xE4AF("WARNING", string.format("ฆาตรกร (%s) อยู่ห่าง %.0f studs!", plr.Name, _0x1303),"WARNING")
end
end
end
end)
end)
_0x0A5A(_0xE31F, _0x9002.mFullbright, false, function(_0xD653)
if _0xD653 then
_0x93F4.Brightness = 2
_0x93F4.ClockTime = 14
_0x93F4.FogEnd = 100000
_0x93F4.GlobalShadows = false
else
_0x93F4.Brightness = 1
_0x93F4.GlobalShadows = true
end
end)
local _0x6673 = false
_0x0A5A(_0xE31F, _0x9002.mNoclip, false, function(_0xD653)
_0x6673 = _0xD653
end)
_0x81CA:BindConnection(_0x2296.Stepped, function()
if not _0x6673 then return end
local _0x4FB9 = _0x2A89.Character
if _0x4FB9 then
for _0x1370, v in ipairs(_0x4FB9:GetDescendants()) do
if v:IsA("BasePart") then v.CanCollide = false end
end
end
end,"NoclipLoop")
_0x0A5A(_0xE31F, _0x9002.mFpsBoost, false, function(_0xD653)
for _0x1370, v in ipairs(_0x93F4:GetChildren()) do
if v:IsA("PostEffect") or v:IsA("Atmosphere") or v:IsA("Sky") then
v.Enabled = not _0xD653
end
end
if _0xD653 then _0x93F4.FogEnd = 999999 end
end)
local _0x8217 = {}
_0x81CA:OnCleanup(function()
for _0x1370, _0x98FA in pairs(_0x8217) do
pcall(function() _0x98FA:Remove() end)
end
table.clear(_0x8217)
end)
_0x81CA:BindConnection(_0x4220.PlayerRemoving, function(plr)
_0xCA40:Invalidate("Role_".. tostring(plr.UserId))
if _0x8217[plr] then
pcall(function() _0x8217[plr]:Remove() end)
_0x8217[plr] = nil
end
end,"PlayerRemovingCleanup")
local function _0x0608(_0x4FB9)
if not _0x4FB9 then return end
local _0xE9F7 = _0x4FB9:FindFirstChild("RoleESP")
if _0xE9F7 then _0xE9F7:Destroy() end
local _0x48DB = _0x4FB9:FindFirstChild("RoleTag")
if _0x48DB then _0x48DB:Destroy() end
end
local _0x03DF = 0
local _0x2A7C = {}
_0x81CA:BindConnection(_0x2296.RenderStepped, function()
for _0x1370, plr in ipairs(_0x4220:GetPlayers()) do
if plr ~= _0x2A89 then
local _0x4FB9 = plr.Character
local _0x98FA = _0x8217[plr]
if _0x4FB9 and _0x4FB9:FindFirstChild("HumanoidRootPart") and _0x4FB9:FindFirstChild("Humanoid") and _0x4FB9.Humanoid.Health > 0 then
local _0xC800 = _0x5C2F(plr)
local _0x5EE8 = false
if _0xC800 =="Good"and _0xF55A then _0x5EE8 = true end
if _0xC800 =="Knife"and _0x622A then _0x5EE8 = true end
if _0xC800 =="Gun"and _0xD813 then _0x5EE8 = true end
local _0x7AA6 = _0xC800 =="Knife"and Color3.fromRGB(248, 113, 113) or (_0xC800 =="Gun"and Color3.fromRGB(96, 165, 250) or Color3.fromRGB(74, 222, 128))
local _0x6EE7 = _0xC800 =="Knife"and"Murderer"or (_0xC800 =="Gun"and"Sheriff"or"Innocent")
if _0x5EE8 or _0x4621 then
if not _0x4FB9:FindFirstChild("RoleESP") and _0x4621 then
local _0xE9F7 = Instance.new("Highlight")
_0xE9F7.Name ="RoleESP"_0xE9F7.FillTransparency = 0.62
_0xE9F7.OutlineColor = _0x7AA6
_0xE9F7.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
_0xE9F7.Parent = _0x4FB9
elseif _0x4FB9:FindFirstChild("RoleESP") and not _0x4621 then
_0x4FB9.RoleESP:Destroy()
elseif _0x4FB9:FindFirstChild("RoleESP") then
_0x4FB9.RoleESP.OutlineColor = _0x7AA6
end
if _0x5EE8 then
local _0x55E5 = _0x4FB9:FindFirstChild("Head")
if _0x55E5 then
local _0x7673 = _0x4FB9:FindFirstChild("RoleTag")
if not _0x7673 then
_0x7673 = Instance.new("BillboardGui")
_0x7673.Name ="RoleTag"_0x7673.Size = UDim2.new(0, 160, 0, 28)
_0x7673.StudsOffset = Vector3.new(0, 2, 0)
_0x7673.AlwaysOnTop = true
_0x7673.Adornee = _0x55E5
_0x7673.Parent = _0x4FB9
local _0xEA64 = Instance.new("TextLabel")
_0xEA64.Name ="RoleLabel"_0xEA64.Size = UDim2.new(1, 0, 1, 0)
_0xEA64.BackgroundTransparency = 1
_0xEA64.TextScaled = true
_0xEA64.Font = Enum.Font.GothamBold
_0xEA64.Parent = _0x7673
end
local _0xEA64 = _0x7673:FindFirstChild("RoleLabel")
if _0xEA64 then
local _0x6AE2 = _0x2A89.Character and _0x2A89.Character:FindFirstChild("HumanoidRootPart")
local _0x68B4 = _0x6AE2 and math.floor((_0x4FB9.HumanoidRootPart.Position - _0x6AE2.Position).Magnitude) or 0
_0xEA64.Text = string.format("%s [%dm]", _0x6EE7, _0x68B4)
_0xEA64.TextColor3 = _0x7AA6
end
end
else
if _0x4FB9:FindFirstChild("RoleTag") then _0x4FB9.RoleTag:Destroy() end
end
else
_0x0608(_0x4FB9)
end
if _0x95E7 and _0x5EE8 and Drawing and Drawing.new then
local _0x002D = _0x4FB9.HumanoidRootPart
local _0x4F74, _0x2076 = _0x585F:WorldToViewportPoint(_0x002D.Position)
if _0x2076 then
if not _0x98FA then
_0x98FA = Drawing.new("Line")
_0x98FA.Thickness = 1.5
_0x98FA.Transparency = 0.85
_0x8217[plr] = _0x98FA
end
_0x98FA.From = Vector2.new(_0x585F.ViewportSize.X * 0.5, 0)
_0x98FA.To = Vector2.new(_0x4F74.X, _0x4F74.Y)
_0x98FA.Color = _0x7AA6
_0x98FA.Visible = true
else
if _0x98FA then _0x98FA.Visible = false end
end
else
if _0x98FA then _0x98FA.Visible = false end
end
else
_0x0608(_0x4FB9)
if _0x98FA then _0x98FA.Visible = false end
end
end
end
local _0xF51E = os.clock()
if _0xF51E - _0x03DF >= 0.15 then
_0x03DF = _0xF51E
table.clear(_0x2A7C)
local _0x115E = 0
for _0x1370, _0x66B2 in ipairs(_0x3012:GetDescendants()) do
_0x115E = _0x115E + 1
if _0x66B2.Name =="GunDrop"then
local _0x38D6 = _0x66B2:IsA("Model") and (_0x66B2:FindFirstChild("Handle") or _0x66B2:FindFirstChildWhichIsA("BasePart")) or (_0x66B2:IsA("BasePart") and _0x66B2)
if _0x38D6 then
table.insert(_0x2A7C, { Container = _0x66B2, Part = _0x38D6 })
end
end
if _0x115E >= _0xD4A7.MaxWorkspaceScanPerTick then break end
end
end
for _0x1370, _0x0E19 in ipairs(_0x2A7C) do
local _0x66B2 = _0x0E19.Container
local _0x38D6 = _0x0E19.Part
if _0xBE6F:IsLiveInstance(_0x66B2) and _0xBE6F:IsLiveInstance(_0x38D6) then
if _0x1B80 then
if not _0x66B2:FindFirstChild("GunDropTag") then
local _0x7673 = Instance.new("BillboardGui")
_0x7673.Name ="GunDropTag"_0x7673.Size = UDim2.new(0, 160, 0, 28)
_0x7673.StudsOffset = Vector3.new(0, 2, 0)
_0x7673.AlwaysOnTop = true
_0x7673.Adornee = _0x38D6
_0x7673.Parent = _0x66B2
local _0xEA64 = Instance.new("TextLabel")
_0xEA64.Size = UDim2.new(1, 0, 1, 0)
_0xEA64.BackgroundTransparency = 1
_0xEA64.TextScaled = true
_0xEA64.Text ="[ GunDrop ]"_0xEA64.TextColor3 = Color3.fromRGB(251, 191, 36)
_0xEA64.Font = Enum.Font.GothamBold
_0xEA64.Parent = _0x7673
end
else
if _0x66B2:FindFirstChild("GunDropTag") then _0x66B2.GunDropTag:Destroy() end
end
end
end
end,"RoleEspLoop")local _0x9709 = _0xFC86(_0x9002.tabGun)
_0xCC53(_0x9709, _0x9002.gunHead)
local _0x4654 = _0xC1CD.GunGrabMode
local _0x52AC ="2. ดึงอาวุธเข้าหาตัวละคร"if string.find(_0x4654,"0.1") then _0x52AC ="1. เคลื่อนย้ายเก็บอาวุธระยะสั้น"elseif string.find(_0x4654,"เคลื่อนที่มาหา") then _0x52AC ="3. เคลื่อนอาวุธเข้าหาตำแหน่งผู้เล่น"elseif string.find(_0x4654,"มุดดิน") then _0x52AC ="4. แทรกตัวใต้พื้นเก็บอาวุธแล้วกลับจุดเดิม"end
_0xABD5(_0x9709, _0x9002.gunGrabMode, {"1. เคลื่อนย้ายเก็บอาวุธระยะสั้น","2. ดึงอาวุธเข้าหาตัวละคร","3. เคลื่อนอาวุธเข้าหาตำแหน่งผู้เล่น","4. แทรกตัวใต้พื้นเก็บอาวุธแล้วกลับจุดเดิม"}, _0x52AC, function(_0x725B)
if not _0x725B then return end
if string.find(_0x725B,"1%.") or string.find(_0x725B,"ระยะสั้น") then _0x4654 ="วาปไปเก็บปืน 0.1 วิ"elseif string.find(_0x725B,"2%.") or string.find(_0x725B,"เข้าหาตัวละคร") then _0x4654 ="วาปปืนเข้าตัว"elseif string.find(_0x725B,"3%.") or string.find(_0x725B,"เคลื่อนอาวุธ") then _0x4654 ="ให้ปืนเคลื่อนที่มาหา"elseif string.find(_0x725B,"4%.") or string.find(_0x725B,"ใต้พื้น") then _0x4654 ="มุดดินไปเก็บปืนแล้วกลับจุดเดิม"end
_0xC1CD.GunGrabMode = _0x4654
end)
local function _0xD2B1()
local _0x4FB9 = _0x2A89.Character
local _0x2611 = _0x2A89:FindFirstChild("Backpack")
local _0x9638 = { Gun = true, Revolver = true, SheriffGun = true }
if _0x4FB9 then
for _0x1370, _0x0E19 in ipairs(_0x4FB9:GetChildren()) do
if _0x0E19:IsA("Tool") and _0x9638[_0x0E19.Name] then return true end
end
end
if _0x2611 then
for _0x1370, _0x0E19 in ipairs(_0x2611:GetChildren()) do
if _0x0E19:IsA("Tool") and _0x9638[_0x0E19.Name] then return true end
end
end
return false
end
local function _0x5DC7(gunPos, myPos)
if not _0xAC88 then return true end
for _0x1370, plr in ipairs(_0x4220:GetPlayers()) do
if plr ~= _0x2A89 and _0x5C2F(plr) =="Knife"and _0xBE6F:IsAliveCharacter(plr) then
local _0xCD0B = plr.Character.HumanoidRootPart.Position
local _0x5E87 = (_0xCD0B - gunPos).Magnitude
local _0x2230 = (myPos - gunPos).Magnitude
if _0x5E87 <= _0xF123 and _0x5E87 < (_0x2230 + 6) then
return false, plr.Name, _0x5E87
end
end
end
return true
end
local _0x19D4 = false
local function _0x1827(isAutoTrigger)
if _0x19D4 then return false end
_0x19D4 = true
local _0x4A55 = false
local _0xAB74, _0xCD6F = _0x7F71("ExecuteGunGrab", function()
local _0x4FB9 = _0x2A89.Character
local _0x00A5 = _0x4FB9 and _0x4FB9:FindFirstChildOfClass("Humanoid")
local _0xC465 = _0x4FB9 and _0x4FB9:FindFirstChild("HumanoidRootPart")
if not _0x4FB9 or not _0xC465 or not _0x00A5 or _0x00A5.Health <= 0 then
if not isAutoTrigger then _0xE4AF("ERROR","ไม่พบตัวละครที่พร้อมใช้งาน","ERROR") end
return
end
if isAutoTrigger and _0xD2B1() then return end
local _0x5AA0 = _0xD4A7:FindFirstGunDrop()
if not _0xBE6F:IsLiveInstance(_0x5AA0) then
if not isAutoTrigger then _0xE4AF("WARNING","ไม่พบอาวุธตกอยู่บนพื้นในขณะนี้","WARNING") end
return
end
local _0x199C, _0x70BB, _0x1A80 = _0x5DC7(_0x5AA0.Position, _0xC465.Position)
if not _0x199C then
if not isAutoTrigger then
_0xE4AF("WARNING", string.format("ระงับการเก็บ: %s อยู่ห่างอาวุธ %.0f studs", tostring(_0x70BB), tonumber(_0x1A80) or 0),"WARNING")
end
return
end
local _0xFE5B = _0x5AA0
local _0x1177 = _0x5AA0.Parent
while _0x1177 and _0x1177 ~= _0x3012 do
if _0x1177.Name =="GunDrop"then
_0xFE5B = _0x1177
break
end
_0x1177 = _0x1177.Parent
end
local _0x15FC = _0x8BC9(_0xFE5B)
if #_0x15FC == 0 then _0x15FC = { _0x5AA0 } end
local _0xBF68 = _0xC465.CFrame
if _0x4654 =="วาปไปเก็บปืน 0.1 วิ"then
_0xC465.CFrame = _0x5AA0.CFrame * CFrame.new(0, 1.5, 0)
task.wait(0.03)
_0xCDC3(_0xC465, _0x15FC)
task.wait(0.03)
if _0xBE6F:IsLiveInstance(_0xC465) then _0xC465.CFrame = _0xBF68 end
_0xCA40:Invalidate("GunDropPart")
_0x4A55 = true
_0xE4AF("SUCCESS", isAutoTrigger and"[Auto] เก็บอาวุธสำเร็จ"or"[โหมด 1] เก็บอาวุธสำเร็จ","SUCCESS")
elseif _0x4654 =="วาปปืนเข้าตัว"then
for _0x1370, p in ipairs(_0x15FC) do
if _0xBE6F:IsLiveInstance(p) then
pcall(function() p.CFrame = _0xC465.CFrame * CFrame.new(0, 0, -2) end)
end
end
task.wait(0.02)
_0xCDC3(_0xC465, _0x15FC)
_0xCA40:Invalidate("GunDropPart")
_0x4A55 = true
_0xE4AF("SUCCESS", isAutoTrigger and"[Auto] ดึงอาวุธเข้าตัวสำเร็จ"or"[โหมด 2] ดึงอาวุธเข้าตัวสำเร็จ","SUCCESS")
elseif _0x4654 =="ให้ปืนเคลื่อนที่มาหา"then
task.spawn(function()
_0x7F71("PullGunAsync", function()
local _0x6FF5 = os.clock()
while _0xBE6F:IsLiveInstance(_0x5AA0) and _0xBE6F:IsLiveInstance(_0xC465) and (os.clock() - _0x6FF5) < 3 do
for _0x1370, p in ipairs(_0x15FC) do
if _0xBE6F:IsLiveInstance(p) then
pcall(function()
p.CFrame = p.CFrame:Lerp(_0xC465.CFrame * CFrame.new(0, 0, -1.5), 0.25)
end)
end
end
_0xCDC3(_0xC465, _0x15FC)
if (_0x5AA0.Position - _0xC465.Position).Magnitude < 3.5 or _0xD2B1() then
break
end
_0x2296.RenderStepped:Wait()
end
_0xCDC3(_0xC465, _0x15FC)
_0xCA40:Invalidate("GunDropPart")
end)
end)
_0x4A55 = true
_0xE4AF("SUCCESS", isAutoTrigger and"[Auto] เคลื่อนอาวุธเข้าหาสำเร็จ"or"[โหมด 3] เคลื่อนอาวุธเข้าหาสำเร็จ","SUCCESS")
elseif _0x4654 =="มุดดินไปเก็บปืนแล้วกลับจุดเดิม"then
_0xC465.CFrame = _0x5AA0.CFrame + Vector3.new(0, -10, 0)
task.wait(0.2)
_0xCDC3(_0xC465, _0x15FC)
task.wait(0.1)
if _0xBE6F:IsLiveInstance(_0xC465) then _0xC465.CFrame = _0xBF68 end
_0xCA40:Invalidate("GunDropPart")
_0x4A55 = true
_0xE4AF("SUCCESS", isAutoTrigger and"[Auto] เก็บอาวุธใต้พื้นสำเร็จ"or"[โหมด 4] เก็บอาวุธใต้พื้นสำเร็จ","SUCCESS")
end
end)
_0x19D4 = false
if not _0xAB74 then _0xE7FE:Warn("ExecuteGunGrab", tostring(_0xCD6F)) end
return _0x4A55
end
_0x81CA:BindConnection(_0x3012.DescendantAdded, function(desc)
if _0x1532 and desc and desc.Name =="GunDrop"then
task.spawn(function()
if _0x1532 and not _0xD2B1() then
_0xCA40:Invalidate("GunDropPart")
_0x1827(true)
end
end)
end
end,"GunDropDescendantAdded")
_0x4138:SpawnOnce("AutoGrabGunWatchdog", 0.08, function()
if not _0x1532 or _0x19D4 or _0xD2B1() then return end
local _0xAD69 = _0xD4A7:FindFirstGunDrop()
if _0xBE6F:IsLiveInstance(_0xAD69) then
_0x1827(true)
end
end)
_0xC053(_0x9709, _0x9002.gunGrabBtn, UDim2.new(0.05, 0, 0.2, 0), Color3.fromRGB(245, 158, 11), Color3.fromRGB(251, 191, 36), function()
_0x1827(false)
end)
_0x0A5A(_0x9709, _0x9002.gunAutoGrabToggle, false, function(_0xD653)
_0x1532 = _0xD653
if _0xD653 then
_0xE4AF("SUCCESS","เปิดใช้งานระบบเก็บอาวุธตกพื้นอัตโนมัติ","SUCCESS")
if not _0xD2B1() then
task.spawn(function() _0x1827(true) end)
end
else
_0xE4AF("WARNING","ปิดใช้งานระบบเก็บอาวุธตกพื้นอัตโนมัติ","WARNING")
end
end)
_0x0A5A(_0x9709, _0x9002.gunSafeRescueToggle, true, function(_0xD653)
_0xAC88 = _0xD653
end)
_0xCBF3(_0x9709, _0x9002.gunSafeMargin, 5, 50, _0xF123, function(_0x725B)
_0xF123 = _0xBE6F:ClampNumber(_0x725B, 5, 50, 16)
_0xC1CD.SafeGunRescueMargin = _0xF123
end)
local _0x34DE = {
BulletSpeed = 355,
MaxRange = 1200,
PredictionFactor = 1.20,
GravityComp = 0.08
}
local function _0x2781()
local _0xA139 = nil
local _0xF070 = -math.huge
local _0x202F = Vector2.new(_0x585F.ViewportSize.X * 0.5, _0x585F.ViewportSize.Y * 0.5)
local _0x6AE2 = _0x2A89.Character and _0x2A89.Character:FindFirstChild("HumanoidRootPart")
if not _0x6AE2 then return nil end
for _0x1370, plr in ipairs(_0x4220:GetPlayers()) do
if plr ~= _0x2A89 and _0xBE6F:IsAliveCharacter(plr) and _0x5C2F(plr) =="Knife"then
local _0x52C8 = plr.Character.HumanoidRootPart
local _0x1303 = (_0x52C8.Position - _0x6AE2.Position).Magnitude
if _0x1303 <= _0x34DE.MaxRange then
local _0x7513, _0x5813 = _0x585F:WorldToViewportPoint(_0x52C8.Position)
if _0x5813 then
local _0x3B46 = (Vector2.new(_0x7513.X, _0x7513.Y) - _0x202F).Magnitude
local _0xD875 = 1000 - (_0x3B46 * 0.7) - (_0x1303 * 0.1)
if _0xD875 > _0xF070 then
_0xF070 = _0xD875
_0xA139 = plr
end
end
end
end
end
return _0xA139
end
local function _0xFC0A(origin, _0x88FA, ignoreList)
local _0x8DC5 = RaycastParams.new()
_0x8DC5.FilterType = Enum.RaycastFilterType.Blacklist
_0x8DC5.FilterDescendantsInstances = ignoreList
_0x8DC5.IgnoreWater = true
local _0x6592 = _0x3012:Raycast(origin, _0x88FA - origin, _0x8DC5)
if not _0x6592 then return true end
for _0x1370, instance in ipairs(ignoreList) do
if _0x6592.Instance:IsDescendantOf(instance) then return true end
end
return false
end
_0xC053(_0x9709, _0x9002.gunShootBtn, UDim2.new(0.05, 0, 0.35, 0), Color3.fromRGB(239, 68, 68), Color3.fromRGB(248, 113, 113), function()
_0x7F71("GunAimbotShoot", function()
local _0x4FB9 = _0x2A89.Character
if not _0x4FB9 or not _0x4FB9:FindFirstChild("HumanoidRootPart") then return end
local _0x50DA = _0x4FB9:FindFirstChild("Gun") or _0x4FB9:FindFirstChild("Revolver") or _0x4FB9:FindFirstChild("SheriffGun")
or _0x2A89.Backpack:FindFirstChild("Gun") or _0x2A89.Backpack:FindFirstChild("Revolver") or _0x2A89.Backpack:FindFirstChild("SheriffGun")
if not _0x50DA then
_0xE4AF("WARNING","ไม่พบอาวุธปืนในคลังของตัวละคร","WARNING")
return
end
if _0x50DA.Parent ~= _0x4FB9 then
_0x50DA.Parent = _0x4FB9
_0x2296.Heartbeat:Wait()
end
local _0xFB49 = _0x50DA:FindFirstChild("Shoot")
local _0xC465 = _0x4FB9.HumanoidRootPart
local _0x346B = _0xC465:FindFirstChild("GunRaycastAttachment")
if not _0xFB49 then return end
local _0xF64C = _0x2781()
if not _0xF64C or not _0xF64C.Character then
_0xE4AF("WARNING","ไม่พบเป้าหมายฆาตรกรในขอบเขตการเล็ง","WARNING")
return
end
local _0xF0BA = _0xF64C.Character
local _0xE2D6 = _0xF0BA:FindFirstChild("Head")
local _0xC690 = _0xF0BA:FindFirstChild("UpperTorso") or _0xF0BA:FindFirstChild("HumanoidRootPart")
if not _0xE2D6 or not _0xC690 then return end
local _0x5AA0 = _0xC690
if _0xFC0A(_0xC465.Position, _0xE2D6.Position, { _0x4FB9, _0xF0BA }) then
_0x5AA0 = _0xE2D6
end
local _0x5766 = _0xBE6F:ClampNumber(_0x2A89:GetNetworkPing(), 0, 2, 0.05)
local _0x2B31 = (_0x5AA0.Position - _0xC465.Position).Magnitude
local _0xFCEA = (_0x2B31 / _0x34DE.BulletSpeed) + (_0x5766 * 0.85)
local _0x5095 = _0xF0BA.HumanoidRootPart.AssemblyLinearVelocity
local _0x9FED = _0x5AA0.Position + (Vector3.new(_0x5095.X, 0, _0x5095.Z) * _0xFCEA * _0x34DE.PredictionFactor)
if not _0xFC0A(_0xC465.Position, _0x9FED, { _0x4FB9, _0xF0BA }) then
_0xE4AF("ERROR","มีสิ่งกีดขวางในแนววิถีกระสุน ยกเลิกการยิง","ERROR")
return
end
local _0x91AE = _0x346B and _0x346B.WorldCFrame or CFrame.new(_0xC465.Position + Vector3.new(0, 1.5, 0))
_0xFB49:FireServer(_0x91AE, CFrame.new(_0x9FED))
_0xE4AF("SUCCESS","[Pro Aimbot] ดำเนินการยิงดักหน้าสำเร็จ","SUCCESS")
end)
end)_0xCC53(_0x9709, _0x9002.gunNewShootHead)
local _0xA7C6 = _0x81CA:RegisterSubsystem("NewShootEngine", {
Enabled = false,
AutoFireInFOV = false,
LastAutoFireTime = 0,
AutoFireCooldown = 0.16,
FOVRadius = _0xBE6F:ClampNumber(_0xC1CD.FOVRadius, 10, 1000, 150),
LockedMurderer = nil,
LastTargetVel = Vector3.zero,
TargetAccel = Vector3.zero,
LastSampleTime = 0
})
local _0x4DFE = Instance.new("Frame")
_0x4DFE.Name ="NewShootFovCircle"_0x4DFE.Parent = _0x0DCE
_0x4DFE.AnchorPoint = Vector2.new(0.5, 0.5)
_0x4DFE.Position = UDim2.new(0.5, 0, 0.5, 0)
_0x4DFE.Size = UDim2.new(0, _0xA7C6.FOVRadius * 2, 0, _0xA7C6.FOVRadius * 2)
_0x4DFE.BackgroundTransparency = 1
_0x4DFE.Visible = false
_0x4DFE.ZIndex = 30
Instance.new("UICorner", _0x4DFE).CornerRadius = UDim.new(1, 0)
local _0xB82E = Instance.new("UIStroke")
_0xB82E.Color = Color3.fromRGB(251, 191, 36)
_0xB82E.Thickness = 2
_0xB82E.Transparency = 0.15
_0xB82E.Parent = _0x4DFE
local _0x068E = Instance.new("Frame")
_0x068E.Name ="MurdererHeadLockLine"_0x068E.Parent = _0x0DCE
_0x068E.AnchorPoint = Vector2.new(0.5, 0.5)
_0x068E.BackgroundColor3 = Color3.fromRGB(248, 113, 113)
_0x068E.BorderSizePixel = 0
_0x068E.Size = UDim2.new(0, 0, 0, 2)
_0x068E.Visible = false
_0x068E.ZIndex = 31
local _0x1E6B = Instance.new("Frame")
_0x1E6B.Name ="MurdererHeadLockDot"_0x1E6B.Parent = _0x0DCE
_0x1E6B.AnchorPoint = Vector2.new(0.5, 0.5)
_0x1E6B.BackgroundColor3 = Color3.fromRGB(248, 113, 113)
_0x1E6B.Size = UDim2.new(0, 8, 0, 8)
_0x1E6B.Visible = false
_0x1E6B.ZIndex = 32
Instance.new("UICorner", _0x1E6B).CornerRadius = UDim.new(1, 0)
local _0x9873 = nil
pcall(function()
if Drawing and Drawing.new then
_0x9873 = Drawing.new("Line")
_0x9873.Thickness = 2
_0x9873.Color = Color3.fromRGB(248, 113, 113)
_0x9873.Transparency = 0.9
_0x9873.Visible = false
end
end)
_0x81CA:OnCleanup(function()
if _0x9873 then pcall(function() _0x9873:Remove() end) end
end)
local function _0x21FF()
_0x4DFE.Visible = false
_0x068E.Visible = false
_0x1E6B.Visible = false
if _0x9873 then pcall(function() _0x9873.Visible = false end) end
end
local function _0x478A()
local _0xDE9D = _0x585F.ViewportSize
local _0x202F = Vector2.new(_0xDE9D.X * 0.5, _0xDE9D.Y * 0.5)
local _0xABCF, _0x28A3, _0x5BA4 = nil, nil, nil
local _0xFD72 = _0xA7C6.FOVRadius
for _0x1370, plr in ipairs(_0x4220:GetPlayers()) do
if plr ~= _0x2A89 and _0x5C2F(plr) =="Knife"and _0xBE6F:IsAliveCharacter(plr) then
local _0x55E5 = plr.Character:FindFirstChild("Head")
if _0x55E5 then
local _0x2F6A, _0x6DF8 = _0x585F:WorldToViewportPoint(_0x55E5.Position)
if _0x6DF8 and _0x2F6A.Z > 0 then
local _0xD3DF = Vector2.new(_0x2F6A.X, _0x2F6A.Y)
local _0xEE39 = (_0xD3DF - _0x202F).Magnitude
if _0xEE39 <= _0xFD72 then
_0xFD72 = _0xEE39
_0xABCF = plr
_0x28A3 = _0x55E5
_0x5BA4 = _0xD3DF
end
end
end
end
end
return _0xABCF, _0x28A3, _0x5BA4
end
local function _0x838F(_0x6AE2, targetChar, targetHead)
local _0xF51E = os.clock()
local _0x52C8 = targetChar:FindFirstChild("HumanoidRootPart") or targetHead
local _0xD1A3 = _0x52C8.AssemblyLinearVelocity
local _0x7049 = _0xF51E - _0xA7C6.LastSampleTime
if _0x7049 > 0.005 and _0x7049 < 0.5 then
local _0x19A7 = (_0xD1A3 - _0xA7C6.LastTargetVel) / _0x7049
_0xA7C6.TargetAccel = _0xA7C6.TargetAccel:Lerp(_0x19A7, 0.35)
else
_0xA7C6.TargetAccel = Vector3.zero
end
_0xA7C6.LastTargetVel = _0xD1A3
_0xA7C6.LastSampleTime = _0xF51E
local _0x7800 = 0.05
pcall(function() _0x7800 = _0x2A89:GetNetworkPing() end)
local _0xD5F7 = _0xBE6F:ClampNumber(_0x7800, 0.005, 1.5, 0.05)
local _0xE2DA = _0xBE6F:ClampNumber(_0x959E, 10, 240, 60)
local _0x9AE0 = 1 / _0xE2DA
local _0x2B31 = (targetHead.Position - _0x6AE2.Position).Magnitude
local _0x57D3 = (_0x2B31 / _0x34DE.BulletSpeed) + (_0xD5F7 * 1.05) + (_0x9AE0 * 1.5)
local _0xA13B = Vector3.new(_0xD1A3.X, 0, _0xD1A3.Z)
local _0x966C = Vector3.new(0, _0xD1A3.Y * 0.65, 0)
local _0xB9FF = Vector3.new(_0xA7C6.TargetAccel.X, 0, _0xA7C6.TargetAccel.Z)
local _0xA346 = Vector3.new(0, (_0x2B31 / 250) * _0x34DE.GravityComp, 0)
local _0x75D7 = targetHead.Position
+ ((_0xA13B + _0x966C) * _0x57D3)
+ (0.5 * _0xB9FF * (_0x57D3 * _0x57D3) * 0.45)
+ _0xA346
return _0x75D7, _0xD5F7, _0xE2DA, _0xD1A3.Magnitude
end
local function _0xD665(isAutoFire)
local _0x1D8D = false
_0x7F71("ExecuteNewFovHeadshot", function()
if not _0xA7C6.Enabled and not isAutoFire then
_0xE4AF("WARNING","กรุณาเปิดใช้งานฟังก์ชัน ยิงแบบใหม่ ก่อนดำเนินการ","WARNING")
return
end
local _0x4FB9 = _0x2A89.Character
local _0x00A5 = _0x4FB9 and _0x4FB9:FindFirstChildOfClass("Humanoid")
if not _0x4FB9 or not _0x4FB9:FindFirstChild("HumanoidRootPart") or not _0x00A5 or _0x00A5.Health <= 0 then
if not isAutoFire then _0xE4AF("ERROR","ไม่พบตัวละครที่พร้อมใช้งาน","ERROR") end
return
end
local _0x50DA = _0x4FB9:FindFirstChild("Gun") or _0x4FB9:FindFirstChild("Revolver") or _0x4FB9:FindFirstChild("SheriffGun")
or _0x2A89.Backpack:FindFirstChild("Gun") or _0x2A89.Backpack:FindFirstChild("Revolver") or _0x2A89.Backpack:FindFirstChild("SheriffGun")
if not _0x50DA then
if not isAutoFire then _0xE4AF("WARNING","ไม่พบอาวุธปืนในคลังของตัวละคร","WARNING") end
return
end
local _0x8431, _0xF3F0 = _0x478A()
if not _0x8431 or not _0x8431.Character or not _0xF3F0 then
if not isAutoFire then _0xE4AF("WARNING","ไม่พบเป้าหมายฆาตรกรภายในกรอบ FOV","WARNING") end
return
end
local _0xC465 = _0x4FB9.HumanoidRootPart
local _0xF0BA = _0x8431.Character
local _0x75D7, _0xD5F7, _0xE2DA, _0xA375 = _0x838F(_0xC465, _0xF0BA, _0xF3F0)
local _0xD835 = _0x75D7
if not _0xFC0A(_0xC465.Position, _0x75D7, { _0x4FB9, _0xF0BA }) then
if _0xFC0A(_0xC465.Position, _0xF3F0.Position, { _0x4FB9, _0xF0BA }) then
_0xD835 = _0xF3F0.Position
else
if not isAutoFire then _0xE4AF("ERROR","เป้าหมายอยู่หลังสิ่งกีดขวาง ไม่สามารถยิงผ่านได้","ERROR") end
return
end
end
if _0x50DA.Parent ~= _0x4FB9 then
_0x50DA.Parent = _0x4FB9
_0x2296.Heartbeat:Wait()
end
local _0xFB49 = _0x50DA:FindFirstChild("Shoot")
local _0x346B = _0xC465:FindFirstChild("GunRaycastAttachment")
if not _0xFB49 then return end
local _0xB268 = _0x346B and _0x346B.WorldCFrame or CFrame.new(_0xC465.Position + Vector3.new(0, 1.5, 0))
_0xFB49:FireServer(_0xB268, CFrame.new(_0xD835))
_0x1D8D = true
_0xE4AF("SUCCESS",
string.format("%s เล็งศีรษะ %s สำเร็จ (Vel:%.0f | Ping:%dms | FPS:%d)", isAutoFire and"[Auto FOV]"or"[FOV Lock]", _0x8431.Name, _0xA375, math.floor(_0xD5F7 * 1000), _0xE2DA),"SUCCESS")
end)
return _0x1D8D
end
_0x81CA:BindConnection(_0x2296.RenderStepped, function()
local _0xF976 = _0xA7C6.Enabled or _0xA7C6.AutoFireInFOV
if not _0xF976 then
if _0x4DFE.Visible or _0x068E.Visible then _0x21FF() end
return
end
local _0xDE9D = _0x585F.ViewportSize
local _0x8BDD = _0xDE9D.X * 0.5
local _0xC2E4 = _0xDE9D.Y * 0.5
local _0x0C49 = _0xA7C6.FOVRadius * 2
_0x4DFE.Position = UDim2.new(0, _0x8BDD, 0, _0xC2E4)
_0x4DFE.Size = UDim2.new(0, _0x0C49, 0, _0x0C49)
_0x4DFE.Visible = true
local _0x8431, _0xF3F0, _0x560C = _0x478A()
_0xA7C6.LockedMurderer = _0x8431
if _0x8431 and _0xF3F0 and _0x560C then
_0xB82E.Color = Color3.fromRGB(248, 113, 113)
local _0x6519 = _0x560C.X - _0x8BDD
local _0x83F2 = _0x560C.Y - _0xC2E4
local _0xB1C3 = math.sqrt(_0x6519 * _0x6519 + _0x83F2 * _0x83F2)
_0x068E.Position = UDim2.new(0, (_0x8BDD + _0x560C.X) * 0.5, 0, (_0xC2E4 + _0x560C.Y) * 0.5)
_0x068E.Size = UDim2.new(0, _0xB1C3, 0, 2)
_0x068E.Rotation = math.deg(math.atan2(_0x83F2, _0x6519))
_0x068E.Visible = true
_0x1E6B.Position = UDim2.new(0, _0x560C.X, 0, _0x560C.Y)
_0x1E6B.Visible = true
if _0x9873 then
pcall(function()
_0x9873.From = Vector2.new(_0x8BDD, _0xC2E4)
_0x9873.To = _0x560C
_0x9873.Visible = true
end)
end
if _0xA7C6.AutoFireInFOV and _0xD2B1() then
local _0xF51E = os.clock()
if (_0xF51E - _0xA7C6.LastAutoFireTime) >= _0xA7C6.AutoFireCooldown then
_0xA7C6.LastAutoFireTime = _0xF51E
task.spawn(function() _0xD665(true) end)
end
end
else
_0xB82E.Color = Color3.fromRGB(251, 191, 36)
_0x068E.Visible = false
_0x1E6B.Visible = false
if _0x9873 then pcall(function() _0x9873.Visible = false end) end
end
end,"NewShootFovRender")
_0xC053(
_0x9709,
_0x9002.gunNewShootToggle,
UDim2.new(0.05, 0, 0.50, 0),
Color3.fromRGB(99, 102, 241),
Color3.fromRGB(248, 113, 113),
function() _0xD665(false) end,
function(isEnabled)
_0xA7C6.Enabled = isEnabled
if not isEnabled and not _0xA7C6.AutoFireInFOV then
_0xA7C6.LockedMurderer = nil
_0x21FF()
end
end
)
_0x0A5A(_0x9709, _0x9002.gunAutoFovShootToggle, false, function(_0xD653)
_0xA7C6.AutoFireInFOV = _0xD653
if _0xD653 then
_0xE4AF("SUCCESS","เปิดใช้งานการยิงดักหน้าอัตโนมัติในกรอบ FOV","SUCCESS")
else
if not _0xA7C6.Enabled then
_0xA7C6.LockedMurderer = nil
_0x21FF()
end
_0xE4AF("WARNING","ปิดใช้งานการยิงดักหน้าอัตโนมัติในกรอบ FOV","WARNING")
end
end)
_0xCBF3(_0x9709, _0x9002.gunNewShootFov, 10, 1000, _0xA7C6.FOVRadius, function(_0x725B)
local _0x52D7 = _0xBE6F:ClampNumber(_0x725B, 10, 1000, 150)
_0xA7C6.FOVRadius = _0x52D7
_0xC1CD.FOVRadius = _0x52D7
_0x4DFE.Size = UDim2.new(0, _0x52D7 * 2, 0, _0x52D7 * 2)
end)_0xCC53(_0x9709, _0x9002.gunCamSnapHead)
local _0x7BF4 = false
_0xC053(_0x9709, _0x9002.gunCamSnapBtn, UDim2.new(0.05, 0, 0.65, 0), Color3.fromRGB(59, 130, 246), Color3.fromRGB(147, 197, 253), function()
if _0x7BF4 then return end
_0x7BF4 = true
_0x7F71("CameraSnapAutoShoot", function()
local _0x4FB9 = _0x2A89.Character
local _0x00A5 = _0x4FB9 and _0x4FB9:FindFirstChildOfClass("Humanoid")
local _0xC465 = _0x4FB9 and _0x4FB9:FindFirstChild("HumanoidRootPart")
if not _0x4FB9 or not _0xC465 or not _0x00A5 or _0x00A5.Health <= 0 then
_0xE4AF("ERROR","ไม่พบตัวละครที่พร้อมใช้งาน","ERROR")
return
end
local _0x50DA = _0x4FB9:FindFirstChild("Gun") or _0x4FB9:FindFirstChild("Revolver") or _0x4FB9:FindFirstChild("SheriffGun")
or _0x2A89.Backpack:FindFirstChild("Gun") or _0x2A89.Backpack:FindFirstChild("Revolver") or _0x2A89.Backpack:FindFirstChild("SheriffGun")
if not _0x50DA then
_0xE4AF("WARNING","ไม่พบอาวุธปืนในคลังของตัวละคร","WARNING")
return
end
local _0x8431 = nil
for _0x1370, plr in ipairs(_0x4220:GetPlayers()) do
if plr ~= _0x2A89 and _0x5C2F(plr) =="Knife"and _0xBE6F:IsAliveCharacter(plr) then
_0x8431 = plr
break
end
end
if not _0x8431 or not _0x8431.Character then
_0xE4AF("WARNING","ไม่พบผู้เล่นฆาตรกรในเซสชันปัจจุบัน","WARNING")
return
end
local _0xF0BA = _0x8431.Character
local _0xC690 = _0xF0BA:FindFirstChild("UpperTorso") or _0xF0BA:FindFirstChild("HumanoidRootPart")
if not _0xC690 then return end
local _0x88FA = _0xC690.Position + (_0xC690.AssemblyLinearVelocity * 0.06)
if not _0xFC0A(_0x585F.CFrame.Position, _0xC690.Position, { _0x4FB9, _0xF0BA })
or not _0xFC0A(_0xC465.Position, _0xC690.Position, { _0x4FB9, _0xF0BA })
or not _0xFC0A(_0xC465.Position, _0x88FA, { _0x4FB9, _0xF0BA }) then
_0xE4AF("ERROR","เป้าหมายอยู่หลังสิ่งกีดขวาง ยกเลิกการจัดแนวกล้อง","ERROR")
return
end
local _0x83A4 = os.clock()
while (os.clock() - _0x83A4) < 0.22 do
if not _0xBE6F:IsAliveCharacter(_0x8431) then break end
_0x88FA = _0xC690.Position + (_0xC690.AssemblyLinearVelocity * 0.06)
if not _0xFC0A(_0x585F.CFrame.Position, _0xC690.Position, { _0x4FB9, _0xF0BA })
or not _0xFC0A(_0xC465.Position, _0x88FA, { _0x4FB9, _0xF0BA }) then
_0xE4AF("ERROR","เป้าหมายหลบหลังสิ่งกีดขวาง หยุดการจัดแนวกล้อง","ERROR")
return
end
local _0xB0F5 = _0x585F.CFrame.Position
local _0xA67A = CFrame.lookAt(_0xB0F5, _0x88FA)
_0x585F.CFrame = _0x585F.CFrame:Lerp(_0xA67A, 0.55)
local _0xC4C3 = _0x585F.CFrame.LookVector:Dot((_0x88FA - _0xB0F5).Unit)
if _0xC4C3 >= 0.996 then
_0x585F.CFrame = _0xA67A
break
end
_0x2296.RenderStepped:Wait()
end
if _0x50DA.Parent ~= _0x4FB9 then
_0x50DA.Parent = _0x4FB9
_0x2296.Heartbeat:Wait()
end
local _0xFB49 = _0x50DA:FindFirstChild("Shoot")
local _0x346B = _0xC465:FindFirstChild("GunRaycastAttachment")
if _0xFB49 then
local _0x91AE = _0x346B and _0x346B.WorldCFrame or CFrame.new(_0xC465.Position + Vector3.new(0, 1.5, 0))
_0xFB49:FireServer(_0x91AE, CFrame.new(_0x88FA))
_0xE4AF("SUCCESS","จัดแนวกล้องและยิง ".. _0x8431.Name .." สำเร็จ","SUCCESS")
end
end)
_0x7BF4 = false
end)local _0x98F0 = _0xFC86(_0x9002.tabMurder)
_0xCC53(_0x98F0, _0x9002.murdHead)
local function _0xE9FD()
_0x2166("ResetAllHitboxes", function()
for _0x1370, plr in ipairs(_0x4220:GetPlayers()) do
if plr ~= _0x2A89 and plr.Character then
local _0xC4F7 = plr.Character:FindFirstChild("HumanoidRootPart")
if _0xC4F7 then
_0xC4F7.Size = Vector3.new(2, 2, 1)
_0xC4F7.Transparency = 1
_0xC4F7.CanCollide = false
end
end
end
end)
end
_0xB119(_0x98F0, _0x9002.murdHitbox, _0x407F, function(_0xD653, value)
_0x5FF3 = _0xD653
_0x407F = value
_0xC1CD.HitboxSize = value
if not _0xD653 then _0xE9FD() end
end)
_0x81CA:BindConnection(_0x2296.RenderStepped, function()
if not _0x5FF3 then return end
local _0x59FA = _0xBE6F:ClampNumber(_0x407F, 1, 200, 12)
for _0x1370, plr in ipairs(_0x4220:GetPlayers()) do
if plr ~= _0x2A89 and _0xBE6F:IsAliveCharacter(plr) then
local _0xC4F7 = plr.Character:FindFirstChild("HumanoidRootPart")
if _0xC4F7 then
_0xC4F7.Size = Vector3.new(_0x59FA, _0x59FA, _0x59FA)
_0xC4F7.Transparency = 0.78
_0xC4F7.BrickColor = BrickColor.new("Really red")
_0xC4F7.Material = Enum.Material.Neon
_0xC4F7.CanCollide = false
end
end
end
end,"HitboxRender")_0xCC53(_0x98F0, _0x9002.murdMeleeHead)
_0x8685(_0x98F0, _0x9002.murdLegacyNoticeTitle, _0x9002.murdLegacyNoticeDesc)
_0x0A5A(_0x98F0, _0x9002.murdMeleeToggle, false, function(_0xD653)
_0xD6FF.Enabled = _0xD653
_0xC1CD.MeleePredictionEnabled = _0xD653
if _0xD653 then
_0xE4AF("SUCCESS","เปิดใช้งานระบบโจมตีประชิดอัตโนมัติ","SUCCESS")
else
_0xE4AF("WARNING","ปิดใช้งานระบบโจมตีประชิดอัตโนมัติ","WARNING")
end
end)
_0x0A5A(_0x98F0, _0x9002.murdMeleeFaceTarget, true, function(_0xD653)
_0xD6FF.FaceTarget = _0xD653
end)
_0xCBF3(_0x98F0, _0x9002.murdMeleeReach, 4, 30, _0xD6FF.ReachStuds, function(_0x725B)
local _0xCB22 = _0xBE6F:ClampNumber(_0x725B, 4, 30, 11)
_0xD6FF.ReachStuds = _0xCB22
_0xC1CD.MeleeReachStuds = _0xCB22
end)
_0x81CA:BindConnection(_0x2296.Heartbeat, function()
if not _0xD6FF.Enabled then return end
local _0xF51E = os.clock()
if (_0xF51E - _0xD6FF.LastSwingTime) < _0xD6FF.SwingCooldown then return end
local _0x4FB9 = _0x2A89.Character
local _0xC465 = _0x4FB9 and _0x4FB9:FindFirstChild("HumanoidRootPart")
local _0x00A5 = _0x4FB9 and _0x4FB9:FindFirstChildOfClass("Humanoid")
if not _0xC465 or not _0x00A5 or _0x00A5.Health <= 0 then return end
local _0x0E0B = _0x4FB9:FindFirstChild("Knife")
if not _0x0E0B then return end
local _0xD5F7 = 0.05
pcall(function() _0xD5F7 = _0xBE6F:ClampNumber(_0x2A89:GetNetworkPing(), 0, 1.0, 0.05) end)
local _0x6C3B = false
local _0x5C1F = nil
local _0x96D0 = math.huge
for _0x1370, plr in ipairs(_0x4220:GetPlayers()) do
if plr ~= _0x2A89 and _0xBE6F:IsAliveCharacter(plr) then
local _0x108B = plr.Character:FindFirstChild("HumanoidRootPart")
if _0x108B then
local _0x772F = _0x108B.Position + (_0x108B.AssemblyLinearVelocity * (_0xD5F7 * 0.85))
local _0x1303 = (_0x772F - _0xC465.Position).Magnitude
if _0x1303 <= _0xD6FF.ReachStuds then
_0x6C3B = true
if _0x1303 < _0x96D0 then
_0x96D0 = _0x1303
_0x5C1F = _0x772F
end
if firetouchinterest then
local _0x9F17 = _0x0E0B:FindFirstChild("Handle")
if _0x9F17 and _0x9F17:IsA("BasePart") then
pcall(function()
firetouchinterest(_0x9F17, _0x108B, 0)
firetouchinterest(_0x9F17, _0x108B, 1)
end)
end
end
end
end
end
end
if _0x6C3B then
if _0xD6FF.FaceTarget and _0x5C1F then
local _0xC0FA = Vector3.new(_0x5C1F.X, _0xC465.Position.Y, _0x5C1F.Z)
if (_0xC0FA - _0xC465.Position).Magnitude > 0.1 then
_0xC465.CFrame = CFrame.lookAt(_0xC465.Position, _0xC0FA)
end
end
_0xD6FF.LastSwingTime = _0xF51E
pcall(function() _0x0E0B:Activate() end)
end
end,"SmartMeleeLoop")_0xCC53(_0x98F0, _0x9002.murdMassHead)
local _0x7517 = 0
local function _0x550C()
_0x2166("PullPlayersAction", function()
local _0x4FB9 = _0x2A89.Character
if not _0x4FB9 then return end
local _0xC465 = _0x4FB9:FindFirstChild("HumanoidRootPart")
if not _0xC465 then return end
local _0x0E0B = _0x4FB9:FindFirstChild("Knife") or _0x2A89.Backpack:FindFirstChild("Knife")
if not _0x0E0B then return end
if _0x0E0B.Parent ~= _0x4FB9 then _0x0E0B.Parent = _0x4FB9 end
local _0xF51E = os.clock()
if (_0xF51E - _0x7517) >= 0.25 then
_0x7517 = _0xF51E
pcall(function() _0x0E0B:Activate() end)
end
for _0x1370, plr in ipairs(_0x4220:GetPlayers()) do
if plr ~= _0x2A89 and _0xBE6F:IsAliveCharacter(plr) then
local _0x0B29 = plr.Character:FindFirstChild("HumanoidRootPart")
if _0x0B29 then
_0x0B29.AssemblyLinearVelocity = Vector3.zero
_0x0B29.CFrame = _0xC465.CFrame * CFrame.new(0, 0, -2.8)
if firetouchinterest then
local _0x9F17 = _0x0E0B:FindFirstChild("Handle")
if _0x9F17 and _0x9F17:IsA("BasePart") then
pcall(function()
firetouchinterest(_0x9F17, _0x0B29, 0)
firetouchinterest(_0x9F17, _0x0B29, 1)
end)
end
end
end
end
end
end)
end
local _0xAA28 = false
_0x0A5A(_0x98F0, _0x9002.murdKillAll, false, function(_0xD653)
if _0xD653 then _0x550C() end
end)
_0x0A5A(_0x98F0, _0x9002.murdAutoKill, false, function(_0xD653)
_0xAA28 = _0xD653
end)
_0x81CA:BindConnection(_0x2296.RenderStepped, function()
if not _0xAA28 then return end
local _0x4FB9 = _0x2A89.Character
if not _0x4FB9 then return end
local _0x0E0B = _0x4FB9:FindFirstChild("Knife") or _0x2A89.Backpack:FindFirstChild("Knife")
if _0x0E0B then _0x550C() end
end,"AutoKillLoop")local _0xFF39 = _0xFC86(_0x9002.tabTeleport)
_0xCC53(_0xFF39, _0x9002.tpHead)
local function _0xAC33()
for _0x1370, plr in ipairs(_0x4220:GetPlayers()) do
if _0x5C2F(plr) =="Gun"then return plr end
end
end
local function _0x2DA0()
for _0x1370, plr in ipairs(_0x4220:GetPlayers()) do
if _0x5C2F(plr) =="Knife"then return plr end
end
end
local function _0x9E5F(plr)
_0x2166("TeleportToPlayer", function()
if _0xBE6F:IsAliveCharacter(plr) and _0xBE6F:IsAliveCharacter(_0x2A89) then
_0x2A89.Character.HumanoidRootPart.CFrame = plr.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3)
end
end)
end
_0xF651(_0xFF39, _0x9002.tpSheriff, function()
local _0xCCA2 = _0xAC33()
if _0xCCA2 then _0x9E5F(_0xCCA2) else _0xE4AF("WARNING","ไม่พบผู้เล่นบทบาทนายอำเภอในรอบนี้","WARNING") end
end)
_0xF651(_0xFF39, _0x9002.tpMurder, function()
local _0x8431 = _0x2DA0()
if _0x8431 then _0x9E5F(_0x8431) else _0xE4AF("WARNING","ไม่พบผู้เล่นบทบาทฆาตรกรในรอบนี้","WARNING") end
end)
_0xCC53(_0xFF39, _0x9002.tpFriendHead)
local _0xC866 = nil
local function _0x518E()
local _0x7740 = {}
for _0x1370, plr in ipairs(_0x4220:GetPlayers()) do
if plr ~= _0x2A89 then table.insert(_0x7740, plr.Name) end
end
return _0x7740
end
local _0x0B16 = _0xABD5(_0xFF39, _0x9002.tpDropdown, _0x518E(),"None", function(value)
_0xC866 = value
end)
_0xF651(_0xFF39, _0x9002.tpButton, function()
if not _0xC866 then return end
local _0xF64C = _0x4220:FindFirstChild(_0xC866)
if _0xF64C then _0x9E5F(_0xF64C) end
end)
_0x81CA:BindConnection(_0x4220.PlayerAdded, function() _0x0B16:Refresh(_0x518E()) end,"TpListAdd")
_0x81CA:BindConnection(_0x4220.PlayerRemoving, function() _0x0B16:Refresh(_0x518E()) end,"TpListRem")local _0x73D8 = _0xFC86(_0x9002.tabFarm)
_0xCC53(_0x73D8, _0x9002.farmHead)
_0x8685(_0x73D8, _0x9002.farmWarnTitle, _0x9002.farmWarnDesc)
local _0x7D56 = false
local _0x2430 = _0xC1CD.FlyMode
local _0x4D51 = {}
local _0xA6F6 = false
_0xCBF3(_0x73D8, _0x9002.farmSpeed, 1, 26, _0x4CFA, function(v)
_0x4CFA = v
_0xC1CD.FlySpeed = v
end)
_0xABD5(_0x73D8, _0x9002.farmMode, {"ปกติ","นอนคว่ำ"}, _0x2430, function(v)
if v then
_0x2430 = v
_0xC1CD.FlyMode = v
end
end)
_0x0A5A(_0x73D8, _0x9002.farmReset, false, function(v) _0x7D56 = v end)
local function _0x3F66()
return _0x2A89.Character or _0x2A89.CharacterAdded:Wait()
end
local function _0x611B(_0x4FB9)
task.spawn(function()
_0x7F71("FarmNoclipLoop", function()
while _0xCA88 and not _0x81CA.IsDestroyed and _0xBE6F:IsLiveInstance(_0x4FB9) do
for _0x1370, v in ipairs(_0x4FB9:GetDescendants()) do
if v:IsA("BasePart") then v.CanCollide = false end
end
_0x2296.Stepped:Wait()
end
end)
end)
end
local function _0xD865()
_0x2166("FarmRestoreCharacter", function()
local _0x4FB9 = _0x3F66()
local _0x00A5 = _0x4FB9:WaitForChild("Humanoid", 3)
local _0x52C8 = _0x4FB9:WaitForChild("HumanoidRootPart", 3)
if _0x00A5 then _0x00A5.PlatformStand = false end
if _0x52C8 then _0x52C8.AssemblyLinearVelocity = Vector3.zero end
for _0x1370, v in ipairs(_0x4FB9:GetDescendants()) do
if v:IsA("BasePart") then v.CanCollide = true end
end
end)
end
local function _0x9046(_0xC465)
if not _0xBE6F:IsLiveInstance(_0xC465) then return nil end
local _0xA2AA = nil
local _0x1303 = math.huge
local _0x115E = 0
for _0x1370, v in ipairs(_0x3012:GetDescendants()) do
_0x115E = _0x115E + 1
if v.Name =="Coin_Server"and v:IsA("BasePart") and v:FindFirstChild("TouchInterest") and not _0x4D51[v] and not v:GetAttribute("Collected") then
local _0x84A1 = (_0xC465.Position - v.Position).Magnitude
if _0x84A1 < _0x1303 then
_0x1303 = _0x84A1
_0xA2AA = v
end
end
if _0x115E >= _0xD4A7.MaxWorkspaceScanPerTick then break end
end
return _0xA2AA
end
local function _0x73E8(_0x5AA0)
_0x7F71("FarmFlyToTarget", function()
local _0x4FB9 = _0x3F66()
local _0x52C8 = _0x4FB9:WaitForChild("HumanoidRootPart", 3)
local _0x00A5 = _0x4FB9:WaitForChild("Humanoid", 3)
if not _0x52C8 or not _0x00A5 then return end
_0x00A5.PlatformStand = true
local _0x388B = os.clock() + 8
local _0xBEA4 = _0xBE6F:ClampNumber(_0x4CFA, 1, 26, 16)
while _0xCA88 and not _0x81CA.IsDestroyed and _0xBE6F:IsLiveInstance(_0x4FB9) and _0xBE6F:IsLiveInstance(_0x5AA0) do
if os.clock() > _0x388B then break end
if _0x5AA0:GetAttribute("Collected") or not _0x5AA0:FindFirstChild("TouchInterest") then break end
local _0x88FA = _0x5AA0.Position
if _0x2430 =="นอนคว่ำ"then _0x88FA = _0x88FA - Vector3.new(0, 2.5, 0) end
local _0x6B05 = _0x88FA - _0x52C8.Position
local _0xDF41 = _0x6B05.Magnitude
if _0xDF41 < 2.2 then
if firetouchinterest then
pcall(function()
firetouchinterest(_0x52C8, _0x5AA0, 0)
firetouchinterest(_0x52C8, _0x5AA0, 1)
end)
end
break
end
local _0x8F8B = _0x6B05.Unit
_0x52C8.AssemblyLinearVelocity = _0x8F8B * _0xBEA4
local _0x886D = CFrame.new(_0x52C8.Position, _0x88FA)
if _0x2430 =="นอนคว่ำ"then
_0x52C8.CFrame = _0x886D * CFrame.Angles(math.rad(-90), 0, 0)
else
_0x52C8.CFrame = _0x886D
end
_0x2296.RenderStepped:Wait()
end
if _0xBE6F:IsLiveInstance(_0x52C8) then
_0x52C8.AssemblyLinearVelocity = Vector3.zero
end
_0x4D51[_0x5AA0] = true
_0xA6F6 = true
end)
end
_0x0A5A(_0x73D8, _0x9002.farmToggle, false, function(_0xD653)
_0xCA88 = _0xD653
_0x4D51 = {}
_0xA6F6 = false
if not _0xD653 then
_0xD865()
return
end
local _0x4FB9 = _0x3F66()
_0x611B(_0x4FB9)
task.spawn(function()
while _0xCA88 and not _0x81CA.IsDestroyed do
local _0xAB74 = _0x7F71("ChristmasFarmCycle", function()
local _0xCD9D = _0x3F66()
local _0xC465 = _0xCD9D:WaitForChild("HumanoidRootPart", 5)
if not _0xC465 then return end
local _0xED4A = _0x9046(_0xC465)
if _0xED4A then
_0x73E8(_0xED4A)
else
if _0x7D56 and _0xA6F6 then
if _0xCD9D then _0xCD9D:BreakJoints() end
task.wait(2)
_0xA6F6 = false
end
task.wait(0.1)
end
end)
if not _0xAB74 then task.wait(0.5) end
end
end)
end)
_0xCC53(_0x73D8, _0x9002.farmSecHead)
_0x0A5A(_0x73D8, _0x9002.farmAntiAfk, true, function(_0xD653)
_0xBF11 = _0xD653
end)
_0x4138:SpawnOnce("AntiAfkLoop", 60, function()
if not _0xBF11 then return end
_0x2166("AntiAfkPulse", function()
_0xDB0B:Button2Down(Vector2.new(0, 0), _0x585F.CFrame)
task.wait(0.8)
_0xDB0B:Button2Up(Vector2.new(0, 0), _0x585F.CFrame)
end)
end)local _0x390E = _0xFC86(_0x9002.tabUpdate)
_0xCC53(_0x390E, _0x9002.upHead)
_0x8685(_0x390E, _0x9002.up1Title, _0x9002.up1Desc)
_0x8685(_0x390E, _0x9002.up2Title, _0x9002.up2Desc)
_0x8685(_0x390E, _0x9002.up3Title, _0x9002.up3Desc)local _0x8FC9 = _0xFC86(_0x9002.tabConfig)
_0xCC53(_0x8FC9, _0x9002.cfgHead)
_0x0A5A(_0x8FC9, _0x9002.cfgLockFloat, _0xC1CD.LockFloatingButtons, function(_0xD653)
_0xC1CD.LockFloatingButtons = _0xD653
_0xE4AF("SUCCESS", _0xD653 and"ล็อกตำแหน่งปุ่มควบคุมลอยทั้งหมดแล้ว"or"ปลดล็อกตำแหน่งปุ่มควบคุมลอยแล้ว","SUCCESS")
end)
_0xF651(_0x8FC9, _0x9002.cfgArrangeFloat, function()
_0xB821()
_0xE4AF("SUCCESS","จัดเรียงตำแหน่งปุ่มควบคุมลอยเรียบร้อยแล้ว","SUCCESS")
end)
_0x0A5A(_0x8FC9, _0x9002.cfgAutoSave, _0xC1CD.AutoSaveConfig, function(_0xD653)
_0xC1CD.AutoSaveConfig = _0xD653
if _0xD653 then _0x0064(true) end
end)
_0xF651(_0x8FC9, _0x9002.cfgSave, function()
_0x0064(false)
_0xE4AF("SUCCESS","บันทึกการตั้งค่าปัจจุบันลงไฟล์เรียบร้อยแล้ว","SUCCESS")
end)
_0xF651(_0x8FC9, _0x9002.cfgReset, function()
_0x2166("ResetConfigFile", function()
for k, v in pairs(_0x75B1) do _0xC1CD[k] = v end
if delfile and isfile and isfile(_0xAF52) then delfile(_0xAF52) end
_0xCA40:Invalidate(nil)
_0xE7FE:Info("Config","Reset configuration to defaults")
end)
_0xE4AF("WARNING","คืนค่าการตั้งค่าเริ่มต้นเรียบร้อยแล้ว","WARNING")
end)
_0xCC53(_0x8FC9, _0x9002.cfgDiagHead)
local _0x1370, _0x035E = _0x8685(
_0x8FC9,"สถานะระบบและข้อมูลการวินิจฉัย (Kernel Telemetry)","กำลังรวบรวมข้อมูลสถานะระบบ...")
local function _0x98BA()
_0x2166("RefreshDiagnostics", function()
local _0x1354 = 0
pcall(function() _0x1354 = _0xB05F:GetTotalMemoryUsageMb() end)
local _0x801E = os.clock() - _0x81CA.BootTime
local _0x643C = string.format("Version: %s | Uptime: %.1fs | Active Signals: %d | Errors Caught: %d | Mem: %.1f MB\nRecent Logs:\n%s",
_0x81CA.Version,
_0x801E,
#_0x81CA.Connections,
_0xE4E0.ErrorCount,
_0x1354,
_0xE7FE:GetRecentSummary(4)
)
_0x035E.Text = _0x643C
end)
end
_0x98BA()
_0xF651(_0x8FC9, _0x9002.cfgRefreshDiag, function()
_0x98BA()
_0xE4AF("SUCCESS","อัปเดตข้อมูลสถานะระบบล่าสุดแล้ว","SUCCESS")
end)local _0x8C8E = _0xFC86(_0x9002.tabGuide)
_0xCC53(_0x8C8E, _0x9002.guHead)
_0x8685(_0x8C8E, _0x9002.gu1Title, _0x9002.gu1Desc)
_0x8685(_0x8C8E, _0x9002.gu2Title, _0x9002.gu2Desc)
_0x8685(_0x8C8E, _0x9002.gu3Title, _0x9002.gu3Desc)
_0x6748[_0x9002.tabMain].Visible = true
_0x9B56[_0x9002.tabMain].BackgroundColor3 = _0x0573.pink
_0x9B56[_0x9002.tabMain].TextColor3 = Color3.new(1, 1, 1)
_0x9CBB.Visible = truelocal _0x22BC = _0x365A("TextButton", {
Name ="MeridianStatsWidget",
BackgroundColor3 = _0x0573.panel,
BackgroundTransparency = 0.12,
Position = UDim2.fromOffset(math.max(12, _0x7314.X - 208), 14),
Size = UDim2.fromOffset(192, 34),
Font = Enum.Font.GothamBold,
Text ="Ping: 0 ms | FPS: 60",
TextColor3 = _0x0573.cyan,
TextSize = 11,
AutoButtonColor = false,
Active = true,
ZIndex = 25,
}, _0x3A31)
_0x5CB8(_0x22BC, 10)
_0x04F8(_0x22BC, _0x0573.border, 1.4, 0.25)
_0x6095(_0x22BC, _0x22BC, function()
return _0xC1CD.LockFloatingButtons
end)
_0x4138:SpawnOnce("StatsWidgetUpdater", 0.25, function()
_0x2166("StatsWidgetTick", function()
local _0x5CD9 = 0
pcall(function() _0x5CD9 = math.floor(_0x2A89:GetNetworkPing() * 1000) end)
_0x22BC.Text = string.format("Ping: %d ms | FPS: %d", _0x5CD9, _0x959E)
end)
end)local _0x5787 = _0x365A("ScreenGui", {
Name ="MeridianToggleHubGui",
IgnoreGuiInset = true,
ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
DisplayOrder = 130,
}, nil)
_0x3BDB(_0x5787)
_0x81CA:OnCleanup(function()
if _0x5787 and _0x5787.Parent then _0x5787:Destroy() end
end)
local _0x9067 = _0x365A("TextButton", {
Name ="HubFloatBtn",
Position = UDim2.fromOffset(18, math.max(18, _0x7314.Y - 68)),
Size = UDim2.fromOffset(176, 44),
BackgroundColor3 = Color3.new(1, 1, 1),
Font = Enum.Font.GothamBold,
Text ="+ MERIDIAN HUB",
TextColor3 = Color3.new(1, 1, 1),
TextSize = 12,
AutoButtonColor = false,
Active = true,
ZIndex = 200,
Visible = false,
}, _0x5787)
_0x5CB8(_0x9067, 12)
_0x8594(_0x9067, _0x0573.pink, _0x0573.purple, 45)
_0x04F8(_0x9067, _0x0573.cyan, 1.8, 0.15)
local _0xF4BD = _0x6095(_0x9067, _0x9067, function()
return _0xC1CD.LockFloatingButtons
end)
local function _0x8783(show)
_0x7899 = show and true or false
if _0x7899 then
_0x0745 = false
_0x6988.Text ="—"_0xA342.Visible = true
_0x272B.Visible = true
_0x9CBB.Visible = true
_0x9CBB.Size = UDim2.fromOffset(_0xB91E.X, _0xB91E.Y)
_0xF87B.Scale = 0.9
_0xA218(_0xF87B, 0.28, { Scale = 1 }, Enum.EasingStyle.Back)
_0xA218(_0x9CBB, 0.20, { BackgroundTransparency = 0.03 })
_0x9067.Visible = false
else
_0xA218(_0xF87B, 0.18, { Scale = 0.9 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
_0xA218(_0x9CBB, 0.18, { BackgroundTransparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
task.delay(0.18, function()
if not _0x7899 then
_0x9CBB.Visible = false
_0x9067.Visible = true
end
end)
end
end
_0x6988.MouseButton1Click:Connect(function()
_0x0745 = not _0x0745
_0x6988.Text = _0x0745 and"▢"or"—"_0xA342.Visible = not _0x0745
_0x272B.Visible = not _0x0745
_0xA218(_0x9CBB, 0.26, {
Size = UDim2.fromOffset(_0xB91E.X, _0x0745 and _0xBE98 or _0xB91E.Y)
})
end)
_0x9067.MouseButton1Click:Connect(function()
if _0xF4BD and _0xF4BD() then return end
_0x8783(true)
_0xE4AF("SUCCESS", _0x9002.showUIToast,"SUCCESS")
end)
_0x2793.MouseButton1Click:Connect(function()
_0x8783(false)
_0xE4AF("WARNING", _0x9002.hideUIToast,"WARNING")
end)
_0x81CA:BindConnection(_0x9A16.InputBegan, function(input, processed)
if processed then return end
if input.KeyCode == Enum.KeyCode.RightShift then
_0x8783(not _0x7899)
end
end,"RightShiftToggle")
_0x81CA:BindConnection(_0x2A89.CharacterAdded, function()
_0x19D4 = false
_0x7BF4 = false
_0xCA40:Invalidate(nil)
end,"CharacterAddedReset")
_0xE7FE:Info("Bootstrap","MERIDIAN HUB: V5.6 Apex Balanced Loaded Successfully!")
_0xE4AF("SUCCESS","พร้อมใช้งาน MERIDIAN HUB V5.6 APEX BALANCED","SUCCESS")
print("MERIDIAN HUB: V5.6 Apex Balanced Loaded Successfully!")
