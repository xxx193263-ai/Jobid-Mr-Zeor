-- Script Made By MrZeor01 (FINAL VERSION: Automatic Universal Translation)
local ScreenGui = Instance.new("ScreenGui")

-- MAIN GUI ELEMENTS
local MainFrame = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local ProfileImg = Instance.new("ImageLabel")
local CallToActionText = Instance.new("TextLabel") 
local CloseBtn = Instance.new("TextButton")
local MinimizeBtn = Instance.new("TextButton")
local JobIdInput = Instance.new("TextBox")
local CopyBtn = Instance.new("TextButton")
local JoinBtn = Instance.new("TextButton")
local ExplanationBtn = Instance.new("TextButton") 

-- EXPLANATION WINDOW ELEMENTS
local ExplanationFrame = Instance.new("Frame")
local ExplanTitle = Instance.new("TextLabel")
local ExplanClose = Instance.new("TextButton")
local ExplanText = Instance.new("TextLabel") 

-- Setup Services
local TARGET_USER_ID = 8530190208
local LocalizationService = game:GetService("LocalizationService")
local Players = game:GetService("Players")

-- Setup Parent
ScreenGui.Name = "MrZeor01_Custom_GUI"
ScreenGui.Parent = game.CoreGui
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- MAIN FRAME SETUP
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(0, 85, 255) 
MainFrame.Position = UDim2.new(0.3, 0, 0.3, 0)
MainFrame.Size = UDim2.new(0, 260, 0, 265) 
MainFrame.Active = true
MainFrame.Draggable = true
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 15)
local MainStroke = Instance.new("UIStroke")
MainStroke.Thickness = 4
MainStroke.Color = Color3.fromRGB(0, 255, 255)
MainStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
MainStroke.Parent = MainFrame

-- EXPLANATION FRAME SETUP (Otomatis diterjemahkan oleh Roblox)
ExplanationFrame.Name = "ExplanationFrame"
ExplanationFrame.Parent = ScreenGui
ExplanationFrame.BackgroundColor3 = Color3.fromRGB(0, 50, 150)
ExplanationFrame.Position = UDim2.new(0.55, 0, 0.3, 0)
ExplanationFrame.Size = UDim2.new(0, 350, 0, 400)
ExplanationFrame.Active = true
ExplanationFrame.Draggable = true
ExplanationFrame.Visible = false
Instance.new("UICorner", ExplanationFrame).CornerRadius = UDim.new(0, 10)

ExplanTitle.Parent = ExplanationFrame
ExplanTitle.BackgroundTransparency = 1
ExplanTitle.Size = UDim2.new(1, 0, 0.1, 0)
ExplanTitle.Font = Enum.Font.GothamBold
ExplanTitle.TextSize = 16
ExplanTitle.TextColor3 = Color3.fromRGB(255, 255, 0)
ExplanClose.Parent = ExplanationFrame
ExplanClose.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
ExplanClose.Position = UDim2.new(0.9, 0, 0, 0)
ExplanClose.Size = UDim2.new(0, 35, 0, 35)
ExplanClose.Text = "X"
ExplanClose.TextColor3 = Color3.new(1,1,1)
ExplanClose.MouseButton1Click:Connect(function()
    ExplanationFrame.Visible = false
end)

ExplanText.Parent = ExplanationFrame
ExplanText.BackgroundTransparency = 1
ExplanText.Position = UDim2.new(0.05, 0, 0.1, 0)
ExplanText.Size = UDim2.new(0.9, 0, 0.88, 0)
ExplanText.Font = Enum.Font.SourceSansLight
ExplanText.TextSize = 14
ExplanText.TextColor3 = Color3.fromRGB(255, 255, 255)
ExplanText.TextWrapped = true
ExplanText.TextYAlignment = Enum.TextYAlignment.Top


-- TEKS SUMBER UNTUK DITERJEMAHKAN OTOMATIS
-- Roblox akan mengambil teks ini (Bahasa Indonesia) dan menerjemahkannya ke bahasa pemain
Title.Text = "Script Made By MrZeor01"
CallToActionText.Text = "Don't forget to follow MR_Zeor!"
ExplanationBtn.Text = "❓ Buka Penjelasan | Open Explanation"
JobIdInput.PlaceholderText = "Masukkan JobID / Enter JobID..."
ExplanTitle.Text = "💡 Penjelasan & Info Penting | Explanation & Info"

ExplanText.Text = [[
Halo bro, ini cara pakai fitur JobID:

Tekan tombol “Copy ID”, maka sebuah kode akan tersalin ke clipboard kamu 988688a0-cd19-4283-a9c7-d9847f302e0c

Setelah itu tempel ID server tersebut ke “Join ID”.

And POV—congratulations 🥳🎉
You have successfully returned to the server you left earlier 😈👺😂


⚠️ WARNING ⚠️
JOBID TIDAK AKAN BEKERJA JIKA DIPAKAI DI GAME YANG BERBEDA DARI SEBELUMNYA.

[Khusus Orang Indonesia] 🇮🇩🇮🇩🇮🇩🇮🇩
Btw aku orang Indonesia ya 😹 Nama YouTube ku MR_Zeor jangan lupa di subscribe!
]]
-- END OF SOURCE TEXT


-- Script Warna-Warni (Rainbow)
spawn(function()
    while task.wait() do
        local hue = tick() % 5 / 5
        Title.TextColor3 = Color3.fromHSV(hue, 1, 1)
        MainStroke.Color = Color3.fromHSV(hue, 1, 1)
    end
end)

-- LOGIKA MINIMIZE DAN FUNGSI TOMBOL LAINNYA SAMA SEPERTI SEBELUMNYA
ProfileImg.Name = "ProfileImg"
ProfileImg.Parent = MainFrame
ProfileImg.BackgroundTransparency = 1.000
ProfileImg.Position = UDim2.new(0.35, 0, 0.16, 0) 
ProfileImg.Size = UDim2.new(0, 80, 0, 80)
ProfileImg.Image = "rbxthumb://type=AvatarBust&id="..TARGET_USER_ID.."&w=420&h=420"
Instance.new("UICorner", ProfileImg).CornerRadius = UDim.new(0, 10)

CloseBtn.Name = "CloseBtn"
CloseBtn.Parent = MainFrame
CloseBtn.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
CloseBtn.Position = UDim2.new(0.88, 0, 0.03, 0)
CloseBtn.Size = UDim2.new(0, 20, 0, 20)
CloseBtn.Text = "X"
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 5)

MinimizeBtn.Name = "MinimizeBtn"
MinimizeBtn.Parent = MainFrame
MinimizeBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
MinimizeBtn.Position = UDim2.new(0.78, 0, 0.03, 0)
MinimizeBtn.Size = UDim2.new(0, 20, 0, 20)
MinimizeBtn.Text = "-"
Instance.new("UICorner", MinimizeBtn).CornerRadius = UDim.new(0, 5)

ExplanationBtn.MouseButton1Click:Connect(function()
    ExplanationFrame.Visible = not ExplanationFrame.Visible
end)

local minimized = false
MinimizeBtn.MouseButton1Click:Connect(function()
    if not minimized then
        MainFrame:TweenSize(UDim2.new(0, 260, 0, 40), "Out", "Quad", 0.3, true)
        JobIdInput.Visible, CopyBtn.Visible, JoinBtn.Visible, ProfileImg.Visible, CallToActionText.Visible, ExplanationBtn.Visible = false, false, false, false, false, false
    else
        MainFrame:TweenSize(UDim2.new(0, 260, 0, 265), "Out", "Quad", 0.3, true)
        JobIdInput.Visible, CopyBtn.Visible, JoinBtn.Visible, ProfileImg.Visible, CallToActionText.Visible, ExplanationBtn.Visible = true, true, true, true, true, true
    end
    minimized = not minimized
end)

JobIdInput.Name = "JobIdInput"
JobIdInput.Parent = MainFrame
JobIdInput.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
JobIdInput.Position = UDim2.new(0.1, 0, 0.73, 0)
JobIdInput.Size = UDim2.new(0.8, 0, 0.10, 0)
Instance.new("UICorner", JobIdInput)

CopyBtn.Name = "CopyBtn"
CopyBtn.Parent = MainFrame
CopyBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
CopyBtn.Position = UDim2.new(0.1, 0, 0.85, 0)
CopyBtn.Size = UDim2.new(0.38, 0, 0.12, 0)
CopyBtn.Text = "Copy ID"
Instance.new("UICorner", CopyBtn)

JoinBtn.Name = "JoinBtn"
JoinBtn.Parent = MainFrame
JoinBtn.BackgroundColor3 = Color3.fromRGB(0, 255, 127)
JoinBtn.Position = UDim2.new(0.52, 0, 0.85, 0)
JoinBtn.Size = UDim2.new(0.38, 0, 0.12, 0)
JoinBtn.Text = "Join ID"
Instance.new("UICorner", JoinBtn)

CopyBtn.MouseButton1Click:Connect(function()
    setclipboard(tostring(game.JobId))
    CopyBtn.Text = "Copied!"
    task.wait(1)
    CopyBtn.Text = "Copy ID"
end)

JoinBtn.MouseButton1Click:Connect(function()
    local id = JobIdInput.Text
    if id ~= "" then
        game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, id, game.Players.LocalPlayer)
    end
end)

CloseBtn.MouseButton1Click:Connect(function() 
    ScreenGui:Destroy() 
    ExplanationFrame:Destroy()
end)
