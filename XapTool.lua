-- loadstring(game:HttpGet("https://raw.githubusercontent.com/xapongg/Percobaan/refs/heads/main/XapTool.lua"))()


--// Services
local Players = game:GetService("Players")
local VirtualUser = game:GetService("VirtualUser")
local VIM = game:GetService("VirtualInputManager")
local UIS = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local ReplicatedStorage = game:GetService("ReplicatedStorage")

--------------------------------------------------
--// AUTO ANTI AFK (BUILT-IN TEMPLATE)
--------------------------------------------------
local AntiAFK_Enabled = true
local IdleConn

if AntiAFK_Enabled then
    IdleConn = LocalPlayer.Idled:Connect(function()
        VirtualUser:Button2Down(Vector2.new(0,0), Camera.CFrame)
        task.wait(0.2)
        VirtualUser:Button2Up(Vector2.new(0,0), Camera.CFrame)
    end)

    task.spawn(function()
        while AntiAFK_Enabled do
            task.wait(60) 
            pcall(function()
                VIM:SendKeyEvent(true, Enum.KeyCode.Unknown, false, game)
                task.wait(0.05)
                VIM:SendKeyEvent(false, Enum.KeyCode.Unknown, false, game)
            end)
        end
    end)
end

--// Wind UI
local Icons = loadstring(game:HttpGetAsync(
    "https://raw.githubusercontent.com/Footagesus/Icons/main/Main-v2.lua"
))()

local WindUI = loadstring(game:HttpGet(
    "https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"
))()

--// Window
local Window = WindUI:CreateWindow({
    Title = "XapVerseHub - Nama Game | v0.0.0.1",
    Folder = "NamaGame",
    Size = UDim2.fromOffset(580, 460),
    MinSize = Vector2.new(560, 350),
    MaxSize = Vector2.new(850, 560),
    Transparent = true,
    Theme = "Dark",
    Resizable = true,
    IconSize = 28,
    SideBarWidth = 220,
    BackgroundImageTransparency = 0.42,
    HideSearchBar = false,
    ScrollBarEnabled = false,
})

WindUI:Notify({
    Title = "Welcome",
    Content = "XapVerse Loaded",
    Icon = "rbxassetid://135878568033396",
    Duration = 5,
    CanClose = false,
})

pcall(function()
    Window:EditOpenButton({ Enabled = false })
end)

-- Create ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "XapVerseHub_Toggle"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local ToggleButton = Instance.new("ImageButton")
ToggleButton.Parent = ScreenGui
ToggleButton.Size = UDim2.fromOffset(55, 55)
ToggleButton.Position = UDim2.new(0, 20, 0, 50)
ToggleButton.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
ToggleButton.BackgroundTransparency = 0
ToggleButton.Image = "rbxassetid://135878568033396"
ToggleButton.ImageColor3 = Color3.fromRGB(255,255,255)
ToggleButton.ZIndex = 999

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 12)
UICorner.Parent = ToggleButton

local UIStroke = Instance.new("UIStroke")
UIStroke.Thickness = 1
UIStroke.Color = Color3.fromRGB(60, 60, 60)
UIStroke.Parent = ToggleButton

local dragging = false
local dragInput = nil
local dragStart = nil
local startPos = nil

local function update(input)
    local delta = input.Position - dragStart
    ToggleButton.Position = UDim2.new(
        startPos.X.Scale,
        startPos.X.Offset + delta.X,
        startPos.Y.Scale,
        startPos.Y.Offset + delta.Y
    )
end

ToggleButton.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = ToggleButton.Position
        dragInput = input

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

ToggleButton.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UIS.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        update(input)
    end
end)

ToggleButton.MouseButton1Click:Connect(function()
    Window:Toggle()
end)

Window:OnDestroy(function()
    if ScreenGui then
        ScreenGui:Destroy()
    end
end)

--// TAB MAIN
local MainTab = Window:Tab({
    Title = "Main",
    Icon = Icons.home
})

MainTab:Select()

--------------------------------------------------
--// DEBUG & DEVELOPER TOOLS
--------------------------------------------------
MainTab:Section({
    Title = "Tools",
    Icon = Icons.wrench
})

MainTab:Button({
    Title = "Moon Dex",
    Desc = "Buka Moon Dex Explorer",
    Callback = function()
        local ok, err = pcall(function()
            loadstring(game:HttpGet("https://obj.wearedevs.net/s/610067c537cd63b05ca78e6a.lua"))()
        end)
        WindUI:Notify({
            Title = "Moon Dex",
            Content = ok and "Moon Dex berhasil dijalankan." or ("Gagal memuat: " .. tostring(err)),
            Duration = 4
        })
    end
})

MainTab:Button({
    Title = "Simple Spy",
    Desc = "Buka SimpleSpy Remote Logger",
    Callback = function()
        local ok, err = pcall(function()
            loadstring(game:HttpGet("https://raw.githubusercontent.com/exxtremestuffs/SimpleSpySource/master/SimpleSpy.lua"))()
        end)
        WindUI:Notify({
            Title = "Simple Spy",
            Content = ok and "Simple Spy berhasil dijalankan." or ("Gagal memuat: " .. tostring(err)),
            Duration = 4
        })
    end
})

MainTab:Button({
    Title = "Console",
    Desc = "Buka Developer Console Roblox",
    Callback = function()
        local ok, err = pcall(function()
            game:GetService("StarterGui"):SetCore("DevConsoleVisible", true)
        end)
        WindUI:Notify({
            Title = "Console",
            Content = ok and "Developer Console dibuka." or ("Gagal membuka console: " .. tostring(err)),
            Duration = 4
        })
    end
})


--------------------------------------------------
--// TAB AUTO
--------------------------------------------------
local AutoTab = Window:Tab({
    Title = "Auto",
    Icon = Icons.repeat_2 or Icons.play
})

AutoTab:Section({
    Title = "Remote",
    Icon = Icons.wrench
})

local RemoteCodeText = ""
local AutoRemoteRunning = false
local RemoteInputElement

local function compileRemoteCode()
    if RemoteCodeText == nil or RemoteCodeText:match("^%s*$") then
        WindUI:Notify({
            Title = "Remote Code",
            Content = "Input remote masih kosong!",
            Duration = 3
        })
        return nil
    end

    local compiledFunc, compileErr = loadstring(RemoteCodeText)
    if not compiledFunc then
        WindUI:Notify({
            Title = "Syntax Error",
            Content = tostring(compileErr),
            Duration = 5
        })
        return nil
    end

    return compiledFunc
end

RemoteInputElement = AutoTab:Input({
    Title = "Remote Code (SimpleSpy)",
    Desc = "Paste kode remote hasil copy dari SimpleSpy di sini",
    Value = "",
    Placeholder = "game:GetService(\"ReplicatedStorage\")...",
    Callback = function(text)
        RemoteCodeText = text
    end
})

AutoTab:Button({
    Title = "Run Remote Once",
    Desc = "Menjalankan kode remote satu kali",
    Callback = function()
        local compiledFunc = compileRemoteCode()
        if not compiledFunc then return end

        local ok, runErr = pcall(compiledFunc)
        WindUI:Notify({
            Title = ok and "Run Remote Once" or "Runtime Error",
            Content = ok and "Remote berhasil dieksekusi sekali." or tostring(runErr),
            Duration = 4
        })
    end
})

AutoTab:Toggle({
    Title = "Auto Run Remote",
    Desc = "Menjalankan kode remote di atas secara berulang dengan task.wait()",
    Value = false,
    Callback = function(state)
        AutoRemoteRunning = state
        if state then
            local compiledFunc = compileRemoteCode()
            if not compiledFunc then
                AutoRemoteRunning = false
                return
            end

            task.spawn(function()
                while AutoRemoteRunning do
                    local ok, runErr = pcall(compiledFunc)
                    if not ok then
                        AutoRemoteRunning = false
                        WindUI:Notify({
                            Title = "Runtime Error",
                            Content = tostring(runErr),
                            Duration = 5
                        })
                        break
                    end
                    task.wait()
                end
            end)
        end
    end
})

AutoTab:Button({
    Title = "Clear Input",
    Desc = "Mengosongkan isi input kode remote",
    Callback = function()
        RemoteCodeText = ""
        pcall(function()
            if RemoteInputElement and RemoteInputElement.Set then
                RemoteInputElement:Set("")
            elseif RemoteInputElement and RemoteInputElement.SetValue then
                RemoteInputElement:SetValue("")
            end
        end)
        WindUI:Notify({
            Title = "Clear Input",
            Content = "Input kode remote dikosongkan.",
            Duration = 2
        })
    end
})








local RemoteQuickGui = Instance.new("ScreenGui")
RemoteQuickGui.Name = "XapVerseHub_QuickRunRemote"
RemoteQuickGui.ResetOnSpawn = false
RemoteQuickGui.Enabled = false
RemoteQuickGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local QuickRunButton = Instance.new("TextButton")
QuickRunButton.Parent = RemoteQuickGui
QuickRunButton.Size = UDim2.fromOffset(120, 40)
QuickRunButton.Position = UDim2.new(0.5, -60, 0.15, 0)
QuickRunButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
QuickRunButton.TextColor3 = Color3.fromRGB(255, 255, 255)
QuickRunButton.Text = "Run Remote"
QuickRunButton.Font = Enum.Font.GothamBold
QuickRunButton.TextSize = 14
QuickRunButton.ZIndex = 999

local QuickRunCorner = Instance.new("UICorner")
QuickRunCorner.CornerRadius = UDim.new(0, 8)
QuickRunCorner.Parent = QuickRunButton

local QuickRunStroke = Instance.new("UIStroke")
QuickRunStroke.Thickness = 1
QuickRunStroke.Color = Color3.fromRGB(70, 70, 70)
QuickRunStroke.Parent = QuickRunButton

local qDragging = false
local qDragInput = nil
local qDragStart = nil
local qStartPos = nil

local function updateQuickPos(input)
    local delta = input.Position - qDragStart
    QuickRunButton.Position = UDim2.new(
        qStartPos.X.Scale,
        qStartPos.X.Offset + delta.X,
        qStartPos.Y.Scale,
        qStartPos.Y.Offset + delta.Y
    )
end

QuickRunButton.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        qDragging = true
        qDragStart = input.Position
        qStartPos = QuickRunButton.Position
        qDragInput = input

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                qDragging = false
            end
        end)
    end
end)

QuickRunButton.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        qDragInput = input
    end
end)

UIS.InputChanged:Connect(function(input)
    if input == qDragInput and qDragging then
        updateQuickPos(input)
    end
end)

QuickRunButton.MouseButton1Click:Connect(function()
    local compiledFunc = compileRemoteCode()
    if not compiledFunc then return end

    local ok, runErr = pcall(compiledFunc)
    WindUI:Notify({
        Title = ok and "Run Remote" or "Runtime Error",
        Content = ok and "Remote berhasil dieksekusi." or tostring(runErr),
        Duration = 3
    })
end)

AutoTab:Toggle({
    Title = "Floating Run Remote Button",
    Desc = "Munculkan atau hilangkan tombol Run Remote di layar Roblox",
    Value = false,
    Callback = function(state)
        RemoteQuickGui.Enabled = state
        QuickRunButton.Visible = state
    end
})























AutoTab:Section({
    Title = "RCU",
    Icon = Icons.wrench
})


local HoldTapRunning = false

local function getTapTarget()
    local playerGui = LocalPlayer:FindFirstChild("PlayerGui")
    local gameGui = playerGui and playerGui:FindFirstChild("Game")
    local bottomFrame = gameGui and gameGui:FindFirstChild("Bottom")
    local tapObj = bottomFrame and bottomFrame:FindFirstChild("Tap")
    if not tapObj then
        return nil
    end
    if tapObj:IsA("GuiButton") then
        return tapObj
    end
    for _, desc in ipairs(tapObj:GetDescendants()) do
        if desc:IsA("GuiButton") then
            return desc
        end
    end
    return tapObj
end

local function fireHoldStart(target)
    pcall(function()
        if target:IsA("GuiButton") then
            for _, conn in ipairs(getconnections(target.MouseButton1Down)) do
                conn:Fire()
            end
            for _, conn in ipairs(getconnections(target.InputBegan)) do
                conn:Fire({
                    UserInputType = Enum.UserInputType.MouseButton1,
                    UserInputState = Enum.UserInputState.Begin
                })
            end
        else
            for _, conn in ipairs(getconnections(target.InputBegan)) do
                conn:Fire({
                    UserInputType = Enum.UserInputType.MouseButton1,
                    UserInputState = Enum.UserInputState.Begin
                })
            end
        end
    end)
    pcall(function()
        local pos = target.AbsolutePosition + (target.AbsoluteSize / 2)
        VIM:SendMouseButtonEvent(pos.X, pos.Y, 0, true, game, 1)
    end)
end

local function fireHoldEnd(target)
    if not target then return end
    pcall(function()
        if target:IsA("GuiButton") then
            for _, conn in ipairs(getconnections(target.MouseButton1Up)) do
                conn:Fire()
            end
            for _, conn in ipairs(getconnections(target.InputEnded)) do
                conn:Fire({
                    UserInputType = Enum.UserInputType.MouseButton1,
                    UserInputState = Enum.UserInputState.End
                })
            end
        else
            for _, conn in ipairs(getconnections(target.InputEnded)) do
                conn:Fire({
                    UserInputType = Enum.UserInputType.MouseButton1,
                    UserInputState = Enum.UserInputState.End
                })
            end
        end
    end)
    pcall(function()
        local pos = target.AbsolutePosition + (target.AbsoluteSize / 2)
        VIM:SendMouseButtonEvent(pos.X, pos.Y, 0, false, game, 1)
    end)
end

AutoTab:Toggle({
    Title = "Hold Tap Frame",
    Desc = "Menahan frame PlayerGui.Game.Bottom.Tap dalam loop task.wait()",
    Value = false,
    Callback = function(state)
        HoldTapRunning = state
        if state then
            local target = getTapTarget()
            if not target then
                HoldTapRunning = false
                WindUI:Notify({
                    Title = "Hold Tap Frame",
                    Content = "Frame Game.Bottom.Tap tidak ditemukan!",
                    Duration = 3
                })
                return
            end

            task.spawn(function()
                while HoldTapRunning do
                    local currentTarget = getTapTarget()
                    if currentTarget then
                        fireHoldStart(currentTarget)
                    end
                    task.wait()
                end
                fireHoldEnd(target)
            end)
        else
            local target = getTapTarget()
            fireHoldEnd(target)
        end
    end
})
