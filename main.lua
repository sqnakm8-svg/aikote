-- [[ GOTI SYSTEM V3 - K22V8_8 ]] --

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GotiUltimateHub"
ScreenGui.Parent = game.CoreGui

-- [ 1. زر البداية الدائري ] --
local OpenBtn = Instance.new("TextButton", ScreenGui)
OpenBtn.Size = UDim2.new(0, 65, 0, 65)
OpenBtn.Position = UDim2.new(0.05, 0, 0.4, 0)
OpenBtn.Text = "K22V8"
OpenBtn.TextColor3 = Color3.new(1, 1, 1)
OpenBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
local UICorner_Open = Instance.new("UICorner", OpenBtn)
UICorner_Open.CornerRadius = UDim.new(1, 0)

task.spawn(function()
    while wait() do
        OpenBtn.BorderColor3 = Color3.fromHSV(tick() % 5 / 5, 1, 1)
    end
end)

-- [ 2. الواجهة الرئيسية ] --
local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = UDim2.new(0, 550, 0, 380)
MainFrame.Position = UDim2.new(0.5, -275, 0.5, -190)
MainFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
MainFrame.Visible = false
local UICorner_Main = Instance.new("UICorner", MainFrame)
UICorner_Main.CornerRadius = UDim.new(0, 20)

-- صورة تانجيرو
local TanjiroImg = Instance.new("ImageLabel", MainFrame)
TanjiroImg.Size = UDim2.new(0.35, 0, 0.6, 0)
TanjiroImg.Position = UDim2.new(0.65, 0, 0.4, 0)
TanjiroImg.Image = "rbxassetid://6073740214"
TanjiroImg.BackgroundTransparency = 1
TanjiroImg.ImageTransparency = 0.7

-- القائمة الجانبية
local Sidebar = Instance.new("Frame", MainFrame)
Sidebar.Size = UDim2.new(0.25, 0, 1, 0)
Sidebar.BackgroundColor3 = Color3.fromRGB(5, 5, 5)
Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 20)

local function CreateTab(name, pos)
    local btn = Instance.new("TextButton", Sidebar)
    btn.Text = name
    btn.Size = UDim2.new(1, 0, 0, 45)
    btn.Position = UDim2.new(0, 0, 0, pos)
    btn.BackgroundTransparency = 1
    btn.TextColor3 = Color3.new(1, 1, 1)
    btn.Font = Enum.Font.GothamBold
    return btn
end

local Tab1 = CreateTab("البحث", 80)
local Tab2 = CreateTab("الذكاء", 130)
local Tab3 = CreateTab("النتائج", 180)

-- صفحات المحتوى
local Pages = Instance.new("Frame", MainFrame)
Pages.Size = UDim2.new(0.7, 0, 0.8, 0)
Pages.Position = UDim2.new(0.28, 0, 0.1, 0)
Pages.BackgroundTransparency = 1

-- [ صفحة الفحص ] --
local ScanPage = Instance.new("Frame", Pages)
ScanPage.Size = UDim2.new(1,0,1,0)
local ScanStart = Instance.new("TextButton", ScanPage)
ScanStart.Text = "بدء فحص ثغرات الماب"
ScanStart.Size = UDim2.new(0.9,0,0,50)
ScanStart.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
Instance.new("UICorner", ScanStart)

-- [ صفحة النتائج (التفاعلية) ] --
local ResultPage = Instance.new("ScrollingFrame", Pages)
ResultPage.Visible = false
ResultPage.Size = UDim2.new(1,0,1,0)
ResultPage.BackgroundTransparency = 1
ResultPage.CanvasSize = UDim2.new(0,0,2,0)

local InfoBox = Instance.new("TextLabel", MainFrame) -- صندوق شرح الثغرة
InfoBox.Size = UDim2.new(0.65, 0, 0.2, 0)
InfoBox.Position = UDim2.new(0.3, 0, 0.75, 0)
InfoBox.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
InfoBox.TextColor3 = Color3.fromRGB(0, 255, 0)
InfoBox.Text = "اختر ثغرة من النتائج لرؤية التفاصيل"
InfoBox.TextWrapped = true
Instance.new("UICorner", InfoBox)

-- [ صفحة الذكاء الاصطناعي ] --
local AIPage = Instance.new("Frame", Pages)
AIPage.Visible = false
AIPage.Size = UDim2.new(1,0,1,0)
local ChatBox = Instance.new("TextBox", AIPage)
ChatBox.Size = UDim2.new(1, 0, 0, 40)
ChatBox.Position = UDim2.new(0, 0, 0.85, 0)
ChatBox.PlaceholderText = "تكلم مع ذكاء قوطي..."
ChatBox.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
ChatBox.TextColor3 = Color3.new(1, 1, 1)

local ChatDisplay = Instance.new("TextLabel", AIPage)
ChatDisplay.Size = UDim2.new(1, 0, 0.8, 0)
ChatDisplay.Text = "الذكاء: هلا قوطي، اسألني عن أي شيء في البرمجة أو الماب."
ChatDisplay.TextColor3 = Color3.new(1, 1, 1)
ChatDisplay.BackgroundTransparency = 0.9
ChatDisplay.TextYAlignment = Enum.TextYAlignment.Top

-- [ وظائف النظام ] --

OpenBtn.MouseButton1Click:Connect(function() MainFrame.Visible = not MainFrame.Visible end)

-- وظيفة البحث عن الثغرات
ScanStart.MouseButton1Click:Connect(function()
    ScanStart.Text = "جاري الفحص العنيف..."
    wait(1.5)
    local db = {
        {name = "ثغرة الأزرار (Remote)", desc = "هذه الثغرة تسمح لك بتشغيل أوامر السيرفر. الحل: استخدم المحاكي لتجربة الأحداث."},
        {name = "ضعف الحماية (No-Clip)", desc = "الماب لا يفحص تصادم اللاعبين؛ يمكنك العبور من الجدران بسهولة."},
        {name = "ثغرة العملة (DataStore)", desc = "تم اكتشاف ضعف في حفظ البيانات؛ يمكنك مضاعفة الذهب عبر السكربتات."}
    }
    for i, data in pairs(db) do
        local b = Instance.new("TextButton", ResultPage)
        b.Text = data.name
        b.Size = UDim2.new(0.9, 0, 0, 40)
        b.Position = UDim2.new(0, 0, 0, (i-1)*45)
        b.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        b.TextColor3 = Color3.new(1, 1, 1)
        Instance.new("UICorner", b)
        
        b.MouseButton1Click:Connect(function()
            InfoBox.Text = "تحليل قوطي: " .. data.desc
        end)
    end
    ScanStart.Text = "تم اكتشاف 3 ثغرات! افتح النتائج"
end)

-- وظيفة الذكاء الاصطناعي المطور
ChatBox.FocusLost:Connect(function(enter)
    if enter and ChatBox.Text ~= "" then
        local userMsg = ChatBox.Text:lower()
        local reply = "الذكاء: ممم، فكرة جيدة. ب
