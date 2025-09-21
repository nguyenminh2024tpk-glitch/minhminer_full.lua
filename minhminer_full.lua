local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local allowedKeys = {["1234"]=1,["2222"]=1,["2025"]=1}

local rainbowFrames,hue,rainbowTexts={},0,{}
RunService.Heartbeat:Connect(function()
    hue=(hue+0.005)%1
    for _,b in pairs(rainbowFrames)do if b and b.Parent then b.Color=Color3.fromHSV(hue,0.8,1)end end
    for _,l in pairs(rainbowTexts)do if l and l.Parent then l.TextColor3=Color3.fromHSV(hue,1,1)end end
end)

local function RainbowBorder(frame)local s=Instance.new("UIStroke",frame)s.Thickness=3 table.insert(rainbowFrames,s)end
local function RainbowText(lbl)table.insert(rainbowTexts,lbl)end

local function runMarquee()
    local g=Instance.new("ScreenGui",LocalPlayer.PlayerGui)g.IgnoreGuiInset=true
    local t=Instance.new("TextLabel",g)t.Size=UDim2.new(0,300,0,50)t.Position=UDim2.new(0,-300,0.05,0)
    t.BackgroundTransparency=1 t.Text="SCRIPT BY MINHMINER" t.Font=Enum.Font.GothamBold t.TextScaled=true t.TextStrokeTransparency=0 RainbowText(t)
    local x=-t.AbsoluteSize.X local c; c=RunService.RenderStepped:Connect(function()if t.Parent then x=x+2 if x>workspace.CurrentCamera.ViewportSize.X then x=-t.AbsoluteSize.X end t.Position=UDim2.new(0,x,0.05,0)else c:Disconnect()end end)
    local fi=TweenService:Create(t,TweenInfo.new(1.5),{TextTransparency=0})local fo=TweenService:Create(t,TweenInfo.new(1.5),{TextTransparency=1})
    task.spawn(function()while t.Parent do fi:Play()fi.Completed:Wait()task.wait(2)fo:Play()fo.Completed:Wait()end end)
    task.delay(7,function()if g then g:Destroy()end end)
end

local floatEnabled,floatPart,floatCon,invisCon=false,nil,nil,nil
local function stopFloat()if floatPart then floatPart:Destroy()floatPart=nil end if floatCon then floatCon:Disconnect()floatCon=nil end end
local function startFloat()stopFloat()local c=LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()local hrp=c:WaitForChild("HumanoidRootPart")
floatPart=Instance.new("Part")floatPart.Size=Vector3.new(15,1,15)floatPart.Anchored=true floatPart.CanCollide=true floatPart.Transparency=1 floatPart.Parent=workspace
floatCon=RunService.Heartbeat:Connect(function()if floatPart and hrp.Parent then floatPart.Position=hrp.Position-Vector3.new(0,3,0)end end)end

local boostEnabled=false
local function toggleBoost()boostEnabled=not boostEnabled local h=LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")if h then h.WalkSpeed=boostEnabled and 50 or 16 end end

local speedEnabled=false
local function toggleSpeed()speedEnabled=not speedEnabled local h=LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")if h then h.WalkSpeed=speedEnabled and 100 or 16 end end

local gravityEnabled=false
local function toggleGravity()gravityEnabled=not gravityEnabled workspace.Gravity=gravityEnabled and 50 or 196.2 end

local invisEnabled=false
local function toggleInvisible()
    invisEnabled=not invisEnabled
    local char=LocalPlayer.Character
    if char then
        for _,p in pairs(char:GetDescendants())do if p:IsA("BasePart")then p.LocalTransparencyModifier=invisEnabled and 1 or 0 end end
    end
end

local antiLagEnabled=false
local function toggleAntiLag()
    antiLagEnabled=not antiLagEnabled
    settings().Rendering.QualityLevel=antiLagEnabled and Enum.QualityLevel.Level01 or Enum.QualityLevel.Automatic
end

local function makeDrag(obj)
    local d,ds,st local uis=UserInputService
    obj.InputBegan:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 then d=true ds=i.Position st=obj.Position end end)
    obj.InputEnded:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 then d=false end end)
    uis.InputChanged:Connect(function(i)if d and i.UserInputType==Enum.UserInputType.MouseMovement then local delta=i.Position-ds obj.Position=UDim2.new(st.X.Scale,st.X.Offset+delta.X,st.Y.Scale,st.Y.Offset+delta.Y)end end)
end

local function loadTab1()
    local g=Instance.new("Frame",LocalPlayer.PlayerGui.MainGui)g.Size=UDim2.new(0,280,0,140)g.Position=UDim2.new(0,20,0,100)g.BackgroundColor3=Color3.fromRGB(25,25,35)Instance.new("UICorner",g).CornerRadius=UDim.new(0,12)RainbowBorder(g)
    local t=Instance.new("TextLabel",g)t.Size=UDim2.new(1,0,0,30)t.Text="Tab1: Boost/Speed/Gravity/Float"t.TextScaled=true t.BackgroundTransparency=1 RainbowText(t)
    local function makeBtn(txt,pos,cb)
        local b=Instance.new("TextButton",g)b.Size=UDim2.new(0,120,0,30)b.Position=pos b.Text=txt b.BackgroundColor3=Color3.fromRGB(60,60,100)b.TextColor3=Color3.fromRGB(255,255,255)b.TextScaled=true Instance.new("UICorner",b).CornerRadius=UDim.new(0,8)b.MouseButton1Click:Connect(cb)return b end
    makeBtn("Boost",UDim2.new(0,10,0,40),toggleBoost)
    makeBtn("Speed",UDim2.new(0,150,0,40),toggleSpeed)
    makeBtn("Gravity",UDim2.new(0,10,0,80),toggleGravity)
    local fb=makeBtn("Float: Off",UDim2.new(0,150,0,80),function()floatEnabled=not floatEnabled if floatEnabled then startFloat()else stopFloat()end fb.Text=floatEnabled and "Float: On" or "Float: Off"end)
end

local function loadTab2()
    local g=Instance.new("Frame",LocalPlayer.PlayerGui.MainGui)g.Size=UDim2.new(0,200,0,100)g.Position=UDim2.new(0,20,0,100)g.BackgroundColor3=Color3.fromRGB(25,25,35)Instance.new("UICorner",g).CornerRadius=UDim.new(0,12)RainbowBorder(g)
    local t=Instance.new("TextLabel",g)t.Size=UDim2.new(1,0,0,30)t.Text="Tab2: Invisible"t.TextScaled=true t.BackgroundTransparency=1 RainbowText(t)
    local b=Instance.new("TextButton",g)b.Size=UDim2.new(0,160,0,40)b.Position=UDim2.new(0.5,-80,0.5,-20)b.Text="Invisible: Off"b.TextScaled=true b.BackgroundColor3=Color3.fromRGB(60,60,100)b.TextColor3=Color3.fromRGB(255,255,255)Instance.new("UICorner",b).CornerRadius=UDim.new(0,8)
    b.MouseButton1Click:Connect(function()toggleInvisible()invisEnabled=not not invisEnabled b.Text=invisEnabled and "Invisible: On" or "Invisible: Off"end)
end

local function loadTab3()
    local g=Instance.new("Frame",LocalPlayer.PlayerGui.MainGui)g.Size=UDim2.new(0,200,0,100)g.Position=UDim2.new(0,20,0,100)g.BackgroundColor3=Color3.fromRGB(25,25,35)Instance.new("UICorner",g).CornerRadius=UDim.new(0,12)RainbowBorder(g)
    local t=Instance.new("TextLabel",g)t.Size=UDim2.new(1,0,0,30)t.Text="Tab3: Anti-Lag"t.TextScaled=true t.BackgroundTransparency=1 RainbowText(t)
    local b=Instance.new("TextButton",g)b.Size=UDim2.new(0,160,0,40)b.Position=UDim2.new(0.5,-80,0.5,-20)b.Text="AntiLag: Off"b.TextScaled=true b.BackgroundColor3=Color3.fromRGB(60,60,100)b.TextColor3=Color3.fromRGB(255,255,255)Instance.new("UICorner",b).CornerRadius=UDim.new(0,8)
    b.MouseButton1Click:Connect(function()toggleAntiLag()antiLagEnabled=not not antiLagEnabled b.Text=antiLagEnabled and "AntiLag: On" or "AntiLag: Off"end)
end

local function loadMainGui()
    if LocalPlayer.PlayerGui:FindFirstChild("MainGui")then return end
    local g=Instance.new("ScreenGui",LocalPlayer.PlayerGui)g.Name="MainGui"
    local m=Instance.new("Frame",g)m.Size=UDim2.new(0,320,0,220)m.Position=UDim2.new(0.5,-160,0.5,-110)m.BackgroundColor3=Color3.fromRGB(30,30,40)Instance.new("UICorner",m).CornerRadius=UDim.new(0,12)RainbowBorder(m)makeDrag(m)
    local t=Instance.new("TextLabel",m)t.Size=UDim2.new(1,0,0,30)t.Text="Main GUI - MinhMiner Script"t.BackgroundTransparency=1 t.TextScaled=true RainbowText(t)
    local c=Instance.new("TextButton",m)c.Size=UDim2.new(0,25,0,25)c.Position=UDim2.new(1,-30,0,5)c.Text="X"c.BackgroundColor3=Color3.fromRGB(200,50,50)c.TextColor3=Color3.fromRGB(255,255,255)Instance.new("UICorner",c).CornerRadius=UDim.new(0,6)c.MouseButton1Click:Connect(function()g:Destroy()end)
    local mn=Instance.new("TextButton",m)mn.Size=UDim2.new(0,25,0,25)mn.Position=UDim2.new(1,-60,0,5)mn.Text="-"mn.BackgroundColor3=Color3.fromRGB(100,100,100)mn.TextColor3=Color3.fromRGB(255,255,255)Instance.new("UICorner",mn).CornerRadius=UDim.new(0,6)
    local minimized=false mn.MouseButton1Click:Connect(function()minimized=not minimized m.Size=minimized and UDim2.new(0,320,0,35)or UDim2.new(0,320,0,220)end)
    local b1=Instance.new("TextButton",m)b1.Size=UDim2.new(0,80,0,35)b1.Position=UDim2.new(0,10,0,50)b1.Text="Tab1"b1.BackgroundColor3=Color3.fromRGB(70,70,100)b1.TextColor3=Color3.fromRGB(255,255,255)Instance.new("UICorner",b1).CornerRadius=UDim.new(0,6)b1.MouseButton1Click:Connect(loadTab1)
    local b2=Instance.new("TextButton",m)b2.Size=UDim2.new(0,80,0,35)b2.Position=UDim2.new(0,110,0,50)b2.Text="Tab2"b2.BackgroundColor3=Color3.fromRGB(70,70,100)b2.TextColor3=Color3.fromRGB(255,255,255)Instance.new("UICorner",b2).CornerRadius=UDim.new(0,6)b2.MouseButton1Click:Connect(loadTab2)
    local b3=Instance.new("TextButton",m)b3.Size=UDim2.new(0,80,0,35)b3.Position=UDim2.new(0,210,0,50)b3.Text="Tab3"b3.BackgroundColor3=Color3.fromRGB(70,70,100)b3.TextColor3=Color3.fromRGB(255,255,255)Instance.new("UICorner",b3).CornerRadius=UDim.new(0,6)b3.MouseButton1Click:Connect(loadTab3)
end

local function showKeyBox()
    if LocalPlayer.PlayerGui:FindFirstChild("KeyGui")then return end
    local g=Instance.new("ScreenGui",LocalPlayer.PlayerGui)g.Name="KeyGui"
    local f=Instance.new("Frame",g)f.Size=UDim2.new(0,320,0,80)f.Position=UDim2.new(0.5,-160,0.5,-40)f.BackgroundColor3=Color3.fromRGB(50,50,50)Instance.new("UICorner",f).CornerRadius=UDim.new(0,12)RainbowBorder(f)
    local b=Instance.new("TextBox",f)b.Size=UDim2.new(0,300,0,40)b.Position=UDim2.new(0.5,-150,0.5,-20)b.PlaceholderText="Enter your key"b.TextScaled=true b.TextColor3=Color3.fromRGB(0,0,0)b.BackgroundColor3=Color3.fromRGB(200,200,200)Instance.new("UICorner",b).CornerRadius=UDim.new(0,12)
    local sb=Instance.new("TextButton",f)sb.Size=UDim2.new(0,150,0,30)sb.Position=UDim2.new(0.5,-75,1,-35)sb.Text="Submit"sb.TextColor3=Color3.fromRGB(255,255,255)sb.BackgroundColor3=Color3.fromRGB(0,200,0)sb.TextScaled=true Instance.new("UICorner",sb).CornerRadius=UDim.new(0,12)
    sb.MouseButton1Click:Connect(function()local k=b.Text if allowedKeys[k]and allowedKeys[k]>0 then allowedKeys[k]=allowedKeys[k]-1 g:Destroy()loadMainGui()else b.Text=""b.PlaceholderText="Invalid key"b.TextColor3=Color3.fromRGB(200,0,0)end end)
end

runMarquee()
showKeyBox()

