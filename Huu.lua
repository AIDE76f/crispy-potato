-- مكتبة الواجهة
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"))()
local Window = Library.CreateLib("Farm or Die - Helper", "DarkScene")

-- التبويبات
local Tab1 = Window:NewTab("Auto Farm")
local Section1 = Tab1:NewSection("Main Functions")

Section1:NewToggle("Auto Collect Gems", "يقوم بتجميع الجواهر تلقائياً من الماب", function(state)
    _G.AutoCollect = state
    while _G.AutoCollect do
        wait(1)
        -- هنا يتم إضافة الكود الخاص بالوصول للجواهر بناءً على أماكنها في الماب
        -- ملاحظة: يجب معرفة أسماء الـ Parts الخاصة بالجواهر داخل Workspace
        print("Searching for gems...")
    end
end)

Section1:NewButton("Anti-AFK", "يمنع طردك من اللعبة بسبب الخمول", function()
    local vu = game:GetService("VirtualUser")
    game:GetService("Players").LocalPlayer.Idled:Connect(function()
        vu:Button2Down(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
        wait(1)
        vu:Button2Up(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
    end)
end)
