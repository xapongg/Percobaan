local ReplicatedStorage = game:GetService("ReplicatedStorage")
local clickMoney = ReplicatedStorage:WaitForChild("Events"):WaitForChild("ClickMoney")
local clickCrystal = ReplicatedStorage:WaitForChild("Events"):WaitForChild("CrystalGrinder"):WaitForChild("Click")


local remotes = {
    clickCrystal,
    clickMoney,
    clickMoney:WaitForChild("MarsClicker"),
    clickMoney:WaitForChild("ClickMarsRune"),
    clickMoney:WaitForChild("ClickMining2"),
    clickMoney:WaitForChild("AtomClicker"),
    clickMoney:WaitForChild("ClickMining"),
    clickMoney:WaitForChild("ClickLand"),
    clickMoney:WaitForChild("CreateRunestone"),
    
}

local running = true

task.spawn(function()
    while running do
        for _, remote in ipairs(remotes) do
            if not running then
                break
            end
            pcall(function()
                remote:FireServer()
            end)
        end
        task.wait() -- Ubah angka delay sesuai kebutuhan (misal: 0.05 atau 0.2)
    end
end)
