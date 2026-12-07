local TS = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local Players = game:GetService("Players")
local lp = Players.LocalPlayer
local PlayerGui = lp:WaitForChild("PlayerGui")

local W, H = 480, 300
local LW = 210
local HDR = 48
local ICON = "rbxthumb://type=Asset&id=118232139384203&w=420&h=420"

local GAMES = {
	{
		name="Murderers VS Sheriffs",
		placeId=135856908115931,
		imgUrl="https://tr.rbxcdn.com/180DAY-e3ec01625d4eb72943a414fbfc6a4f02/512/512/Image/Png/noFilter",
		url="https://raw.githubusercontent.com/nexvyrr/SheriffsvsAsesinos-/refs/heads/main/7dui",
		status="online"
	},
	{
		name="Latam Duels",
		placeId=129714054840627,
		imgUrl="https://tr.rbxcdn.com/180DAY-a5f511c42821d81a02da202227cae30d/512/512/Image/Png/noFilter",
		url="https://raw.githubusercontent.com/nexvyrr/DuelosLatam/refs/heads/main/7dui",
		status="online"
	},
	{
		name="Murder Mystery 2",
		placeId=142823291,
		imgUrl="https://tr.rbxcdn.com/180DAY-3ac5af325970a745b0156a5358174169/512/512/Image/Png/noFilter",
		url="https://raw.githubusercontent.com/nexvyrr/MurderMystery2/refs/heads/main/7dui",
		status="online"
	},
	{
		name="Survive the Killer",
		placeId=4580204640,
		imgUrl="https://tr.rbxcdn.com/180DAY-3f91dbbc393171f854357f4f83206009/512/512/Image/Png/noFilter",
		url="https://pastebin.com/raw/7DjJPifd",
		status="online"
	},
	{
		name="Violence District",
		placeId=93978595733734,
		imgUrl="https://tr.rbxcdn.com/180DAY-09da8a9c4c14139a7c5af5890a36787e/512/512/Image/Png/noFilter",
		url="https://pastebin.com/raw/pDKsNurT",
		status="maintenance"
	},
	{
		name="Break and Steal an Egg",
		placeId=114326934417838,
		imgUrl="https://tr.rbxcdn.com/180DAY-db038aa88243009433fe6bccd9411dce/512/512/Image/Png/noFilter",
		url="https://raw.githubusercontent.com/nexvyrr/StealAegg/refs/heads/main/7dui",
		status="maintenance"
	},
}

local SC = {
	online      = Color3.fromRGB(0, 215, 90),
	maintenance = Color3.fromRGB(255, 190, 0),
	offline     = Color3.fromRGB(255, 55, 55),
}

local BG   = Color3.fromRGB(7, 7, 11)
local BG2  = Color3.fromRGB(13, 13, 20)
local BG3  = Color3.fromRGB(20, 20, 30)
local BG4  = Color3.fromRGB(28, 28, 42)
local BLUE = Color3.fromRGB(50, 120, 255)
local WHITE= Color3.fromRGB(210, 218, 232)
local DIM  = Color3.fromRGB(90, 94, 115)
local FONT = Enum.Font.GothamBold

local curPlace  = game.PlaceId
local selGame   = nil
local thumbCache = {}

local function new(cls, props)
	local o = Instance.new(cls)
	for k,v in pairs(props) do o[k]=v end
	return o
end

local function rnd(p, r)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, r)
	c.Parent = p
end

local function tw(o, ti, pr)
	TS:Create(o, ti, pr):Play()
end

local function metalGrad(parent, rotation)
	return new("UIGradient", {
		Parent = parent,
		Rotation = rotation or 90,
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0,   Color3.fromRGB(140, 148, 170)),
			ColorSequenceKeypoint.new(0.3, Color3.fromRGB(220, 228, 245)),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
			ColorSequenceKeypoint.new(0.7, Color3.fromRGB(200, 210, 232)),
			ColorSequenceKeypoint.new(1,   Color3.fromRGB(120, 130, 155)),
		}),
	})
end

local function loadThumb(placeId, imgUrl, cb)
	task.spawn(function()
		local path = "OpenHub_thumb_" .. tostring(placeId) .. ".png"
		local ok, asset = pcall(function()
			if not isfile(path) then
				local data = game:HttpGet(imgUrl)
				writefile(path, data)
			end
			return getcustomasset(path)
		end)
		if ok and asset then
			cb(asset)
		else
			cb(imgUrl)
		end
	end)
end

local bgPath  = "OpenHubBG.jpg"
local bgAsset = nil
pcall(function()
	if not isfile(bgPath) then
		writefile(bgPath, game:HttpGet("https://raw.githubusercontent.com/Styx-ui/Openhub/refs/heads/main/Openhub.jpg", true))
	end
	bgAsset = getcustomasset(bgPath)
end)

local gui = new("ScreenGui", {
	Name="OpenHub", Parent=PlayerGui,
	ResetOnSpawn=false, ZIndexBehavior=Enum.ZIndexBehavior.Sibling,
})

local host = new("Frame", {
	Parent=gui,
	Size=UDim2.new(0,W,0,H),
	Position=UDim2.new(0.5,-W/2,0.5,-H/2),
	BackgroundColor3=BG,
	BorderSizePixel=0,
	ClipsDescendants=true,
})
rnd(host, 28)

if bgAsset then
	local bg = new("ImageLabel", {
		Parent=host, ZIndex=0,
		Size=UDim2.fromScale(1,1),
		BackgroundTransparency=1,
		Image=bgAsset,
		ScaleType=Enum.ScaleType.Crop,
		ImageTransparency=0.82,
	})
	rnd(bg, 28)
end

local ui = new("Frame", {
	Parent=host, ZIndex=2,
	Size=UDim2.fromScale(1,1),
	BackgroundTransparency=1,
	ClipsDescendants=true,
})

local hdr = new("Frame", {
	Parent=ui, ZIndex=3,
	Size=UDim2.new(1,0,0,HDR),
	BackgroundColor3=BG,
	BackgroundTransparency=0.05,
	BorderSizePixel=0,
})
rnd(hdr, 28)

new("ImageLabel", {
	Parent=hdr, ZIndex=5,
	Size=UDim2.new(0,28,0,28),
	Position=UDim2.new(0,14,0.5,-14),
	BackgroundTransparency=1,
	Image=ICON,
})

local titleLbl = new("TextLabel", {
	Parent=hdr, ZIndex=4,
	Size=UDim2.new(1,-100,1,0),
	Position=UDim2.new(0,50,0,0),
	BackgroundTransparency=1,
	Text="OPEN HUB",
	TextColor3=WHITE,
	TextXAlignment=Enum.TextXAlignment.Left,
	Font=FONT,
	TextSize=16,
})
metalGrad(titleLbl, 90)

local closeBtn = new("TextButton", {
	Parent=hdr, ZIndex=4,
	Size=UDim2.new(0,24,0,24),
	Position=UDim2.new(1,-36,0.5,-12),
	BackgroundColor3=Color3.fromRGB(0,0,0),
	BackgroundTransparency=0,
	Text="X",
	TextColor3=WHITE,
	Font=Enum.Font.GothamBold,
	TextSize=13,
	BorderSizePixel=0,
	AutoButtonColor=false,
})
	rnd(closeBtn, 12)
new("UIStroke", {Parent=closeBtn, Color=Color3.fromRGB(205,210,220), Thickness=1.15, Transparency=0.08})

local teamBtn = new("ImageButton", {
	Parent=hdr, ZIndex=5,
	Size=UDim2.new(0,24,0,24),
	Position=UDim2.new(1,-72,0.5,-12),
	BackgroundColor3=Color3.fromRGB(0,0,0),
	BackgroundTransparency=0,
	Image="",
	BorderSizePixel=0,
	AutoButtonColor=false,
})
rnd(teamBtn, 12)
new("UIStroke", {Parent=teamBtn, Color=Color3.fromRGB(105,110,128), Thickness=1.25, Transparency=0.08})
new("ImageLabel", {
	Parent=teamBtn, ZIndex=6,
	Size=UDim2.new(0,14,0,14),
	Position=UDim2.new(0.5,-7,0.5,-7),
	BackgroundTransparency=1,
	Image="rbxassetid://136485052187963",
	ImageColor3=WHITE,
	ScaleType=Enum.ScaleType.Fit,
})

local teamOverlay = new("Frame", {
	Parent=host, ZIndex=10,
	Size=UDim2.fromScale(1,1),
	Position=UDim2.fromScale(0,0),
	BackgroundColor3=Color3.fromRGB(0,0,0),
	BackgroundTransparency=0,
	BorderSizePixel=0,
	Visible=false,
	ClipsDescendants=true,
})
rnd(teamOverlay, 28)

local teamBackground = new("ImageLabel", {
	Parent=teamOverlay, ZIndex=11,
	Size=UDim2.fromScale(1,1),
	Position=UDim2.fromScale(0,0),
	BackgroundTransparency=1,
	Image=bgAsset or "",
	ImageTransparency=1,
	ScaleType=Enum.ScaleType.Crop,
})
rnd(teamBackground, 28)

local teamTitle = new("TextLabel", {
	Parent=teamOverlay, ZIndex=12,
	Size=UDim2.new(1,-94,0,28),
	Position=UDim2.new(0,42,0,12),
	BackgroundTransparency=1,
	Text="DEVELOPERS",
	TextColor3=WHITE,
	TextTransparency=1,
	TextXAlignment=Enum.TextXAlignment.Left,
	Font=FONT,
	TextSize=17,
})
metalGrad(teamTitle, 90)
local teamTitleIcon = new("ImageLabel", {
	Parent=teamOverlay, ZIndex=12,
	Size=UDim2.new(0,18,0,18),
	Position=UDim2.new(0,18,0,17),
	BackgroundTransparency=1,
	Image="rbxassetid://83545120140895",
	ImageColor3=WHITE,
	ImageTransparency=1,
	ScaleType=Enum.ScaleType.Fit,
})

local teamClose = new("TextButton", {
	Parent=teamOverlay, ZIndex=13,
	Size=UDim2.new(0,30,0,30),
	Position=UDim2.new(1,-42,0,10),
	BackgroundColor3=BG3,
	BackgroundTransparency=1,
	Text="×",
	TextColor3=WHITE,
	TextTransparency=1,
	Font=FONT,
	TextSize=16,
	BorderSizePixel=0,
	AutoButtonColor=false,
})
rnd(teamClose, 15)

local discordUrl = "https://discord.gg/m2NNYPd5G"
local discordBtn = new("TextButton", {
	Parent=teamOverlay, ZIndex=12,
	Size=UDim2.new(0,176,0,36),
	Position=UDim2.new(0.5,-182,1,-46),
	BackgroundColor3=Color3.fromRGB(35,105,235),
	BackgroundTransparency=0,
	Text="",
	BorderSizePixel=0,
	AutoButtonColor=false,
})
rnd(discordBtn, 13)
new("UIGradient", {
	Parent=discordBtn,
	Rotation=0,
	Color=ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(35,91,210)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(48,128,255)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(28,83,205)),
	}),
})
new("UIStroke", {Parent=discordBtn, Color=Color3.fromRGB(115,170,255), Thickness=1, Transparency=0.18})
local discordIcon = new("ImageLabel", {
	Parent=discordBtn, ZIndex=13,
	Size=UDim2.new(0,24,0,24),
	Position=UDim2.new(0,10,0.5,-12),
	BackgroundTransparency=1,
	Image="rbxassetid://135213496660537",
	ImageColor3=WHITE,
	ScaleType=Enum.ScaleType.Fit,
})
rnd(discordIcon, 7)
new("TextLabel", {
	Parent=discordBtn, ZIndex=13,
	Size=UDim2.new(1,-48,1,0),
	Position=UDim2.new(0,40,0,0),
	BackgroundTransparency=1,
	Text="copy discord",
	TextColor3=WHITE,
	TextXAlignment=Enum.TextXAlignment.Left,
	Font=FONT,
	TextSize=11,
})

local tiktokBtn = new("TextButton", {
	Parent=teamOverlay, ZIndex=12,
	Size=UDim2.new(0,176,0,36),
	Position=UDim2.new(0.5,6,1,-46),
	BackgroundColor3=Color3.fromRGB(10,10,13),
	BackgroundTransparency=0,
	Text="",
	BorderSizePixel=0,
	AutoButtonColor=false,
})
rnd(tiktokBtn, 13)
new("UIGradient", {
	Parent=tiktokBtn,
	Rotation=0,
	Color=ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(7,7,10)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(24,25,32)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(8,8,12)),
	}),
})
new("UIStroke", {Parent=tiktokBtn, Color=Color3.fromRGB(90,96,112), Thickness=1, Transparency=0.2})
local tiktokIcon = new("ImageLabel", {
	Parent=tiktokBtn, ZIndex=13,
	Size=UDim2.new(0,24,0,24),
	Position=UDim2.new(0,10,0.5,-12),
	BackgroundTransparency=1,
	Image="rbxassetid://137014429261024",
	ImageColor3=WHITE,
	ScaleType=Enum.ScaleType.Fit,
})
rnd(tiktokIcon, 7)
new("TextLabel", {
	Parent=tiktokBtn, ZIndex=13,
	Size=UDim2.new(1,-48,1,0),
	Position=UDim2.new(0,40,0,0),
	BackgroundTransparency=1,
	Text="copy tiktok",
	TextColor3=WHITE,
	TextXAlignment=Enum.TextXAlignment.Left,
	Font=FONT,
	TextSize=11,
})

local function makeDevCard(name, role, imageUrl, order)
	local card = new("Frame", {
		Parent=teamOverlay, ZIndex=12,
		Size=UDim2.new(1,-32,0,88),
		Position=UDim2.new(0,16,0,58+(order-1)*100+18),
		BackgroundColor3=BG2,
		BackgroundTransparency=1,
		BorderSizePixel=0,
	})
	rnd(card, 18)
	local avatar = new("ImageLabel", {
		Parent=card, ZIndex=13,
		Size=UDim2.new(0,58,0,58),
		Position=UDim2.new(0,14,0.5,-29),
		BackgroundColor3=Color3.fromRGB(0,0,0),
		BackgroundTransparency=1,
		Image=imageUrl,
		ImageTransparency=1,
		ScaleType=Enum.ScaleType.Crop,
	})
	rnd(avatar, 29)
	task.spawn(function()
		local assetPath = "OpenHub_dev_" .. name .. (name == "Jos1k" and "_updated.jpg" or ".png")
		local ok, asset = pcall(function()
			if not isfile(assetPath) then
				writefile(assetPath, game:HttpGet(imageUrl, true))
			end
			return getcustomasset(assetPath)
		end)
		if ok and asset and avatar.Parent then
			avatar.Image = asset
		end
	end)
	local avatarStroke = new("UIStroke", {Parent=avatar, Color=Color3.fromRGB(0,0,0), Thickness=1, Transparency=0})
	local nameLabel = new("TextLabel", {
		Parent=card, ZIndex=13,
		Size=UDim2.new(1,-112,0,25),
		Position=UDim2.new(0,86,0,20),
		BackgroundTransparency=1,
		Text=name,
		TextColor3=WHITE,
		TextTransparency=1,
		TextXAlignment=Enum.TextXAlignment.Left,
		Font=FONT,
		TextSize=16,
	})
	metalGrad(nameLabel, 90)
	local hammer = new("ImageLabel", {
		Parent=card, ZIndex=13,
		Size=UDim2.new(0,18,0,18),
		Position=UDim2.new(0,86,0,52),
		BackgroundTransparency=1,
		Image="rbxassetid://83545120140895",
		ImageColor3=BLUE,
		ImageTransparency=1,
		ScaleType=Enum.ScaleType.Fit,
	})
	local roleLabel = new("TextLabel", {
		Parent=card, ZIndex=13,
		Size=UDim2.new(1,-132,0,20),
		Position=UDim2.new(0,110,0,51),
		BackgroundTransparency=1,
		Text=role,
		TextColor3=DIM,
		TextTransparency=1,
		TextXAlignment=Enum.TextXAlignment.Left,
		Font=Enum.Font.GothamMedium,
		TextSize=11,
	})
	return {card=card, avatar=avatar, stroke=avatarStroke, name=nameLabel, hammer=hammer, role=roleLabel}
end

local devCards = {
	makeDevCard("Nexvyr", "Founder OpenHub.", "https://raw.githubusercontent.com/Styx-ui/Openhub/refs/heads/main/Nex.png", 1),
	makeDevCard("Jos1k", "Developer.", "https://raw.githubusercontent.com/Styx-ui/Openhub/refs/heads/main/Jos1k.jpg", 2),
}

local teamOpen = false
local function showTeam()
	if teamOpen then return end
	teamOpen = true
	teamOverlay.Visible = true
	teamOverlay.BackgroundTransparency = 0
	teamBackground.ImageTransparency = 1
	teamTitle.TextTransparency = 1
	teamTitleIcon.ImageTransparency = 1
	teamClose.BackgroundTransparency = 1
	teamClose.TextTransparency = 1
	tw(teamBackground, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {ImageTransparency=0.38})
	tw(teamTitle, TweenInfo.new(0.25), {TextTransparency=0})
	tw(teamTitleIcon, TweenInfo.new(0.25), {ImageTransparency=0})
	tw(teamClose, TweenInfo.new(0.25), {BackgroundTransparency=0, TextTransparency=0})
	for i, card in ipairs(devCards) do
		card.card.Position=UDim2.new(0,16,0,58+(i-1)*100+18)
		card.card.BackgroundTransparency=1
		card.avatar.ImageTransparency=1
		card.stroke.Transparency=1
		card.name.TextTransparency=1
		card.hammer.ImageTransparency=1
		card.role.TextTransparency=1
		task.delay(0.12*i, function()
			if not teamOpen then return end
			tw(card.card, TweenInfo.new(0.32, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Position=UDim2.new(0,16,0,58+(i-1)*100), BackgroundTransparency=0.12})
			tw(card.avatar, TweenInfo.new(0.28), {ImageTransparency=0, BackgroundTransparency=0})
			tw(card.stroke, TweenInfo.new(0.28), {Transparency=0})
			tw(card.name, TweenInfo.new(0.28), {TextTransparency=0})
			tw(card.hammer, TweenInfo.new(0.28), {ImageTransparency=0})
			tw(card.role, TweenInfo.new(0.28), {TextTransparency=0})
		end)
	end
end

local function hideTeam()
	if not teamOpen then return end
	teamOpen = false
	tw(teamBackground, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {ImageTransparency=1})
	task.delay(0.21, function()
		if not teamOpen then teamOverlay.Visible=false end
	end)
end

teamBtn.MouseButton1Click:Connect(showTeam)
teamClose.MouseButton1Click:Connect(hideTeam)

closeBtn.MouseEnter:Connect(function()
	tw(closeBtn, TweenInfo.new(0.1), {BackgroundColor3=BG4, TextColor3=WHITE})
end)
closeBtn.MouseLeave:Connect(function()
	tw(closeBtn, TweenInfo.new(0.1), {BackgroundColor3=Color3.fromRGB(0,0,0), TextColor3=WHITE})
end)
discordBtn.MouseButton1Click:Connect(function()
	if type(setclipboard) == "function" then
		pcall(setclipboard, discordUrl)
	end
end)
tiktokBtn.MouseButton1Click:Connect(function()
	if type(setclipboard) == "function" then
		pcall(setclipboard, "nexvyy_")
	end
end)
closeBtn.MouseButton1Click:Connect(function()
	tw(host, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
		Size=UDim2.new(0,W,0,0),
		Position=UDim2.new(0.5,-W/2,0.5,0),
	})
	task.delay(0.21, function() gui:Destroy() end)
end)

local dragging = false
local dragStart, startPos

hdr.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = host.Position
	end
end)

hdr.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = false
	end
end)

UIS.InputChanged:Connect(function(input)
	if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
		local delta = input.Position - dragStart
		host.Position = UDim2.new(
			startPos.X.Scale, startPos.X.Offset + delta.X,
			startPos.Y.Scale, startPos.Y.Offset + delta.Y
		)
	end
end)

local leftClip = new("Frame", {
	Parent=ui, ZIndex=3,
	Size=UDim2.new(0,LW-6,1,-HDR-18),
	Position=UDim2.new(0,6,0,HDR+4),
	BackgroundTransparency=1,
	BorderSizePixel=0,
	ClipsDescendants=true,
})
rnd(leftClip, 14)

local leftPanel = new("ScrollingFrame", {
	Parent=leftClip, ZIndex=3,
	Size=UDim2.fromScale(1,1),
	BackgroundTransparency=1,
	BorderSizePixel=0,
	ScrollBarThickness=3,
	ScrollBarImageColor3=BLUE,
	CanvasSize=UDim2.new(0,0,0,0),
	AutomaticCanvasSize=Enum.AutomaticSize.Y,
	ClipsDescendants=true,
})
new("UIListLayout", {Parent=leftPanel, SortOrder=Enum.SortOrder.LayoutOrder, Padding=UDim.new(0,6)})
new("UIPadding", {
	Parent=leftPanel,
	PaddingTop=UDim.new(0,4), PaddingBottom=UDim.new(0,14),
	PaddingLeft=UDim.new(0,4), PaddingRight=UDim.new(0,6),
})

local RW = W - LW
local rightPanel = new("Frame", {
	Parent=ui, ZIndex=3,
	Size=UDim2.new(0,RW-10,1,-HDR-18),
	Position=UDim2.new(0,LW+4,0,HDR+4),
	BackgroundTransparency=1,
	BorderSizePixel=0,
	ClipsDescendants=true,
})

local thumbH = H - HDR - 100

local rightThumb = new("ImageLabel", {
	Parent=rightPanel, ZIndex=4,
	Size=UDim2.new(1,-8,0,thumbH-6),
	Position=UDim2.new(0,4,0,4),
	BackgroundColor3=BG2,
	BackgroundTransparency=0.25,
	Image="",
	ScaleType=Enum.ScaleType.Crop,
	ClipsDescendants=true,
})
rnd(rightThumb, 16)

new("UIGradient", {
	Parent=rightThumb,
	Rotation=270,
	Transparency=NumberSequence.new({
		NumberSequenceKeypoint.new(0,0),
		NumberSequenceKeypoint.new(0.55,0),
		NumberSequenceKeypoint.new(1,1),
	}),
})

local infoArea = new("Frame", {
	Parent=rightPanel, ZIndex=4,
	Size=UDim2.new(1,0,0,82),
	Position=UDim2.new(0,0,1,-82),
	BackgroundColor3=BG,
	BackgroundTransparency=0,
	BorderSizePixel=0,
})

local rightName = new("TextLabel", {
	Parent=infoArea, ZIndex=5,
	Size=UDim2.new(1,-16,0,20),
	Position=UDim2.new(0,8,0,6),
	BackgroundTransparency=1,
	Text="Select a game",
	TextColor3=WHITE,
	TextXAlignment=Enum.TextXAlignment.Left,
	Font=FONT,
	TextSize=13,
	TextTruncate=Enum.TextTruncate.AtEnd,
})
metalGrad(rightName, 90)

local rightTag = new("TextLabel", {
	Parent=infoArea, ZIndex=5,
	Size=UDim2.new(1,-16,0,13),
	Position=UDim2.new(0,8,0,28),
	BackgroundTransparency=1,
	Text="READY",
	TextColor3=BLUE,
	TextXAlignment=Enum.TextXAlignment.Left,
	Font=Enum.Font.GothamMedium,
	TextSize=9,
})

local runBtn = new("TextButton", {
	Parent=infoArea, ZIndex=5,
	Size=UDim2.new(1,-16,0,32),
	Position=UDim2.new(0,8,1,-40),
	BackgroundColor3=BG3,
	BackgroundTransparency=0,
	Text="RUN SCRIPT  ›",
	TextColor3=WHITE,
	Font=FONT,
	TextSize=12,
	BorderSizePixel=0,
	AutoButtonColor=false,
})
rnd(runBtn, 16)
metalGrad(runBtn, 90)

local runColorGrad = new("UIGradient", {
	Parent=runBtn,
	Color=ColorSequence.new({
		ColorSequenceKeypoint.new(0,   Color3.fromRGB(0,0,0)),
		ColorSequenceKeypoint.new(0.36,Color3.fromRGB(10,40,120)),
		ColorSequenceKeypoint.new(0.47,Color3.fromRGB(70,145,255)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(180,210,255)),
		ColorSequenceKeypoint.new(0.53,Color3.fromRGB(55,130,255)),
		ColorSequenceKeypoint.new(0.68,Color3.fromRGB(8,32,110)),
		ColorSequenceKeypoint.new(1,   Color3.fromRGB(0,0,0)),
	}),
	Offset=Vector2.new(-1,0),
})
tw(runColorGrad, TweenInfo.new(3.4,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut,-1), {Offset=Vector2.new(1,0)})

runBtn.MouseEnter:Connect(function()
	tw(runBtn, TweenInfo.new(0.1), {BackgroundColor3=BG4})
end)
runBtn.MouseLeave:Connect(function()
	tw(runBtn, TweenInfo.new(0.1), {BackgroundColor3=BG3})
end)

local notif = new("Frame", {
	Parent=gui, ZIndex=20,
	Size=UDim2.new(0,260,0,52),
	Position=UDim2.new(0.5,-130,1,16),
	BackgroundColor3=BG,
	BackgroundTransparency=0,
	BorderSizePixel=0,
})
rnd(notif, 18)

local notifAccent = new("Frame", {
	Parent=notif, ZIndex=21,
	Size=UDim2.new(0,3,1,-14),
	Position=UDim2.new(0,10,0,7),
	BackgroundColor3=BLUE,
	BorderSizePixel=0,
})
rnd(notifAccent, 3)

local notifTitle = new("TextLabel", {
	Parent=notif, ZIndex=21,
	Size=UDim2.new(1,-28,0,18),
	Position=UDim2.new(0,22,0,7),
	BackgroundTransparency=1,
	Text="Wrong Game",
	TextColor3=WHITE,
	TextXAlignment=Enum.TextXAlignment.Left,
	Font=FONT,
	TextSize=11,
})
local notifTitleGrad = metalGrad(notifTitle, 90)
local notifMetalColor = notifTitleGrad.Color

local notifSub = new("TextLabel", {
	Parent=notif, ZIndex=21,
	Size=UDim2.new(1,-28,0,15),
	Position=UDim2.new(0,22,0,27),
	BackgroundTransparency=1,
	Text="Join the correct game first.",
	TextColor3=DIM,
	TextXAlignment=Enum.TextXAlignment.Left,
	Font=Enum.Font.Gotham,
	TextSize=9,
})

local notifLive = false
local notifToken = 0
local function presentNotif(title, sub, accentColor, titleColor, duration)
	notifToken = notifToken + 1
	local token = notifToken
	notifLive = true
	notifTitle.Text = title
	notifSub.Text = sub
	notifTitle.TextColor3 = WHITE
	notifTitleGrad.Color = titleColor and ColorSequence.new(titleColor) or notifMetalColor
	notifAccent.BackgroundColor3 = accentColor
	tw(notif, TweenInfo.new(0.3,Enum.EasingStyle.Back,Enum.EasingDirection.Out), {
		Position=UDim2.new(0.5,-130,1,-68),
	})
	if duration and duration > 0 then
		task.delay(duration, function()
			if token ~= notifToken then return end
			tw(notif, TweenInfo.new(0.22,Enum.EasingStyle.Quad,Enum.EasingDirection.In), {
				Position=UDim2.new(0.5,-130,1,16),
			})
			task.delay(0.23, function()
				if token == notifToken then notifLive = false end
			end)
		end)
	end
end

local function showNotif(title, sub, warn)
	if notifLive then return end
	presentNotif(title, sub, warn and Color3.fromRGB(255,190,0) or BLUE, nil, 3)
end

local function selectGame(gd)
	selGame = gd
	rightName.Text = gd.name
	if curPlace == gd.placeId then
		rightTag.Text       = "PLAYING HERE  ✓"
		rightTag.TextColor3  = SC.online
	elseif gd.status == "maintenance" then
		rightTag.Text       = "MAINTENANCE"
		rightTag.TextColor3  = SC.maintenance
	else
		rightTag.Text       = "READY"
		rightTag.TextColor3  = BLUE
	end
	rightThumb.Image = thumbCache[gd.placeId] or ""
end

local gameRows = {}

for i, gd in ipairs(GAMES) do
	local row = new("TextButton", {
		Parent=leftPanel, ZIndex=4,
		Size=UDim2.new(1,0,0,48),
		BackgroundColor3=BG2,
		BackgroundTransparency=0,
		Text="",
		BorderSizePixel=0,
		LayoutOrder=i,
		AutoButtonColor=false,
	})
	rnd(row, 14)

	local dot = new("Frame", {
		Parent=row, ZIndex=6,
		Size=UDim2.new(0,7,0,7),
		Position=UDim2.new(0,9,0.5,-3.5),
		BackgroundColor3=SC[gd.status] or SC.online,
		BorderSizePixel=0,
	})
	rnd(dot, 4)

	local thumb = new("ImageLabel", {
		Parent=row, ZIndex=5,
		Size=UDim2.new(0,32,0,32),
		Position=UDim2.new(0,22,0.5,-16),
		BackgroundColor3=BG3,
		BackgroundTransparency=0,
		Image="",
		ScaleType=Enum.ScaleType.Crop,
	})
	rnd(thumb, 10)

	loadThumb(gd.placeId, gd.imgUrl, function(asset)
		thumbCache[gd.placeId] = asset
		thumb.Image = asset
		if selGame and selGame.placeId == gd.placeId then
			rightThumb.Image = asset
		end
	end)

	local nameLbl = new("TextLabel", {
		Parent=row, ZIndex=5,
		Size=UDim2.new(1,-70,0,17),
		Position=UDim2.new(0,60,0,8),
		BackgroundTransparency=1,
		Text=gd.name,
		TextColor3=WHITE,
		TextXAlignment=Enum.TextXAlignment.Left,
		Font=FONT,
		TextSize=11,
		TextTruncate=Enum.TextTruncate.AtEnd,
	})
	metalGrad(nameLbl, 90)

	new("TextLabel", {
		Parent=row, ZIndex=5,
		Size=UDim2.new(1,-70,0,12),
		Position=UDim2.new(0,60,0,26),
		BackgroundTransparency=1,
		Text=gd.status=="maintenance" and "MAINTENANCE" or "READY",
		TextColor3=gd.status=="maintenance" and SC.maintenance or DIM,
		TextXAlignment=Enum.TextXAlignment.Left,
		Font=Enum.Font.Gotham,
		TextSize=9,
	})

	new("TextLabel", {
		Parent=row, ZIndex=5,
		Size=UDim2.new(0,14,1,0),
		Position=UDim2.new(1,-18,0,0),
		BackgroundTransparency=1,
		Text="›",
		TextColor3=DIM,
		Font=FONT,
		TextSize=14,
	})

	gameRows[i] = {row=row, thumb=thumb}

	row.MouseEnter:Connect(function()
		if not (selGame and selGame.placeId == gd.placeId) then
			tw(row, TweenInfo.new(0.1), {BackgroundColor3=BG3})
		end
	end)
	row.MouseLeave:Connect(function()
		if not (selGame and selGame.placeId == gd.placeId) then
			tw(row, TweenInfo.new(0.1), {BackgroundColor3=BG2})
		end
	end)
	row.MouseButton1Click:Connect(function()
		for _, gr in ipairs(gameRows) do
			tw(gr.row, TweenInfo.new(0.1), {BackgroundColor3=BG2})
		end
		tw(row, TweenInfo.new(0.1), {BackgroundColor3=BG4})
		selectGame(gd)
	end)
end

runBtn.MouseButton1Click:Connect(function()
	if not selGame then
		showNotif("No Game Selected", "Pick a game from the list first.", false)
		return
	end
	if selGame.status == "maintenance" then
		showNotif("Under Maintenance", selGame.name.." is currently unavailable.", true)
		return
	end
	if curPlace ~= selGame.placeId then
		showNotif("Wrong Game", "Join \""..selGame.name.."\" first.", false)
		return
	end
	local gameData = selGame
	presentNotif("Loading", "Loading "..gameData.name.."...", BLUE, BLUE, 0)
	tw(host, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
		Size=UDim2.new(0,W,0,0),
		Position=UDim2.new(0.5,-W/2,0.5,0),
	})
	task.delay(0.21, function()
		if host.Parent then host:Destroy() end
	end)
	task.spawn(function()
		local loaded = pcall(function()
			local source = game:HttpGet(gameData.url)
			local scriptFunction, compileError = loadstring(source)
			if not scriptFunction then
				error(compileError or "Script compilation failed")
			end
			scriptFunction()
		end)
		if loaded then
			presentNotif("Ready", "Script loaded successfully.", SC.online, SC.online, 2.5)
			task.delay(2.8, function()
				if gui.Parent then gui:Destroy() end
			end)
		else
			presentNotif("Load Failed", "The script could not be loaded.", SC.offline, SC.offline, 3)
			task.delay(3.3, function()
				if gui.Parent then gui:Destroy() end
			end)
		end
	end)
end)

for i, gd in ipairs(GAMES) do
	if curPlace == gd.placeId then
		selectGame(gd)
		tw(gameRows[i].row, TweenInfo.new(0.1), {BackgroundColor3=BG4})
		break
	end
end

host.Size     = UDim2.new(0,W,0,0)
host.Position = UDim2.new(0.5,-W/2,0.5,0)
tw(host, TweenInfo.new(0.36,Enum.EasingStyle.Back,Enum.EasingDirection.Out), {
	Size=UDim2.new(0,W,0,H),
	Position=UDim2.new(0.5,-W/2,0.5,-H/2),
})
