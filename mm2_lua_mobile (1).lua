local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")

local INTER = "rbxassetid://12187365364"

local COMET_ID = "rbxassetid://122212432133342"
local LOGO_IMAGE = COMET_ID
local LOGO_ASPECT = 1459 / 1078

local Vec2, Dim2 = Vector2.new, UDim2.new
local Offset = UDim2.fromOffset
local RGB = Color3.fromRGB
local floor, round = math.floor, math.round
local FULL = 99

local Metrics = {
	Pad = 10,
	Gap = 6,
	SectionGap = 10,
	Radius = 4,
	SmallRadius = 3,
	CardRadius = 6,
	PillRadius = 7,
	PopupRadius = 7,
	FloatRadius = 8,
	WindowRadius = 9,
	WindowW = 586,
	WindowH = 466,
	MinWindowW = 520,
	MinWindowH = 380,
	SidebarW = 141,
	ContentX = 142,
	ColumnW = 207,
	TabW = 121,
	TabH = 28,
	TabPitch = 32,
	CategoryToTab = 25,
	TabToCategory = 25,
	FirstCategory = 56,
	SearchH = 28,
	Row = 16,
	HeaderH = 24,
	HeaderDescH = 40,
	DividerH = 9,
	SliderH = 33,
	DropdownH = 47,
	InputH = 26,
	ButtonH = 28,
	ListRowH = 24,
	ToggleW = 28,
	ToggleH = 16,
	ToggleKnob = 10,
	Knob = 11,
	PickerKnob = 8,
	TrackH = 9,
	TrackY = 24,
	TrackInset = 5,
	SidebarTop = 44,
	SidebarReserve = 44,
	FooterH = 22,
	ChipH = 16,
	ValueChipH = 17,
	Swatch = 14,
	ChipGap = 2,
}

local TouchOnly = UserInputService.TouchEnabled and not UserInputService.MouseEnabled
if TouchOnly then
	Metrics.Knob = 14
	Metrics.PickerKnob = 12
	Metrics.MinWindowW = 440
	Metrics.MinWindowH = 260
end

local WHITE, BLACK = Color3.new(1, 1, 1), Color3.new(0, 0, 0)

local function darkTheme(bg, accent, gradient, text)
	text = text or WHITE:Lerp(accent, 0.06)
	return {
		Background = bg,
		Tab = bg:Lerp(accent, 0.045),
		Outline = bg:Lerp(accent, 0.26),
		Inline = bg:Lerp(accent, 0.075),
		Text = text,
		InactiveText = text:Lerp(bg, 0.37),
		Accent = accent,
		Element = bg:Lerp(accent, 0.09),
		Gradient = gradient,
		Shadow = BLACK,
		HoveredElement = bg:Lerp(accent, 0.30),
		Network = gradient,
	}
end

local function lightTheme(bg, accent, gradient, text)
	return {
		Background = bg,
		Tab = bg:Lerp(WHITE, 0.35),
		Outline = bg:Lerp(accent, 0.28):Lerp(BLACK, 0.06),
		Inline = bg:Lerp(WHITE, 0.55),
		Text = text,
		InactiveText = text:Lerp(bg, 0.45),
		Accent = accent,
		Element = bg:Lerp(WHITE, 0.72),
		Gradient = gradient,
		Shadow = BLACK,
		HoveredElement = bg:Lerp(accent, 0.22),
		Network = accent,
	}
end

local Themes = {
	Default = {
		Background = RGB(20, 16, 28),
		Tab = RGB(27, 21, 38),
		Outline = RGB(62, 48, 82),
		Inline = RGB(31, 24, 45),
		Text = RGB(247, 241, 255),
		InactiveText = RGB(163, 149, 186),
		Accent = RGB(184, 139, 255),
		Element = RGB(34, 26, 49),
		Gradient = RGB(203, 179, 255),
		Shadow = RGB(0, 0, 0),
		HoveredElement = RGB(65, 48, 88),
		Network = RGB(255, 255, 255),
	},
	Dark = darkTheme(RGB(6, 6, 6), RGB(236, 236, 236), RGB(255, 255, 255), RGB(255, 255, 255)),
	Light = lightTheme(RGB(228, 228, 238), RGB(110, 86, 230), RGB(205, 198, 240), RGB(28, 26, 38)),
	AMOLED = darkTheme(RGB(0, 0, 0), RGB(120, 170, 255), RGB(170, 205, 255)),
	Winter = darkTheme(RGB(11, 19, 31), RGB(120, 190, 255), RGB(190, 226, 255), RGB(236, 246, 255)),
	Halloween = darkTheme(RGB(17, 11, 20), RGB(255, 125, 30), RGB(255, 170, 80), RGB(255, 240, 225)),
	Midnight = darkTheme(RGB(8, 12, 28), RGB(88, 130, 255), RGB(150, 180, 255)),
	Ocean = darkTheme(RGB(7, 22, 28), RGB(45, 200, 205), RGB(130, 235, 235)),
	Emerald = darkTheme(RGB(8, 22, 16), RGB(52, 211, 130), RGB(140, 240, 185)),
	Toxic = darkTheme(RGB(12, 16, 8), RGB(170, 255, 60), RGB(210, 255, 130)),
	Crimson = darkTheme(RGB(24, 8, 10), RGB(240, 60, 70), RGB(255, 140, 145)),
	Rose = darkTheme(RGB(28, 12, 20), RGB(255, 105, 160), RGB(255, 170, 205)),
	Sunset = darkTheme(RGB(26, 14, 10), RGB(255, 140, 66), RGB(255, 190, 120)),
	Gold = darkTheme(RGB(22, 18, 8), RGB(240, 190, 50), RGB(255, 225, 140)),
	Mocha = darkTheme(RGB(26, 18, 14), RGB(205, 150, 100), RGB(235, 195, 150), RGB(245, 232, 220)),
	Cyberpunk = darkTheme(RGB(12, 8, 26), RGB(255, 40, 170), RGB(0, 235, 255), RGB(240, 240, 255)),
	Nord = darkTheme(RGB(35, 39, 49), RGB(136, 192, 208), RGB(180, 215, 230), RGB(229, 233, 240)),
	Dracula = darkTheme(RGB(30, 31, 41), RGB(189, 147, 249), RGB(255, 150, 210), RGB(248, 248, 242)),
	Slate = darkTheme(RGB(24, 27, 33), RGB(120, 150, 190), RGB(170, 195, 225)),
}
Themes.Obsidian = Themes.Default
local ThemeOrder = {
	"Default", "Dark", "Light", "AMOLED", "Winter", "Halloween", "Midnight", "Ocean", "Emerald", "Toxic",
	"Crimson", "Rose", "Sunset", "Gold", "Mocha", "Cyberpunk", "Nord", "Dracula", "Slate",
}
local Casings = { "Normal", "Lower Case", "Upper Case", "Bold Case" }
local Fonts = {
	Inter = INTER,
	["Builder Sans"] = "rbxasset://fonts/families/BuilderSans.json",
	Roboto = "rbxasset://fonts/families/Roboto.json",
	Montserrat = "rbxasset://fonts/families/Montserrat.json",
	["Source Sans Pro"] = "rbxasset://fonts/families/SourceSansPro.json",
	Ubuntu = "rbxasset://fonts/families/Ubuntu.json",
	Nunito = "rbxasset://fonts/families/Nunito.json",
	Arimo = "rbxasset://fonts/families/Arimo.json",
}
local FontOrder = { "Inter", "Builder Sans", "Roboto", "Montserrat", "Source Sans Pro", "Ubuntu", "Nunito", "Arimo" }

for _, entry in {
	{ "Code", "Code" },
	{ "Roboto Mono", "RobotoMono" },
	{ "Gotham", "Gotham" },
	{ "Arial", "Arial" },
	{ "Highway", "Highway" },
	{ "Oswald", "Oswald" },
	{ "Titillium Web", "TitilliumWeb" },
	{ "Josefin Sans", "JosefinSans" },
	{ "Jura", "Jura" },
	{ "Michroma", "Michroma" },
	{ "Sarpanch", "Sarpanch" },
	{ "Merriweather", "Merriweather" },
	{ "Sci-Fi", "SciFi" },
	{ "Arcade", "Arcade" },
} do
	local ok, family = pcall(function()
		return Font.fromEnum(Enum.Font[entry[2]]).Family
	end)
	if ok and type(family) == "string" and family ~= "" then
		Fonts[entry[1]] = family
		table.insert(FontOrder, entry[1])
	end
end
local WeightOrder = { "Regular", "Medium", "SemiBold", "Bold" }

local Current = table.clone(Themes.Default)
local Casing = "Normal"
local FontFamily = INTER
local BodyWeight = Enum.FontWeight.SemiBold

local Presets = {
	Fast = { W = 42, Z = 1 },
	Knob = { W = 44, Z = 0.86 },
	Follow = { W = 34, Z = 1 },
	Smooth = { W = 26, Z = 1 },
	Soft = { W = 19, Z = 1 },
	Settle = { W = 24, Z = 0.8 },
}

local Active, Tracks, Jobs = {}, {}, {}
local EPS = { number = 0.0015, Color3 = 0.003, UDim2 = 0.4, Vector2 = 0.4 }

local function encode(v)
	local kind = typeof(v)
	if kind == "number" then
		return { v }
	end
	if kind == "Color3" then
		return { v.R, v.G, v.B }
	end
	if kind == "UDim2" then
		return { v.X.Scale, v.X.Offset, v.Y.Scale, v.Y.Offset }
	end
	if kind == "Vector2" then
		return { v.X, v.Y }
	end
	error("cannot animate " .. kind)
end

local function decode(kind, x)
	if kind == "number" then
		return x[1]
	end
	if kind == "Color3" then
		return Color3.new(math.clamp(x[1], 0, 1), math.clamp(x[2], 0, 1), math.clamp(x[3], 0, 1))
	end
	if kind == "UDim2" then
		return Dim2(x[1], round(x[2]), x[3], round(x[4]))
	end
	return Vec2(round(x[1]), round(x[2]))
end

local function untrack(entry)
	entry.Dead = true
	local map = Tracks[entry.Target]
	if map and map[entry.Prop] == entry then
		map[entry.Prop] = nil
		if next(map) == nil then
			Tracks[entry.Target] = nil
		end
	end
end

local function animate(target, prop, goal, preset, opts)
	local map = Tracks[target]
	if not map then
		map = {}
		Tracks[target] = map
	end
	local entry = map[prop]
	if not entry then
		local from = encode(target[prop])
		local vel = {}
		for i = 1, #from do
			vel[i] = 0
		end
		entry = { Target = target, Prop = prop, Kind = typeof(goal), X = from, V = vel }
		map[prop] = entry
		table.insert(Active, entry)
	end
	entry.G, entry.Goal = encode(goal), goal
	entry.P = Presets[preset or "Smooth"]
	entry.Done = opts and opts.Done or nil
	entry.Step = opts and opts.Step or nil
end

local function snap(target, prop, value)
	local map = Tracks[target]
	local entry = map and map[prop]
	if entry then
		untrack(entry)
	end
	target[prop] = value
end

local function place(target, prop, value, animated, preset)
	if animated then
		animate(target, prop, value, preset)
	else
		snap(target, prop, value)
	end
end

local function stepAnimator(dt)
	dt = math.min(dt, 1 / 20)
	local cache = {}
	local i = 1
	while i <= #Active do
		local e = Active[i]
		if e.Dead then
			Active[i] = Active[#Active]
			Active[#Active] = nil
		else
			local c = cache[e.P]
			if not c then
				local w, z = e.P.W, e.P.Z
				local t = dt
				if z >= 1 then
					local k = math.exp(-w * t)
					c = { k * (1 + w * t), k * t, -k * w * w * t, k * (1 - w * t) }
				else
					local wd = w * math.sqrt(1 - z * z)
					local k, co, si = math.exp(-z * w * t), math.cos(wd * t), math.sin(wd * t)
					c = { k * (co + z * w * si / wd), k * si / wd, -k * w * w * si / wd, k * (co - z * w * si / wd) }
				end
				cache[e.P] = c
			end
			local x, v, g = e.X, e.V, e.G
			local eps, settled = EPS[e.Kind], true
			local velEps = eps * e.P.W
			for n = 1, #x do
				local d = x[n] - g[n]
				local nv = c[3] * d + c[4] * v[n]
				local nd = c[1] * d + c[2] * v[n]
				x[n], v[n] = g[n] + nd, nv
				local channelEps = (e.Kind == "UDim2" and n % 2 == 1) and 0.0005 or eps
				if math.abs(nd) > channelEps or math.abs(nv) > velEps then
					settled = false
				end
			end
			if settled then
				e.Target[e.Prop] = e.Goal
				if e.Step then
					e.Step(e.Goal)
				end
				local done = e.Done
				untrack(e)
				Active[i] = Active[#Active]
				Active[#Active] = nil
				if done then
					task.spawn(done)
				end
			else
				local value = decode(e.Kind, x)
				if value ~= e.Last then
					e.Last = value
					e.Target[e.Prop] = value
					if e.Step then
						e.Step(value)
					end
				end
				i += 1
			end
		end
	end
end

local FrameConnection
local sweepHover
local function ensureLoop()
	if FrameConnection then
		return
	end
	FrameConnection = RunService.RenderStepped:Connect(function(dt)
		stepAnimator(dt)
		for job in Jobs do
			job(dt)
		end
		sweepHover()
	end)
end

local Bound, ByKey, Dynamic, Cased, NoFade = {}, {}, {}, {}, {}

local function resolve(source)
	if type(source) == "function" then
		return source()
	end
	return Current[source]
end

local function forget(inst)
	local bindings = Bound[inst]
	if bindings then
		for prop, source in bindings do
			if type(source) == "string" then
				local set = ByKey[source]
				if set then
					set[inst] = nil
				end
			end
		end
	end
	Bound[inst], Dynamic[inst], Cased[inst], Tracks[inst], NoFade[inst] = nil, nil, nil, nil, nil
end

local function bind(inst, prop, source)
	local bindings = Bound[inst]
	if not bindings then
		bindings = {}
		Bound[inst] = bindings
		inst.Destroying:Once(function()
			forget(inst)
		end)
	end
	bindings[prop] = source
	if type(source) == "string" then
		local set = ByKey[source]
		if not set then
			set = {}
			ByKey[source] = set
		end
		set[inst] = prop
	else
		Dynamic[inst] = true
	end
	inst[prop] = resolve(source)
end

local function refresh(inst, preset)
	local bindings = Bound[inst]
	if not bindings then
		return
	end
	for prop, source in bindings do
		local value = resolve(source)
		if preset == false or typeof(value) == "ColorSequence" then
			snap(inst, prop, value)
		else
			animate(inst, prop, value, preset or "Fast")
		end
	end
end

local function applyCase(text)
	if Casing == "Lower Case" then
		return string.lower(text)
	end
	if Casing == "Upper Case" or Casing == "Bold Case" then
		return string.upper(text)
	end
	return text
end

local function fontOf(weight)
	if Casing == "Bold Case" then
		weight = Enum.FontWeight.Bold
	end
	return Font.new(FontFamily, weight or BodyWeight, Enum.FontStyle.Normal)
end

local function setText(inst, text, prop)
	prop = prop or "Text"
	local entry = Cased[inst]
	if not entry then
		entry = {}
		Cased[inst] = entry
	end
	entry[prop] = text
	inst[prop] = applyCase(text)
end

local function applyTextSettings()
	for inst, entry in Cased do
		for prop, raw in entry do
			if prop == "Text" or prop == "PlaceholderText" then
				inst[prop] = applyCase(raw)
			end
		end
		inst.FontFace = fontOf(entry.Weight)
	end
end

local TEXT_CLASSES = { TextLabel = true, TextButton = true, TextBox = true }

local function new(class, props, parent)
	local inst = Instance.new(class)
	if inst:IsA("GuiObject") then
		inst.BorderSizePixel = 0
		inst.BackgroundTransparency = 1
	end
	if class == "TextButton" then
		inst.AutoButtonColor = false
		inst.Text = ""
	end
	if TEXT_CLASSES[class] then
		if class ~= "TextButton" then
			Cased[inst] = {}
		end
		inst.FontFace = fontOf(nil)
		inst.TextSize = 13
		inst.TextXAlignment = Enum.TextXAlignment.Left
		inst.TextYAlignment = Enum.TextYAlignment.Top
	end
	local bg, fg, radius, border
	if props then
		for key, value in props do
			if key == "Bg" then
				bg = value
			elseif key == "Fg" then
				fg = value
			elseif key == "Radius" then
				radius = value
			elseif key == "Border" then
				border = value
			elseif key == "Weight" then
				Cased[inst].Weight = value
				inst.FontFace = fontOf(value)
			elseif (key == "Text" and class ~= "TextBox" or key == "PlaceholderText") and TEXT_CLASSES[class] then
				setText(inst, value, key)
			else
				inst[key] = value
			end
		end
	end
	if bg then
		if not (props and props.BackgroundTransparency) then
			inst.BackgroundTransparency = 0
		end
		bind(inst, "BackgroundColor3", bg)
	end
	if fg then
		bind(inst, "TextColor3", fg)
	end
	if radius then
		local corner = Instance.new("UICorner")
		corner.CornerRadius = radius >= FULL and UDim.new(0.5, 0) or UDim.new(0, radius)
		corner.Parent = inst
	end
	if border then
		local stroke = Instance.new("UIStroke")
		stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		stroke.Thickness = 1
		bind(stroke, "Color", border)
		stroke.Parent = inst
	end
	if parent then
		inst.Parent = parent
	end
	return inst
end

local function capOffset(rowH, size)
	local capHeight = round(size * 0.7)
	return math.ceil((rowH - capHeight) / 2 - round(size * 0.16))
end

local function label(parent, o)
	local size, rowH = o.TextSize or 12, o.RowH or Metrics.Row
	local x = o.X or 0
	local inst = new("TextLabel", {
		Fg = o.Fg or "Text",
		Text = o.Text or "",
		TextSize = size,
		Weight = o.Weight,
		TextTruncate = o.Truncate,
		TextTransparency = o.TextTransparency,
		ZIndex = o.ZIndex,
		Position = Offset(x, (o.Y or 0) + capOffset(rowH, size)),
		Size = o.W and Offset(o.W, rowH) or Dim2(1, -x - (o.Right or 0), 0, rowH),
	}, parent)
	if o.Fit then
		local limit = Instance.new("UITextSizeConstraint")
		limit.MaxTextSize = size
		limit.MinTextSize = o.FitMin or 8
		limit.Parent = inst
		inst.TextScaled = true
		inst.TextYAlignment = Enum.TextYAlignment.Center
	end
	return inst
end

local function centeredLabel(parent, width, o)
	o.Truncate = Enum.TextTruncate.AtEnd
	local text = label(parent, o)
	local y, rowH = text.Position.Y.Offset, o.RowH or Metrics.Row
	local function fit()
		text.Size = Offset(width - 12, rowH)
		text.Position = Offset(floor((width - math.min(math.ceil(text.TextBounds.X), width - 12)) / 2), y)
	end
	text:GetPropertyChangedSignal("TextBounds"):Connect(fit)
	fit()
	return text, function(newWidth)
		width = newWidth
		fit()
	end
end

local function addGradient(inst)
	local gradient = Instance.new("UIGradient")
	gradient.Rotation = 90
	bind(gradient, "Color", function()
		return ColorSequence.new(Color3.new(1, 1, 1), Current.Gradient)
	end)
	gradient.Parent = inst
	return gradient
end

local Shadows = {
	Large = { Blur = 10, Spread = 0, Transparency = 0.3 },
	Medium = { Blur = 6, Spread = 0, Transparency = 0.4 },
	PickerKnob = { Blur = 6, Spread = 6, Transparency = 0.5 },
}

local ShadowsAvailable = pcall(function()
	Instance.new("UIShadow"):Destroy()
end)

local function addShadow(inst, style)
	if not ShadowsAvailable then
		return nil
	end
	local preset = Shadows[style]
	if not preset then
		return nil
	end
	local shadow = Instance.new("UIShadow")
	shadow.BlurRadius = UDim.new(0, preset.Blur)
	shadow.Spread = Offset(preset.Spread, preset.Spread)
	shadow.Transparency = preset.Transparency
	bind(shadow, "Color", "Shadow")
	shadow.Parent = inst
	return shadow
end

local function fire(callback, ...)
	if callback then
		task.spawn(callback, ...)
	end
end

local function clamp01(n)
	return math.clamp(n, 0, 1)
end

local function isClick(input)
	return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
end

local ScreenRef
local ScrollLockHook

local function mousePos()
	local location = UserInputService:GetMouseLocation()
	if ScreenRef then
		return location + ScreenRef.AbsolutePosition
	end
	return location
end

local function toLayer(point)
	return ScreenRef and point - ScreenRef.AbsolutePosition or point
end

local function inside(frame, point, margin)
	margin = margin or 0
	local p, s = frame.AbsolutePosition, frame.AbsoluteSize
	return point.X >= p.X - margin
		and point.X <= p.X + s.X + margin
		and point.Y >= p.Y - margin
		and point.Y <= p.Y + s.Y + margin
end

local DragOwner

local function dragBusy()
	return DragOwner ~= nil and DragOwner.UserInputState ~= Enum.UserInputState.End
end

local function dragStart(input)
	return isClick(input) and not dragBusy()
end

local function beginDrag(onMove, onEnd, onFrame, owner)
	local last, ended, job
	local finished = false
	local offset
	if owner and owner.UserInputType == Enum.UserInputType.Touch then
		offset = UserInputService:GetMouseLocation() - Vector2.new(owner.Position.X, owner.Position.Y)
	end
	if owner then
		DragOwner = owner
	end
	if ScrollLockHook then
		ScrollLockHook(true)
	end
	local function current()
		if offset then
			local origin = ScreenRef and ScreenRef.AbsolutePosition or Vector2.zero
			return Vector2.new(owner.Position.X, owner.Position.Y) + offset + origin
		end
		return mousePos()
	end
	local function finish()
		if finished then
			return
		end
		finished = true
		if ended then
			ended:Disconnect()
		end
		Jobs[job] = nil
		if DragOwner == owner then
			DragOwner = nil
		end
		if ScrollLockHook then
			ScrollLockHook(false)
		end
		local point = current()
		if onMove and point ~= last then
			onMove(point)
		end
		if onEnd then
			onEnd(point)
		end
	end
	job = function(dt)
		if owner and owner.UserInputState == Enum.UserInputState.End then
			finish()
			return
		end
		local point = current()
		if not last or point ~= last then
			last = point
			if onMove then
				onMove(point)
			end
		end
		if onFrame then
			onFrame(point, dt)
		end
	end
	Jobs[job] = true
	ended = UserInputService.InputEnded:Connect(function(input)
		if owner then
			if input == owner or (owner.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == owner.UserInputType) then
				finish()
			end
		elseif isClick(input) then
			finish()
		end
	end)
end

local Focus
local HoverSet = {}

ScrollLockHook = function(locked)
	local win = Focus
	if not TouchOnly or not win then
		return
	end
	local enabled = not locked
	for _, column in win.Columns or {} do
		if column.Scroll and column.Scroll.Parent then
			column.Scroll.ScrollingEnabled = enabled
		end
	end
	if win.TabList then
		win.TabList.ScrollingEnabled = enabled
	end
end

local function isShown(inst)
	local node = inst
	while node and node:IsA("GuiObject") do
		if not node.Visible then
			return false
		end
		node = node.Parent
	end
	return true
end

local function covered(inst, point)
	local win = Focus
	if not win then
		return false
	end
	local dropdown = win.OpenDropdown
	if dropdown then
		if inst:IsDescendantOf(dropdown.Panel) then
			return false
		end
		if inside(dropdown.Panel, point) then
			return true
		end
	end
	local popup = win.ActivePopup
	if popup and inside(popup.Frame, point) and not inst:IsDescendantOf(popup.Frame) then
		return true
	end
	if win.Search and win.Search.Open and not inst:IsDescendantOf(win.Search.Overlay) then
		return true
	end
	return false
end

local function hoverable(inst, onEnter, onLeave)
	local entered = false
	local function leave()
		if not entered then
			return
		end
		entered = false
		HoverSet[inst] = nil
		onLeave()
	end
	inst.MouseEnter:Connect(function()
		if TouchOnly or entered or covered(inst, mousePos()) then
			return
		end
		entered = true
		HoverSet[inst] = leave
		onEnter()
	end)
	inst.MouseLeave:Connect(leave)
	inst.Destroying:Once(function()
		HoverSet[inst] = nil
	end)
end

function sweepHover()
	if next(HoverSet) == nil then
		return
	end
	local point = mousePos()
	for inst, leave in HoverSet do
		if not inside(inst, point) or not isShown(inst) or covered(inst, point) then
			leave()
		end
	end
end

local Fader = {}
Fader.__index = Fader

local function newFader(root)
	return setmetatable({ Root = root, Alpha = 1, Entries = nil }, Fader)
end

local function captureFade(root)
	local entries = {}
	local function add(inst, prop)
		if NoFade[inst] or (Tracks[inst] and Tracks[inst][prop]) then
			return
		end
		local base = inst[prop]
		if base < 1 then
			table.insert(entries, { inst, prop, base })
		end
	end
	local function visit(inst)
		if inst:IsA("GuiObject") then
			if inst ~= root and not inst.Visible then
				return
			end
			add(inst, "BackgroundTransparency")
			if TEXT_CLASSES[inst.ClassName] then
				add(inst, "TextTransparency")
			end
			if inst:IsA("ImageLabel") then
				add(inst, "ImageTransparency")
			end
		elseif inst:IsA("UIStroke") or inst.ClassName == "UIShadow" then
			add(inst, "Transparency")
		end
		for _, child in inst:GetChildren() do
			visit(child)
		end
	end
	visit(root)
	return entries
end

function Fader:_apply(alpha)
	local entries = self.Entries
	if not entries then
		return
	end
	for _, e in entries do
		e[1][e[2]] = 1 - (1 - e[3]) * alpha
	end
end

function Fader:Show(onDone, preset)
	if not self.Entries then
		self.Entries = captureFade(self.Root)
		self.Alpha = 0
		self:_apply(0)
	end
	self.Root.Visible = true
	animate(self, "Alpha", 1, preset or "Smooth", {
		Step = function(value)
			self:_apply(value)
		end,
		Done = function()
			self.Entries = nil
			if onDone then
				onDone()
			end
		end,
	})
end

function Fader:Hide(onDone, preset)
	if not self.Entries then
		self.Entries = captureFade(self.Root)
		self.Alpha = 1
	end
	animate(self, "Alpha", 0, preset or "Fast", {
		Step = function(value)
			self:_apply(value)
		end,
		Done = function()
			self.Root.Visible = false
			self:_apply(1)
			self.Entries = nil
			if onDone then
				onDone()
			end
		end,
	})
end

local Icons = {
	target = { { "f", 0.5, 0.5, 15, 15, FULL }, { "h", 3, 3, 10, 10, FULL }, { "f", 4.8, 4.8, 6.4, 6.4, FULL } },
	bullet = { { "f", 1, 4, 3, 8, 1 }, { "f", 5, 4, 6, 8, 1 }, { "f", 8.2, 5.2, 5.6, 5.6, 1, 45 } },
	smile = {
		{ "f", 1, 1, 14, 14, FULL },
		{ "h", 4.4, 5, 2.6, 2.6, FULL },
		{ "h", 9, 5, 2.6, 2.6, FULL },
		{ "h", 4.6, 9.8, 6.8, 2, FULL },
	},
	globe = {
		{ "f", 1, 1, 14, 14, FULL },
		{ "h", 3, 3.2, 4.4, 3, FULL, -20 },
		{ "h", 8.2, 8, 4.6, 3.8, FULL, 20 },
		{ "h", 9.8, 2.8, 2.6, 2, FULL },
		{ "h", 3.4, 9.6, 2.6, 2.6, FULL },
	},
	bomb = { { "f", 1, 4, 11, 11, FULL }, { "f", 9.2, 2.8, 4, 3, 0.5, 45 }, { "f", 12.8, 0.8, 2.4, 2.4, FULL } },
	file = {
		{ "f", 3, 1, 10, 14, 1.5 },
		{ "h", 10.6, -0.8, 4.2, 4.2, 0, 45 },
		{ "h", 5.5, 7.5, 5, 1.1, 0 },
		{ "h", 5.5, 10.3, 5, 1.1, 0 },
	},
	gear = {
		{ "f", 6.5, 0.8, 3, 14.4, 0.6, 0 },
		{ "f", 6.5, 0.8, 3, 14.4, 0.6, 45 },
		{ "f", 6.5, 0.8, 3, 14.4, 0.6, 90 },
		{ "f", 6.5, 0.8, 3, 14.4, 0.6, 135 },
		{ "f", 2.6, 2.6, 10.8, 10.8, FULL },
		{ "h", 5.6, 5.6, 4.8, 4.8, FULL },
	},
	robot = {
		{ "f", 7.2, 2, 1.6, 3.5, 0 },
		{ "f", 6.4, 0.5, 3.2, 3.2, FULL },
		{ "f", 2.2, 5, 11.6, 9.4, 2 },
		{ "f", 0.2, 8, 1.4, 4, 0.5 },
		{ "f", 14.4, 8, 1.4, 4, 0.5 },
		{ "h", 4.6, 7.6, 2.5, 2.5, FULL },
		{ "h", 8.9, 7.6, 2.5, 2.5, FULL },
		{ "h", 5.4, 11.4, 5.2, 1.1, 0 },
	},
	wrench = {
		{ "f", 5.6, 4.2, 3.8, 12.6, 1.4, 45 },
		{ "f", 8.8, 0.8, 6.6, 6.6, FULL },
		{ "h", 11.4, -1.2, 3.2, 5.8, 0, 45 },
	},
	cube = {
		{ "f", 4, 1.1, 8, 13.8, 0, 0 },
		{ "f", 4, 1.1, 8, 13.8, 0, 60 },
		{ "f", 4, 1.1, 8, 13.8, 0, 120 },
		{ "h", 7.5, 8, 1, 6.6, 0, 0 },
		{ "h", 4.6, 2.6, 1, 6.8, 0, 120 },
		{ "h", 10.4, 2.6, 1, 6.8, 0, 60 },
	},
	search = { { "r", 2, 2, 9, 9, FULL, 0, 1.7 }, { "f", 9.6, 11.2, 5.6, 2, FULL, 45 } },
	user = { { "f", 5, 1, 6, 6, FULL }, { "f", 2.5, 8.5, 11, 6.5, 3 } },
	key = {
		{ "f", 1, 8.5, 7, 7, FULL },
		{ "f", 6.2, 5, 9, 2.2, 0.6, -45 },
		{ "f", 11.2, 4.6, 3.4, 2, 0.4, 45 },
		{ "h", 3.1, 10.6, 2.8, 2.8, FULL },
	},
	grip = { { "f", 5.5, 11.3, 11, 1.5, FULL, -45 }, { "f", 10.2, 12.7, 5.6, 1.5, FULL, -45 } },
	check = { { "f", 2, 8.4, 6.2, 2, FULL, 45 }, { "f", 5.2, 6.8, 10, 2, FULL, -45 } },
	layout = { { "f", 0.5, 1, 15, 4.5, 1 }, { "f", 0.5, 6.5, 7, 8.5, 1 }, { "f", 8.5, 6.5, 7, 8.5, 1 } },
	reset = {
		{ "r", 2.6, 2.6, 10.8, 10.8, FULL, 0, 1.8 },
		{ "h", 9.5, 0.5, 6, 5.5, 0 },
		{ "f", 9.2, 1.2, 4.6, 4.6, 0.5, 45 },
	},
	logo = (function()
		local parts = { { "f", 0.6, 0.6, 14.8, 14.8, FULL } }
		for arm = 0, 2 do
			for step = 0, 3 do
				local degrees = arm * 120 + step * 42
				local angle, radius = math.rad(degrees), 6.3 - step * 1.45
				local cx, cy = 8 + math.cos(angle) * radius, 8 + math.sin(angle) * radius
				table.insert(parts, { "h", cx - 2, cy - 0.6, 4, 1.2, FULL, degrees + 118 })
			end
		end
		table.insert(parts, { "h", 7, 7, 2, 2, FULL })
		return parts
	end)(),
}

local ImageIds = {
	activity = 137527339160230,
	banknote = 113703117675594,
	bell = 84691420588185,
	book = 74111869099427,
	bot = 70979486241131,
	box = 117371753006597,
	boxes = 95055252135506,
	brain = 116902501990569,
	bug = 75649814233484,
	car = 91451724283877,
	["car-front"] = 79993076477613,
	check = 86817768619372,
	["chevron-down"] = 71457658246709,
	["chevron-right"] = 101007429951147,
	["chevron-up"] = 98648581502859,
	["circle-dot"] = 122878673716704,
	["clipboard-paste"] = 79192963603923,
	clock = 136533241128438,
	code = 75851496262862,
	copy = 116378866141355,
	pipette = 104047428948587,
	cog = 123222732420633,
	coins = 117341212186115,
	compass = 73836660434977,
	crosshair = 83752373575368,
	crown = 92253403464658,
	database = 99154172590159,
	dices = 116678154854810,
	ellipsis = 101330725759187,
	eye = 127234874352422,
	["eye-off"] = 85207295981701,
	["file-text"] = 92774566080911,
	fish = 114555142566431,
	flame = 125012650497883,
	folder = 77937190465422,
	footprints = 80792036653047,
	["gamepad-2"] = 99293705721130,
	gauge = 128279962545721,
	ghost = 132705178126217,
	globe = 125685532120024,
	hand = 83088528355903,
	heart = 88525382655929,
	home = 109841253338329,
	image = 114022611279795,
	info = 120620848266512,
	key = 83474888140571,
	keyboard = 121978468376124,
	layers = 114499998778667,
	link = 86131768436965,
	list = 101699539545687,
	["list-music"] = 88988800995482,
	lock = 119765975153029,
	["log-out"] = 140299936053191,
	map = 131325044235094,
	["map-pin"] = 137091405832737,
	minus = 95070996149109,
	monitor = 70520152532392,
	move = 77028714324861,
	["mouse-pointer"] = 113428527051320,
	music = 132132095360900,
	package = 106101842173393,
	palette = 127369887384101,
	pause = 79610666871575,
	["person-standing"] = 101118444346965,
	pickaxe = 111300940329486,
	play = 76386816441302,
	plus = 101123124881873,
	power = 89331085993646,
	radar = 132868138496209,
	radio = 99420757373028,
	["refresh-cw"] = 106497040962250,
	["repeat"] = 88751041821881,
	["repeat-1"] = 83172378763568,
	rocket = 109537053598807,
	save = 122894934359450,
	["scan-eye"] = 109514269737059,
	search = 72296609649861,
	send = 94849431195865,
	settings = 106205298246017,
	["settings-2"] = 109485777305919,
	shield = 106509993556171,
	["shield-check"] = 71867984579031,
	shirt = 128162112866809,
	["shopping-cart"] = 79435149356304,
	shuffle = 103735725549548,
	["skip-back"] = 137660494219613,
	["skip-forward"] = 121822124041513,
	skull = 101060850237115,
	["sliders-horizontal"] = 125396339381135,
	sparkles = 105634041692696,
	star = 72669221096319,
	["swatch-book"] = 70990631477660,
	sword = 121406454377051,
	swords = 99199363807265,
	target = 121091323240554,
	terminal = 102379915564176,
	["toggle-right"] = 129483325318573,
	["trash-2"] = 126010725826757,
	user = 114567720540659,
	users = 85332511060401,
	["users-round"] = 103880524805720,
	video = 99411215690870,
	["volume-2"] = 129861259578431,
	["wand-sparkles"] = 115623066336607,
	wifi = 104941258142372,
	wrench = 85345725497834,
	x = 116396312853810,
	zap = 109718589733073,
}

local Thumbs = {
	asset = "rbxthumb://type=Asset&id=%d&w=150&h=150",
	bundlethumbnail = "rbxthumb://type=BundleThumbnail&id=%d&w=150&h=150",
	avatarheadshot = "rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150",
	avatar = "rbxthumb://type=Avatar&id=%d&w=352&h=352",
	avatarbust = "rbxthumb://type=AvatarBust&id=%d&w=150&h=150",
	gameicon = "rbxthumb://type=GameIcon&id=%d&w=150&h=150",
	gamepass = "rbxthumb://type=GamePass&id=%d&w=150&h=150",
	badgeicon = "rbxthumb://type=BadgeIcon&id=%d&w=150&h=150",
	outfit = "rbxthumb://type=Outfit&id=%d&w=150&h=150",
	group = "rbxthumb://type=GroupIcon&id=%d&w=150&h=150",
}

local LocalAssets = {}

local function localAsset(path)
	local cached = LocalAssets[path]
	if cached then
		return cached
	end
	if type(isfile) ~= "function" or type(getcustomasset) ~= "function" then
		return nil
	end
	local ok, result = pcall(function()
		if isfile(path) then
			return getcustomasset(path)
		end
		return nil
	end)
	if ok and type(result) == "string" and result ~= "" then
		LocalAssets[path] = result
		return result
	end
	return nil
end

local function resolveImage(source)
	if type(source) == "number" then
		return "rbxassetid://" .. floor(source)
	end
	if type(source) ~= "string" or source == "" then
		return ""
	end
	if string.find(source, "://", 1, true) then
		return source
	end
	if string.match(source, "^%d+$") then
		return "rbxassetid://" .. source
	end
	local id = ImageIds[string.lower(source)]
	if id then
		return "rbxassetid://" .. id
	end
	return localAsset(source) or ""
end

local function makeIcon(parent, name, size, color, hole, props)
	props = props or {}
	local root = new("Frame", {
		Name = "Icon",
		Size = Offset(size, size),
		Position = props.Position,
		AnchorPoint = props.AnchorPoint,
		ZIndex = props.ZIndex,
	}, parent)
	local icon = { Root = root, Parts = {} }
	if type(name) == "string" and string.find(name, "https://", 1, true) == 1 then
		local fallback = new("TextLabel", {
			Text = "✦",
			TextSize = size * 0.82,
			TextXAlignment = Enum.TextXAlignment.Center,
			TextYAlignment = Enum.TextYAlignment.Center,
			Size = Dim2(1, 0, 1, 0),
			ZIndex = props.ZIndex,
		}, root)
		bind(fallback, "TextColor3", color)
		local image = new("ImageLabel", {
			Size = Dim2(1, 0, 1, 0),
			Image = name,
			BackgroundTransparency = 1,
			ZIndex = (props.ZIndex or root.ZIndex) + 1,
		}, root)
		table.insert(icon.Parts, fallback)
		table.insert(icon.Parts, image)
	elseif (type(name) == "number" or Icons[name] == nil) and resolveImage(name) ~= "" then
		local source = resolveImage(name)
		local image = new(
			"ImageLabel",
			{ Size = Dim2(1, 0, 1, 0), Image = source, ScaleType = Enum.ScaleType.Fit, ZIndex = props.ZIndex },
			root
		)
		if not string.find(source, "rbxthumb", 1, true) then
			bind(image, "ImageColor3", color)
		end
		table.insert(icon.Parts, image)
	else
		local scale = size / 16
		for _, part in Icons[name] or Icons.cube do
			local kind, x, y, w, h, radius, rotation, thickness = table.unpack(part, 1, 8)
			local frame = new("Frame", {
				Position = UDim2.fromScale(x / 16, y / 16),
				Size = UDim2.fromScale(w / 16, h / 16),
				Rotation = rotation or 0,
				Radius = radius and radius > 0 and (radius >= FULL and FULL or math.max(1, round(radius * scale)))
					or nil,
			}, root)
			if kind == "r" then
				local stroke = new("UIStroke", { Thickness = (thickness or 1.5) * scale }, frame)
				bind(stroke, "Color", color)
				table.insert(icon.Parts, stroke)
			else
				frame.BackgroundTransparency = 0
				bind(frame, "BackgroundColor3", kind == "h" and hole or color)
				table.insert(icon.Parts, frame)
			end
		end
	end
	function icon.Update(preset)
		for _, part in icon.Parts do
			refresh(part, preset)
		end
	end
	return icon
end

local function makeIxaMark(parent, size, props)
	props = props or {}
	local height = size
	local width = round(size * LOGO_ASPECT)
	local root = new("Frame", {
		Name = "IxaMark",
		Size = Offset(width, height),
		Position = props.Position,
		AnchorPoint = props.AnchorPoint,
		ZIndex = props.ZIndex,
		BackgroundTransparency = 1,
	}, parent)
	new("ImageLabel", {
		Name = "Image",
		Size = Dim2(1, 0, 1, 0),
		BackgroundTransparency = 1,
		Image = LOGO_IMAGE,
		ScaleType = Enum.ScaleType.Fit,
		ZIndex = props.ZIndex,
	}, root)
	return root
end

local function interactive(target, base, hover, press, handle)
	local state = { Hover = false, Press = false }
	local source = handle or target
	bind(target, "BackgroundColor3", function()
		if state.Press and press then
			return Current[press]
		end
		if state.Hover then
			return Current[hover or "HoveredElement"]
		end
		return Current[base]
	end)
	hoverable(source, function()
		state.Hover = true
		refresh(target)
	end, function()
		state.Hover, state.Press = false, false
		refresh(target)
	end)
	if source:IsA("GuiButton") then
		source.MouseButton1Down:Connect(function()
			state.Press = true
			refresh(target)
		end)
		source.MouseButton1Up:Connect(function()
			state.Press = false
			refresh(target)
		end)
	end
	return state
end

local Window, Tab, Section, Column = {}, {}, {}, {}
Window.__index, Tab.__index, Section.__index, Column.__index = Window, Tab, Section, Column

local function formatNumber(value, decimals)
	if decimals and decimals > 0 then
		return string.format("%." .. decimals .. "f", value)
	end
	return tostring(floor(value + 0.5))
end

local function keyName(key)
	if key == nil then
		return "-"
	end
	local short = {
		LeftShift = "LS",
		RightShift = "RS",
		LeftControl = "LC",
		RightControl = "RC",
		LeftAlt = "LA",
		RightAlt = "RA",
		MouseButton1 = "M1",
		MouseButton2 = "M2",
		MouseButton3 = "M3",
		Return = "Ent",
		Backspace = "Bk",
		One = "1",
		Two = "2",
		Three = "3",
		Four = "4",
		Five = "5",
		Six = "6",
		Seven = "7",
		Eight = "8",
		Nine = "9",
		Zero = "0",
	}
	return short[key.Name] or key.Name
end

local function makeChip(parent, text, anchorRight, outerHeight)
	local height = (outerHeight or Metrics.ChipH) - 2
	local chip = new("Frame", {
		Bg = "Element",
		Radius = Metrics.Radius,
		Border = "Outline",
		Size = Offset(16, height),
		AnchorPoint = anchorRight and Vec2(1, 0) or nil,
	}, parent)
	addGradient(chip)
	local caption = label(chip, { Fg = "InactiveText", Text = text, TextSize = 11, X = 4, RowH = height })
	return chip, caption
end

local function fitChip(chip, text, minimum, onFit)
	local height = chip.Size.Y.Offset
	local function apply(bounds)
		local width = math.max((minimum or 2) - 2, bounds + 8)
		chip.Size = Offset(width, height)
		text.Position = Offset(floor((width - bounds) / 2), text.Position.Y.Offset)
		if onFit then
			onFit(width + 2)
		end
		return width
	end
	local function fit()
		apply(math.ceil(text.TextBounds.X))
	end
	text:GetPropertyChangedSignal("TextBounds"):Connect(fit)
	fit()
	return apply, fit
end

local function makeEditable(chip, text, read, write, apply, fit)
	local height = chip.Size.Y.Offset
	local hit = new("TextButton", { Size = Dim2(1, 0, 1, 0), ZIndex = 2 }, chip)
	interactive(chip, "Element", nil, nil, hit)
	local editing = false
	local stroke = chip:FindFirstChildOfClass("UIStroke")
	bind(stroke, "Color", function()
		return editing and Current.Accent or Current.Outline
	end)
	local box = new("TextBox", {
		Fg = "Text",
		TextSize = 11,
		Visible = false,
		ZIndex = 3,
		ClearTextOnFocus = false,
		Position = Offset(4, capOffset(height, 11)),
		Size = Dim2(1, -8, 0, height),
	}, chip)
	box:GetPropertyChangedSignal("Text"):Connect(function()
		if editing then
			apply(math.ceil(box.TextBounds.X))
		end
	end)
	hit.MouseButton1Click:Connect(function()
		editing = true
		refresh(stroke)
		box.Text = read()
		text.Visible, box.Visible = false, true
		box:CaptureFocus()
		box.CursorPosition = #box.Text + 1
		box.SelectionStart = 1
	end)
	box.FocusLost:Connect(function()
		if not editing then
			return
		end
		editing = false
		refresh(stroke)
		local number = tonumber(string.match(box.Text, "%-?%d*%.?%d+") or "")
		box.Visible, text.Visible = false, true
		if number then
			write(number)
		end
		fit()
	end)
end

function Column:Layout(animated)
	local y = 0
	local hasVisible = false
	for _, section in self.Sections do
		if section.Root.Visible then
			section.Y = y
			if not section.Dragging and not section.Dropping then
				place(section.Root, "Position", Offset(0, y), animated, "Settle")
			end
			y += section.TotalH + Metrics.SectionGap
			hasVisible = true
		end
	end
	self.ContentH = math.max(0, y - (hasVisible and Metrics.SectionGap or 0))
	self.Scroll.CanvasSize = Offset(0, self.ContentH)
	self:ClampScroll()
end

function Column:ClampScroll()
	self.Target = math.clamp(
		self.Target,
		0,
		math.max(0, self.ContentH - (self.Tab.Window.Height - Metrics.Pad - Metrics.FooterH))
	)
end

function Column:ScrollTo(y)
	self.Target = y
	self:ClampScroll()
	animate(self.Scroll, "CanvasPosition", Vec2(0, self.Target), "Soft")
end

function Section:Layout(animated)
	local y, any = Metrics.Pad, false
	for _, item in self.Items do
		if item.Visible then
			item.Y, any = y, true
			place(item.Frame, "Position", Offset(0, y), animated)
			y += item.Height + Metrics.Gap
		end
	end
	if any then
		y -= Metrics.Gap
	end
	self.CardH = y + Metrics.Pad
	self.TotalH = self.HeaderH + self.CardH
	place(self.Card, "Size", Dim2(1, -2, 0, self.CardH - 2), animated)
	if not self.Dragging then
		place(self.Root, "Size", Dim2(1, 0, 0, self.TotalH), animated)
	end
	if self.Column then
		self.Column:Layout(animated)
	end
end

function Section:_item(height, kind, name, indexed)
	local frame = new("Frame", { Size = Dim2(1, 0, 0, height) }, self.Body)
	local item =
		{ Frame = frame, Height = height, Kind = kind, Name = name, Section = self, Slots = {}, Visible = true, Y = 0 }
	table.insert(self.Items, item)
	if name and indexed ~= false then
		table.insert(self.Window.Index, item)
	end
	self:Layout(false)
	return item
end

local function layoutSlots(item)
	local x = 0
	for _, slot in item.Slots do
		x += slot.Gap
		slot.Frame.Position = Dim2(1, -x - 1, 0, floor((Metrics.Row - slot.Height) / 2) + 1)
		x += slot.Width
	end
	if item.Label then
		local reserve = item.DotsW and math.max(0, item.DotsW + 38 - (x + Metrics.Gap)) or 0
		item.Label.Size = Dim2(1, -(x + Metrics.Gap) - (item.LabelX or 0) - reserve, 0, Metrics.Row)
	end
end

local function addSlot(item, frame, width, height, gap)
	local slot = { Frame = frame, Width = width, Height = height, Gap = #item.Slots == 0 and 0 or gap }
	frame.AnchorPoint = Vec2(1, 0)
	table.insert(item.Slots, slot)
	layoutSlots(item)
	return slot
end

local function attachKeybind(section, item, options)
	local win = section.Window
	local object = {
		Key = options.Key,
		Mode = options.Mode or "Toggle",
		Listening = false,
		OnPress = options.OnPress,
		OnRelease = options.OnRelease,
		Name = options.Name,
		Hotkey = options.Hotkey ~= false,
	}
	local chip, text = makeChip(item.Frame, keyName(object.Key))
	local button = new(
		"TextButton",
		TouchOnly and { Position = Offset(-6, -7), Size = Dim2(1, 12, 1, 14), ZIndex = 2 }
			or { Size = Dim2(1, 0, 1, 0), ZIndex = 2 },
		chip
	)
	local slot = addSlot(item, chip, 18, Metrics.ChipH, Metrics.Gap + 2)
	fitChip(chip, text, 18, function(width)
		slot.Width = width
		layoutSlots(item)
	end)
	interactive(chip, "Element", nil, nil, button)
	bind(text, "TextColor3", function()
		if object.Listening then
			return Current.Accent
		end
		return Current.InactiveText
	end)
	local function syncHotkey()
		if not object.Hotkey then
			return
		end
		if object.Key then
			win:SetHotkey(object, { Name = object.Name or "Key", Key = keyName(object.Key) })
		else
			win:RemoveHotkey(object)
		end
	end
	function object.Refresh()
		setText(text, object.Listening and "..." or keyName(object.Key))
		refresh(text)
		syncHotkey()
		if object.OnKeyChanged then
			object.OnKeyChanged()
		end
	end
	function object:Set(key)
		object.Key = key
		object.Refresh()
	end
	button.MouseButton1Click:Connect(function()
		if TouchOnly then

			win:OpenKeybindMenu(chip, object)
			return
		end
		object.Listening = true
		win.Listening = object
		object.Refresh()
	end)
	button.MouseButton2Click:Connect(function()
		win:OpenKeybindMenu(chip, object)
	end)
	object.Chip, object.Label = chip, text
	table.insert(win.Binds, object)
	syncHotkey()
	return object
end

local function attachColor(section, item, options)
	local win = section.Window
	local color = {
		Value = options.Default or Color3.new(1, 1, 1),
		Alpha = options.Alpha or 0,
		Animation = "None",
		Callback = options.Callback,
		Flag = options.Flag,
	}
	local swatch = new("TextButton", {
		Size = Offset(Metrics.Swatch - 2, Metrics.Swatch - 2),
		Radius = Metrics.Radius,
		BackgroundTransparency = 0,
		BackgroundColor3 = color.Value,
		Border = "Outline",
	}, item.Frame)
	addSlot(item, swatch, Metrics.Swatch, Metrics.Swatch, Metrics.Gap + 2)
	color.Swatch = swatch
	local swatchHit = swatch
	if TouchOnly then
		swatchHit = new("TextButton", {
			AnchorPoint = Vec2(0.5, 0.5),
			Position = Dim2(0.5, 0, 0.5, 0),
			Size = Offset(32, 30),
			ZIndex = swatch.ZIndex + 2,
		}, swatch)
	end
	function color:Set(value, alpha, silent)
		color.Value = value
		if alpha ~= nil then
			color.Alpha = alpha
		end
		swatch.BackgroundColor3 = value
		if win.Picker.Target == color and not win.Picker.Dragging then
			win.Picker.Sync()
		end
		if not silent then
			fire(color.Callback, value, color.Alpha)
		end
	end
	swatchHit.MouseButton1Click:Connect(function()
		win:OpenPicker(swatch, color)
	end)
	table.insert(win.Colors, color)
	return color
end

local function addInlineControls(section, item, options, name)
	local keybind, color
	if options.Color then
		color = attachColor(
			section,
			item,
			{ Default = options.Color, Alpha = options.ColorAlpha, Callback = options.ColorCallback }
		)
	end
	if options.Keybind ~= nil then
		keybind = attachKeybind(
			section,
			item,
			{ Key = options.Keybind, Mode = options.KeybindMode, Name = options.KeybindName or name }
		)
	end
	return keybind, color
end

local ICON_PAD = 18

local function shiftLabel(text, amount)
	text.Position = Offset(text.Position.X.Offset + amount, text.Position.Y.Offset)
	text.Size = Dim2(text.Size.X.Scale, text.Size.X.Offset - amount, text.Size.Y.Scale, text.Size.Y.Offset)
end

local function attachItemIcon(item, source, object)
	if item.IconObject then
		item.IconObject.Root:Destroy()
		item.IconObject = nil
		if item.LabelX and item.Label then
			shiftLabel(item.Label, -item.LabelX)
			item.LabelX = nil
		end
	end
	if source == nil or source == false or source == "" then
		return
	end
	if item.Kind == "Button" then
		local button = object and object.Instance
		if not button then
			return
		end
		item.IconObject = makeIcon(button, source, 14, "InactiveText", "Element", {
			Position = Offset(9, floor((Metrics.ButtonH - 2 - 14) / 2)),
			ZIndex = 3,
		})
		return
	end
	if not item.Label then
		return
	end
	item.LabelX = ICON_PAD
	item.IconObject = makeIcon(item.Frame, source, 14, "InactiveText", "Background", {
		Position = Offset(0, floor((Metrics.Row - 14) / 2)),
	})
	shiftLabel(item.Label, ICON_PAD)
end

local function extend(section, object, options, item)
	local win = section.Window
	local cover
	item.Enabled = true
	object.Item = object.Item or item
	if options.Icon ~= nil then
		attachItemIcon(item, options.Icon, object)
	end

	function object:SetIcon(source)
		attachItemIcon(item, source, object)
	end

	function object:SetEnabled(value)
		value = value ~= false
		if item.Enabled == value then
			return
		end
		item.Enabled = value
		if not cover then
			cover = new("TextButton", {
				Bg = "Inline",
				BackgroundTransparency = 0.4,
				Active = true,
				Position = Offset(-2, -2),
				Size = Dim2(1, 4, 1, 4),
				ZIndex = 20,
			}, item.Frame)
		end
		cover.Visible = not value
		if not value and win.OpenDropdown == object then
			object:Toggle(false)
		end
	end

	function object:SetVisible(value, instant)
		value = value ~= false
		if item.Visible == value then
			return
		end
		item.Visible = value
		item.Frame.Visible = value
		if not value and win.OpenDropdown == object then
			object:Toggle(false)
		end
		section:Layout(not instant)
	end

	function object:SetTooltip(text)
		item.Tooltip = text
		local index = table.find(win.TooltipItems, item)
		if text and text ~= "" then
			if not index then
				table.insert(win.TooltipItems, item)
			end
		elseif index then
			table.remove(win.TooltipItems, index)
		end
	end

	function object:DependsOn(source, check, hide)
		check = check or function(value)
			return value == true
		end
		local function apply()
			local allowed = check(source.Value) == true
			if hide then
				object:SetVisible(allowed)
			else
				object:SetEnabled(allowed)
			end
		end
		local previous = source.Callback
		source.Callback = function(...)
			apply()
			if previous then
				previous(...)
			end
		end
		apply()
		return object
	end

	if options.Tooltip then
		object:SetTooltip(options.Tooltip)
	end
	if options.Disabled then
		object:SetEnabled(false)
	end
	if options.Hidden then
		object:SetVisible(false, true)
	end
	if options.DependsOn then
		object:DependsOn(options.DependsOn, options.DependsCheck, options.DependsHide)
	end
end

local function register(section, object, options, item)
	local win = section.Window
	extend(section, object, options, item)
	win.FlagOwners[item] = object
	if options.NoSave then
		return nil
	end
	local base = options.Flag or (section.Tab.Name .. "/" .. section.Name .. "/" .. tostring(options.Name or item.Kind))
	local flag, count = base, 1
	while win.Flags[flag] do
		count += 1
		flag = base .. "#" .. count
	end
	win.Flags[flag] = object
	object.Flag = flag
	return flag
end

local createBind
local registerBind

local function isMobile(win)
	return win.ForceMobile == true or (UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled)
end

local function parseKey(name)
	if typeof(name) == "EnumItem" then
		return name
	end
	if type(name) ~= "string" then
		return nil
	end
	local ok, key = pcall(function()
		if string.find(name, "MouseButton", 1, true) then
			return Enum.UserInputType[name]
		end
		return Enum.KeyCode[name]
	end)
	if ok and typeof(key) == "EnumItem" then
		return key
	end
	return nil
end

local function uniqueFlag(win, base, probe)
	local flag, count = base, 1
	while win.Flags[flag] or (probe and win.Flags[flag .. probe]) do
		count += 1
		flag = base .. "#" .. count
	end
	return flag
end

local function attachLongPress(win, inst, callback)
	local token, fired = 0, false
	inst.InputBegan:Connect(function(input)
		if not isClick(input) then
			return
		end
		fired = false
		if not isMobile(win) then
			return
		end
		token += 1
		local mine = token
		local touch = input.UserInputType == Enum.UserInputType.Touch
		local function where()
			if touch then
				return Vec2(input.Position.X, input.Position.Y)
			end
			return UserInputService:GetMouseLocation()
		end
		local start = where()
		task.delay(0.45, function()
			if mine ~= token or input.UserInputState == Enum.UserInputState.End then
				return
			end
			if not touch and not UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
				return
			end
			if (where() - start).Magnitude > 10 then
				return
			end
			fired = true
			callback()
		end)
	end)
	inst.InputEnded:Connect(function(input)
		if isClick(input) then
			token += 1
		end
	end)
	return function()
		if fired then
			fired = false
			return true
		end
		return false
	end
end

function Section:Toggle(options)
	local win, name = self.Window, options.Name
	local item = self:_item(Metrics.Row, "Toggle", name)
	local toggle = { Value = options.Default == true, Item = item, Callback = options.Callback }
	local hit = new("TextButton", { Position = Offset(0, -3), Size = Dim2(1, 0, 1, 6) }, item.Frame)
	local hovering = false
	local text = label(item.Frame, {
		Text = name,
		Truncate = Enum.TextTruncate.AtEnd,
		Fit = true,
		Fg = function()
			if toggle.Value then
				return Current.Text
			end
			return hovering and Current.InactiveText:Lerp(Current.Text, 0.45) or Current.InactiveText
		end,
	})
	item.Label = text
	local track = new("Frame", {
		Bg = function()
			return toggle.Value and Current.Accent or Current.Element
		end,
		Size = Offset(Metrics.ToggleW - 2, Metrics.ToggleH - 2),
		Radius = FULL,
		Border = "Outline",
	}, item.Frame)
	addGradient(track)
	local knob = new("Frame", {
		Bg = function()
			return toggle.Value and Current.Text or Current.InactiveText
		end,
		Size = Offset(Metrics.ToggleKnob, Metrics.ToggleKnob),
		Radius = FULL,
	}, track)
	addSlot(item, track, Metrics.ToggleW, Metrics.ToggleH, 0)

	local function render(animated)
		local x = toggle.Value and Metrics.ToggleW - 2 - Metrics.ToggleKnob - 2 or 2
		place(knob, "Position", Offset(x, 2), animated, "Knob")
		local preset = animated and "Fast" or false
		refresh(track, preset)
		refresh(knob, preset)
		refresh(text, preset)
	end

	function toggle:Set(value, silent)
		value = value == true
		if value == toggle.Value then
			return
		end
		toggle.Value = value
		render(true)
		if toggle.Keybind then
			toggle.Keybind:Sync(value)
			toggle.Keybind:Lit(value)
		end
		if not silent then
			fire(toggle.Callback, value)
		end
	end

	hoverable(hit, function()
		hovering = true
		refresh(text)
	end, function()
		hovering = false
		refresh(text)
	end)
	local consumed
	hit.MouseButton1Click:Connect(function()
		if consumed and consumed() then
			return
		end
		toggle:Set(not toggle.Value)
	end)

	local hotkeyName = options.KeybindName or (name == "Enabled" and self.Name) or name
	options.KeybindName = hotkeyName

	local _, color = addInlineControls(
		self,
		item,
		{ Color = options.Color, ColorAlpha = options.ColorAlpha, ColorCallback = options.ColorCallback },
		hotkeyName
	)
	toggle.Color = color
	toggle.Keybind = createBind(self, item, {
		Name = hotkeyName,
		Mode = true,
		Art = true,
		Icon = options.Icon,
		Fire = function(active)
			toggle:Set(active)
		end,
		Press = function()
			toggle:Set(not toggle.Value)
		end,
		State = function()
			return toggle.Value
		end,
	})
	consumed = toggle.Keybind:Attach(hit)
	if options.Keybind ~= nil then
		toggle.Keybind:SetKey(options.Keybind, true)
		if options.KeybindMode then
			toggle.Keybind:SetMode(options.KeybindMode, true)
		end
	end
	toggle.Keybind:Lit(toggle.Value)
	render(false)
	local flag = register(self, toggle, options, item)
	if flag then
		registerBind(win, flag, toggle.Keybind)
		if toggle.Color then
			win.Flags[flag .. "/Color"] = toggle.Color
		end
	end
	return toggle
end

function Section:Label(options)
	local name = options.Name or options.Text
	local item = self:_item(Metrics.Row, "Label", name, false)
	local text = label(item.Frame, { Text = name, Truncate = Enum.TextTruncate.AtEnd, Fit = true })
	item.Label = text
	local object = { Item = item, Instance = text }
	function object:Set(value)
		setText(text, value)
	end
	object.Keybind, object.Color = addInlineControls(self, item, options, name)
	extend(self, object, options, item)
	return object
end

function Section:Divider()
	local item = self:_item(Metrics.DividerH, "Divider", nil, false)
	new(
		"Frame",
		{ Bg = "Element", Position = Offset(1, 1), Size = Dim2(1, -2, 1, -2), Radius = FULL, Border = "Outline" },
		item.Frame
	)
	return item
end

function Section:Keybind(options)
	local item = self:_item(Metrics.Row, "Keybind", options.Name)
	item.Label = label(item.Frame, { Text = options.Name, Truncate = Enum.TextTruncate.AtEnd, Fit = true })
	local object = attachKeybind(
		self,
		item,
		{ Key = options.Default, Mode = options.Mode, Name = options.Name, OnPress = options.Callback, Hotkey = options.Hotkey }
	)
	object.Item = item
	register(self, object, options, item)
	return object
end

function Section:Colorpicker(options)
	local item = self:_item(Metrics.Row, "Colorpicker", options.Name, options.Indexed)
	item.Label = label(item.Frame, { Text = options.Name, Truncate = Enum.TextTruncate.AtEnd, Fit = true })
	local object = attachColor(self, item, options)
	object.Item = item
	register(self, object, options, item)
	return object
end

local function trackWidth(win)
	return win.ColumnW - Metrics.Pad * 2 - 2
end

local function makeTrack(parent)
	local track = new("Frame", {
		Bg = "Element",
		Position = Offset(1, Metrics.TrackY + 1),
		Size = Dim2(1, -2, 0, Metrics.TrackH - 2),
		Radius = FULL,
		Border = "Outline",
	}, parent)
	addGradient(track)
	local fill = new("Frame", { Name = "Fill", Bg = "Accent", Radius = FULL, Size = Dim2(0, 0, 1, 0) }, track)
	addGradient(fill)
	local hit = new(
		"TextButton",
		TouchOnly and { Position = Offset(-8, Metrics.Row + 1), Size = Dim2(1, 16, 0, Metrics.Row + 6), ZIndex = 4 }
			or { Position = Offset(-4, Metrics.Row), Size = Dim2(1, 8, 0, Metrics.Row + 1), ZIndex = 4 },
		parent
	)
	return track, fill, hit
end

local function makeKnob(track)
	return new(
		"Frame",
		{ Name = "Knob", Bg = "Text", Size = Offset(Metrics.Knob, Metrics.Knob), Radius = FULL, ZIndex = 3 },
		track
	)
end

local function knobPixels(alpha, width)
	return round(Metrics.TrackInset + alpha * (width - Metrics.TrackInset * 2))
end

local function placeKnob(knob, pixels, animated)
	place(
		knob,
		"Position",
		Offset(pixels - floor(Metrics.Knob / 2), floor((Metrics.TrackH - 2 - Metrics.Knob) / 2)),
		animated,
		"Follow"
	)
end

local function alphaAt(track, point)
	local inset = Metrics.TrackInset
	return clamp01((point.X - track.AbsolutePosition.X - inset) / (track.AbsoluteSize.X - inset * 2))
end

local BIND_W, BIND_PAD, BIND_GAP, BIND_HEAD = 198, 7, 4, 31

local function spotToString(spot)
	return string.format(
		"%.4f,%d,%.4f,%d",
		spot.X.Scale,
		floor(spot.X.Offset + 0.5),
		spot.Y.Scale,
		floor(spot.Y.Offset + 0.5)
	)
end

local function spotFromString(text)
	if type(text) ~= "string" then
		return nil
	end
	local a, b, c, d = string.match(text, "^(%-?[%d%.]+),(%-?%d+),(%-?[%d%.]+),(%-?%d+)$")
	if not a then
		return nil
	end
	return UDim2.new(tonumber(a), tonumber(b), tonumber(c), tonumber(d))
end

createBind = function(section, item, spec)
	local win = section.Window
	local limits = spec.Value
	local object = {
		Name = spec.Name or "Bind",
		Key = nil,
		Mode = "Toggle",
		Value = limits and (tonumber(limits.Default) or limits.Min) or 0,
		Live = false,
		Open = false,
		Hunting = false,
		Pad = false,
		PadSize = 100,
		PadRound = 100,
		PadSpot = nil,
		HasMode = spec.Mode == true,
		HasValue = limits ~= nil,
		Item = item,
		Section = section,
	}

	local function snapValue(number)
		number = math.clamp(number, limits.Min, limits.Max)
		if limits.Step > 0 then
			number = limits.Min + floor((number - limits.Min) / limits.Step + 0.5) * limits.Step
		end
		if limits.Dec > 0 then
			number = tonumber(string.format("%." .. limits.Dec .. "f", number)) or number
		end
		return math.clamp(number, limits.Min, limits.Max)
	end

	local function formatValue(number)
		local text = limits.Dec > 0 and string.format("%." .. limits.Dec .. "f", number)
			or string.format("%d", floor(number + 0.5))
		return text .. (limits.Suffix or "")
	end

	local function syncHotkey()
		if not object.Key then
			win:RemoveHotkey(object)
			return
		end
		win:SetHotkey(object, {
			Name = object.Name,
			Key = keyName(object.Key),
			Worth = limits and formatValue(object.Value) or nil,
			Lit = spec.State and spec.State() or false,
			Art = spec.Art == true,
			Press = function()
				object:Press()
			end,
		})
	end

	local pad
	local padLit, padHeld = false, false

	local function paintPad(animated)
		if not pad then
			return
		end
		place(pad.Frame, "BackgroundTransparency", (padLit or padHeld) and 0.22 or 0.4, animated ~= false, "Fast")
		refresh(pad.Text, animated ~= false and "Fast" or false)
	end

	local function layoutPad()
		if not pad then
			return
		end
		local baseSize, maxWidth = 13, 220
		local natural = pad.Text.TextBounds.X * baseSize / math.max(1, pad.Text.TextSize)
		local size = natural > maxWidth and math.max(9, floor(baseSize * maxWidth / natural)) or baseSize
		if pad.Text.TextSize ~= size then
			pad.Text.TextSize = size
		end
		local textWidth = math.min(math.ceil(natural * size / baseSize), maxWidth)
		local iconSpace = pad.Icon and 23 or 0
		pad.Frame.Size = Offset(24 + iconSpace + textWidth + 2, 38)
		pad.Text.Position = Offset(12 + iconSpace, 0)
		pad.Text.Size = Offset(textWidth + 2, 38)
		pad.Scale.Scale = object.PadSize / 100
		pad.Corner.CornerRadius = UDim.new(0, floor(38 * object.PadRound / 200 + 0.5))
	end

	local function buildPad()
		if pad then
			return
		end
		local frame = new("Frame", {
			Name = "BindPad",
			Bg = "Element",
			BackgroundTransparency = 0.4,
			AnchorPoint = Vec2(0.5, 0.5),
			Size = Offset(80, 38),
			Active = true,
			Visible = false,
			ZIndex = 850,
			Radius = 19,
			Border = "Outline",
		}, win.Screen)
		local scale = Instance.new("UIScale")
		scale.Parent = frame
		local icon
		if spec.Icon ~= nil and spec.Icon ~= false and spec.Icon ~= "" then
			icon = makeIcon(frame, spec.Icon, 16, "InactiveText", "Element", { Position = Offset(12, 11), ZIndex = 851 })
		end
		local text = label(frame, {
			Text = object.Name,
			TextSize = 13,
			Weight = Enum.FontWeight.Medium,
			RowH = 38,
			W = 600,
			ZIndex = 851,
			Fg = function()
				return (padLit or padHeld) and Current.Text or Current.InactiveText
			end,
		})
		text.TextYAlignment = Enum.TextYAlignment.Center
		text.TextWrapped = false
		pad = { Frame = frame, Text = text, Icon = icon, Scale = scale, Corner = frame:FindFirstChildOfClass("UICorner") }
		text:GetPropertyChangedSignal("TextBounds"):Connect(layoutPad)
		win.PadCount = (win.PadCount or 0) + 1
		object.PadSpot = object.PadSpot or UDim2.new(0.7, 0, 0.2, ((win.PadCount - 1) % 5) * 52)
		frame.Position = object.PadSpot
		layoutPad()

		local held, startPoint, startPos, dragged
		local function pointOf(input)
			if input.UserInputType == Enum.UserInputType.Touch then
				return Vec2(input.Position.X, input.Position.Y)
			end
			return UserInputService:GetMouseLocation()
		end

		local function act(pressed, wasDragged)
			if not spec.Mode then
				if not pressed and not wasDragged then
					spec.Fire(true)
				end
				return
			end
			if object.Mode == "Hold" then
				if object.Live ~= pressed then
					object.Live = pressed
					spec.Fire(pressed)
				end
				return
			end
			if not pressed and not wasDragged then
				object.Live = not object.Live
				spec.Fire(object.Live)
			end
		end
		frame.InputBegan:Connect(function(input)
			if held or not isClick(input) then
				return
			end
			held, startPoint, startPos, dragged = input, pointOf(input), frame.Position, false
			padHeld = true
			paintPad(true)
			act(true, false)
		end)
		table.insert(
			win.Connections,
			UserInputService.InputChanged:Connect(function(input)
				if not held then
					return
				end
				if held.UserInputType == Enum.UserInputType.Touch then
					if input ~= held then
						return
					end
				elseif input.UserInputType ~= Enum.UserInputType.MouseMovement then
					return
				end
				local delta = pointOf(held) - startPoint
				if not dragged then
					if delta.Magnitude < 8 then
						return
					end
					dragged = true
					act(false, true)
				end
				local size = win.Screen.AbsoluteSize
				local baseX, baseY = startPos.X.Scale * size.X, startPos.Y.Scale * size.Y
				local x = math.clamp(baseX + startPos.X.Offset + delta.X, 0, size.X)
				local y = math.clamp(baseY + startPos.Y.Offset + delta.Y, 0, size.Y)
				frame.Position =
					UDim2.new(startPos.X.Scale, floor(x - baseX + 0.5), startPos.Y.Scale, floor(y - baseY + 0.5))
			end)
		)
		table.insert(
			win.Connections,
			UserInputService.InputEnded:Connect(function(input)
				if not held then
					return
				end
				if input ~= held then
					if
						input.UserInputType ~= Enum.UserInputType.MouseButton1
						or held.UserInputType ~= Enum.UserInputType.MouseButton1
					then
						return
					end
				end
				local wasDragged = dragged
				held = nil
				padHeld = false
				if wasDragged then
					object.PadSpot = frame.Position
				end
				act(false, wasDragged)
				paintPad(true)
			end)
		)
		paintPad(false)
	end

	local function updatePad()
		local mobile = isMobile(win)
		if mobile and object.Pad then
			buildPad()
		end
		if pad then
			pad.Frame.Visible = mobile and object.Pad
		end
	end

	local menu
	local chipText, chipStroke, chipLine
	local modePill, modeHalf
	local modeLabels = {}
	local renderValue, renderPadSize, renderPadRound
	local padTrack, padKnob
	local lastGoal
	local captureConnection

	local function paintChip(animated)
		if not chipText then
			return
		end
		setText(chipText, object.Hunting and "..." or (object.Key and keyName(object.Key) or "None"))
		local preset = animated and "Fast" or false
		refresh(chipText, preset)
		refresh(chipStroke, preset)
		place(chipLine, "BackgroundTransparency", object.Hunting and 0.25 or 1, animated, "Fast")
	end

	local function paintMode(animated)
		if not modePill then
			return
		end
		place(modePill, "Position", Offset((object.Mode == "Hold" and modeHalf + BIND_GAP or 0) + 1, 1), animated, "Knob")
		for _, text in modeLabels do
			refresh(text, animated and "Fast" or false)
		end
	end

	local function paintPadSwitch(animated)
		if not padTrack then
			return
		end
		refresh(padTrack, animated and "Fast" or false)
		refresh(padKnob, animated and "Fast" or false)
		place(padKnob, "Position", Offset(object.Pad and 14 or 2, 2), animated, "Knob")
	end

	local function paintMenu(animated)
		paintChip(animated)
		paintMode(animated)
		paintPadSwitch(animated)
		if renderValue then
			renderValue(animated)
		end
		if renderPadSize then
			renderPadSize(animated)
		end
		if renderPadRound then
			renderPadRound(animated)
		end
	end

	local function layoutMenu()
		local y = BIND_HEAD + 1 + BIND_PAD
		for _, row in menu.Rows do
			row.Frame.Position = Offset(BIND_PAD, y)
			row.Frame.Visible = true
			y += row.Height + BIND_GAP
		end
		menu.Height = y - BIND_GAP + BIND_PAD + 1
		menu.Frame.Size = Offset(BIND_W, menu.Height)
	end

	local function targetPoint()
		local column = section.Column and section.Column.Scroll or item.Frame
		local cp, cs = column.AbsolutePosition, column.AbsoluteSize
		local rp, rs = item.Frame.AbsolutePosition, item.Frame.AbsoluteSize
		local origin, screen = win.Screen.AbsolutePosition, win.Screen.AbsoluteSize
		local height = menu.Height
		local x = cp.X + cs.X + 8
		if x + BIND_W > origin.X + screen.X - 8 then
			local left = cp.X - BIND_W - 8
			x = left >= origin.X + 8 and left or math.max(origin.X + 8, origin.X + screen.X - 8 - BIND_W)
		end
		local y = math.clamp(
			rp.Y + rs.Y * 0.5 - height * 0.5,
			origin.Y + 8,
			math.max(origin.Y + 8, origin.Y + screen.Y - height - 8)
		)
		return Vec2(x, y)
	end

	local function goalFor(point)
		local layer = toLayer(point)
		local viewport = win.Screen.AbsoluteSize
		return Offset(
			math.clamp(floor(layer.X), 8, math.max(8, viewport.X - BIND_W - 8)),
			math.clamp(floor(layer.Y), 8, math.max(8, viewport.Y - menu.Height - 8))
		)
	end

	local function follow()
		if not object.Open or win.ActivePopup ~= menu then
			return
		end
		local column = section.Column and section.Column.Scroll or item.Frame
		local rp, rs = item.Frame.AbsolutePosition, item.Frame.AbsoluteSize
		local centerY = rp.Y + rs.Y * 0.5
		local cp, cs = column.AbsolutePosition, column.AbsoluteSize
		if not win.Visible or not isShown(item.Frame) or centerY < cp.Y or centerY > cp.Y + cs.Y then
			win:ClosePopup()
			return
		end
		local goal = goalFor(targetPoint())
		if goal ~= lastGoal then
			lastGoal = goal
			snap(menu.Frame, "Position", goal)
		end
	end

	local function buildMenu()
		if menu then
			return
		end
		local inner = BIND_W - BIND_PAD * 2
		local wrapper = new("Frame", { Name = "BindMenu", Size = Offset(BIND_W, 120), Visible = false, Active = true }, win.Popups)
		local body = new("TextButton", {
			Bg = "Background",
			Size = Dim2(1, 0, 1, 0),
			Radius = Metrics.PopupRadius,
			Border = "Outline",
		}, wrapper)
		addShadow(body, "Large")
		menu = { Frame = wrapper, Fader = newFader(wrapper), Rows = {}, Height = 120 }
		menu.OnClose = function()
			object.Open = false
			Jobs[follow] = nil
			object:Hunt(false)
		end

		local head = new("Frame", { Bg = "Tab", Size = Offset(BIND_W, BIND_HEAD), Radius = Metrics.PopupRadius }, body)
		new("Frame", { Bg = "Tab", Position = Offset(0, BIND_HEAD - 8), Size = Offset(BIND_W, 8) }, head)
		local icon = makeIcon(head, "key", 13, "Accent", "Tab", { Position = Offset(0, floor((BIND_HEAD - 13) / 2)) })
		local title = label(head, {
			Text = object.Name,
			TextSize = 13,
			Weight = Enum.FontWeight.Bold,
			RowH = BIND_HEAD,
			Truncate = Enum.TextTruncate.AtEnd,
		})
		local function centerTitle()
			local width = math.min(math.ceil(title.TextBounds.X), BIND_W - 60)
			local x = floor((BIND_W - (13 + 7 + width)) / 2)
			icon.Root.Position = Offset(x, floor((BIND_HEAD - 13) / 2))
			title.Position = Offset(x + 20, title.Position.Y.Offset)
			title.Size = Offset(width + 2, BIND_HEAD)
		end
		title:GetPropertyChangedSignal("TextBounds"):Connect(centerTitle)
		centerTitle()
		new("Frame", { Bg = "Outline", Position = Offset(0, BIND_HEAD), Size = Offset(BIND_W, 1) }, body)

		local function addRow(height)
			local row = new("Frame", { Size = Offset(inner, height), Visible = false }, body)
			table.insert(menu.Rows, { Frame = row, Height = height })
			return row
		end

		local function addSlider(caption, minimum, maximum, get, set, format)
			local row = addRow(34)
			label(row, { Text = caption, Fg = "InactiveText", X = 1, W = 90 })
			local valueLabel = label(row, { Text = "", X = inner - 91, W = 90 })
			valueLabel.TextXAlignment = Enum.TextXAlignment.Right
			local track, fill, hit = makeTrack(row)
			local knob = makeKnob(track)
			local width = inner - 2
			local function render(animated)
				local current = get()
				local alpha = maximum == minimum and 0 or (current - minimum) / (maximum - minimum)
				local pixels = knobPixels(alpha, width)
				placeKnob(knob, pixels, animated)
				place(fill, "Size", Dim2(0, pixels, 1, 0), animated, "Follow")
				setText(valueLabel, format(current))
			end
			local function fromMouse(point)
				set(minimum + (maximum - minimum) * alphaAt(track, point))
			end
			hit.InputBegan:Connect(function(input)
				if not dragStart(input) then
					return
				end
				fromMouse(mousePos())
				beginDrag(fromMouse, nil, nil, input)
			end)
			render(false)
			return render
		end

		if isMobile(win) then
			local row = addRow(22)
			label(row, { Text = "Button", Fg = "InactiveText", X = 1, W = 80, RowH = 22 })
			padTrack = new("Frame", {
				Bg = function()
					return object.Pad and Current.Accent or Current.Element
				end,
				AnchorPoint = Vec2(1, 0.5),
				Position = Offset(inner - 1, 11),
				Size = Offset(26, 14),
				Radius = FULL,
				Border = "Outline",
			}, row)
			padKnob = new("Frame", {
				Bg = function()
					return object.Pad and Current.Text or Current.InactiveText
				end,
				Position = Offset(2, 2),
				Size = Offset(8, 8),
				Radius = FULL,
			}, padTrack)
			local switch = new("TextButton", { Size = Dim2(1, 0, 1, 0), ZIndex = 2 }, row)
			switch.MouseButton1Click:Connect(function()
				object:SetPad(not object.Pad)
			end)
			renderPadSize = addSlider("Size", 70, 150, function()
				return object.PadSize
			end, function(number)
				object:SetPadSize(number)
			end, function(number)
				return number .. "%"
			end)
			renderPadRound = addSlider("Round", 0, 100, function()
				return object.PadRound
			end, function(number)
				object:SetPadRound(number)
			end, function(number)
				return number .. "%"
			end)
		end

		do
			local row = addRow(22)
			label(row, { Text = "Bind", Fg = "InactiveText", X = 1, W = 50, RowH = 22 })
			local clear = new("TextButton", {
				AnchorPoint = Vec2(1, 0.5),
				Position = Offset(inner - 1, 11),
				Size = Offset(20, 20),
				Radius = Metrics.Radius,
				BackgroundTransparency = 0,
				ZIndex = 2,
			}, row)
			interactive(clear, "Background", "HoveredElement")
			centeredLabel(clear, 20, { Text = "×", TextSize = 14, RowH = 20, Fg = "InactiveText" })
			local chip = new("Frame", {
				Bg = "Element",
				Radius = Metrics.Radius,
				Border = "Outline",
				AnchorPoint = Vec2(1, 0.5),
				Position = Offset(inner - 26, 11),
				Size = Offset(100, 20),
			}, row)
			addGradient(chip)
			chipStroke = chip:FindFirstChildOfClass("UIStroke")
			bind(chipStroke, "Color", function()
				return object.Hunting and Current.Accent or Current.Outline
			end)
			chipText = centeredLabel(chip, 98, {
				Text = "None",
				RowH = 18,
				Fg = function()
					if object.Hunting then
						return Current.Accent
					end
					return object.Key and Current.Text or Current.InactiveText
				end,
			})
			chipLine = new("Frame", {
				Bg = "Accent",
				AnchorPoint = Vec2(0.5, 1),
				Position = Dim2(0.5, 0, 1, 0),
				Size = Dim2(1, 0, 0, 1),
				BackgroundTransparency = 1,
			}, chip)
			local fade = Instance.new("UIGradient")
			fade.Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1),
				NumberSequenceKeypoint.new(0.5, 0),
				NumberSequenceKeypoint.new(1, 1),
			})
			fade.Parent = chipLine
			local chipHit = new("TextButton", { Size = Dim2(1, 0, 1, 0), ZIndex = 3 }, chip)
			interactive(chip, "Element", nil, nil, chipHit)
			chipHit.MouseButton1Click:Connect(function()
				object:Hunt(not object.Hunting)
			end)
			clear.MouseButton1Click:Connect(function()
				if object.Hunting then
					object:Hunt(false)
				end
				if object.Key then
					object:SetKey(nil)
				end
			end)
		end

		if limits then
			renderValue = addSlider("Value", limits.Min, limits.Max, function()
				return object.Value
			end, function(number)
				object:SetValue(number)
			end, formatValue)
		end

		if object.HasMode then
			local row = addRow(24)
			modeHalf = floor((inner - BIND_GAP) / 2)
			modePill = new("Frame", {
				Bg = "Accent",
				Position = Offset(1, 1),
				Size = Offset(modeHalf - 2, 22),
				Radius = Metrics.Radius,
				Border = "Outline",
			}, row)
			addGradient(modePill)
			for index, mode in { "Toggle", "Hold" } do
				local button = new("TextButton", {
					Position = Offset((index - 1) * (modeHalf + BIND_GAP), 0),
					Size = Offset(modeHalf, 24),
					ZIndex = 2,
				}, row)
				modeLabels[mode] = centeredLabel(button, modeHalf, {
					Text = mode,
					RowH = 24,
					Fg = function()
						return object.Mode == mode and Current.Text or Current.InactiveText
					end,
				})
				button.MouseButton1Click:Connect(function()
					object:SetMode(mode)
				end)
			end
		end
	end

	function object:SetKey(key, quiet)
		if type(key) == "string" then
			key = parseKey(key)
		end
		if typeof(key) ~= "EnumItem" or key == Enum.KeyCode.Unknown then
			key = nil
		end
		if object.Key == key then
			return
		end
		if object.Live and not quiet then
			object.Live = false
			spec.Fire(false)
		end
		object.Key = key
		paintChip(true)
		syncHotkey()
	end
	object.Set = object.SetKey

	function object:SetMode(mode, quiet)
		if type(mode) ~= "string" then
			return
		end
		mode = string.upper(string.sub(mode, 1, 1)) .. string.lower(string.sub(mode, 2))
		if mode ~= "Toggle" and mode ~= "Hold" then
			return
		end
		if object.Mode == mode then
			return
		end
		if object.Live and not quiet then
			object.Live = false
			spec.Fire(false)
		end
		object.Mode = mode
		paintMode(true)
	end

	function object:SetValue(number)
		if not limits then
			return
		end
		number = snapValue(tonumber(number) or limits.Min)
		if object.Value == number then
			return
		end
		object.Value = number
		if renderValue then
			renderValue(true)
		end
		if object.Key then
			syncHotkey()
		end
	end

	function object:SetPad(on)
		on = on == true
		if object.Pad == on then
			return
		end
		object.Pad = on
		paintPadSwitch(true)
		updatePad()
	end

	function object:SetPadSize(number)
		number = math.clamp(floor((tonumber(number) or 100) / 5 + 0.5) * 5, 70, 150)
		if object.PadSize == number then
			return
		end
		object.PadSize = number
		if renderPadSize then
			renderPadSize(true)
		end
		layoutPad()
	end

	function object:SetPadRound(number)
		number = math.clamp(floor((tonumber(number) or 100) / 5 + 0.5) * 5, 0, 100)
		if object.PadRound == number then
			return
		end
		object.PadRound = number
		if renderPadRound then
			renderPadRound(true)
		end
		layoutPad()
	end

	function object:SetPadSpot(spot)
		if typeof(spot) ~= "UDim2" then
			return
		end
		object.PadSpot = spot
		if pad then
			pad.Frame.Position = spot
		end
	end

	function object:Sync(active)
		object.Live = active and true or false
	end

	function object:Lit(active)
		active = active and true or false
		padLit = active
		win:SetHotkeyLit(object, active)
		paintPad(true)
	end

	function object:Press()
		if spec.Press then
			spec.Press()
		elseif spec.Mode then
			object.Live = not object.Live
			spec.Fire(object.Live)
		else
			spec.Fire(true)
		end
	end

	function object:Hunt(on)
		on = on and true or false
		if on == object.Hunting then
			return
		end
		object.Hunting = on
		if on then
			local listening = win.Listening
			if listening then
				win.Listening = nil
				listening.Listening = false
				listening.Refresh()
			end
			win.Capturing = object
			captureConnection = UserInputService.InputBegan:Connect(function(input)
				if input.UserInputType ~= Enum.UserInputType.Keyboard or input.KeyCode == Enum.KeyCode.Unknown then
					return
				end
				local code = input.KeyCode
				object:Hunt(false)
				object:SetKey(code ~= Enum.KeyCode.Escape and code or nil)
			end)
		else
			if captureConnection then
				captureConnection:Disconnect()
				captureConnection = nil
			end

			task.defer(function()
				if win.Capturing == object and not object.Hunting then
					win.Capturing = nil
				end
			end)
		end
		paintChip(true)
	end

	function object:SetOpen(open)
		open = open and true or false
		if open == object.Open then
			return
		end
		if open then
			buildMenu()
			layoutMenu()
			paintMenu(false)
			local point = targetPoint()
			if not win:_openPopup(menu, item.Frame, point) then
				return
			end
			object.Open = true
			lastGoal = goalFor(point)
			Jobs[follow] = true
		elseif menu and win.ActivePopup == menu then
			win:ClosePopup()
		end
	end

	local lastFlip = 0
	function object:Flip()
		local now = os.clock()
		if now - lastFlip < 0.2 then
			return false
		end
		lastFlip = now
		if object.Open then
			if menu and inside(menu.Frame, mousePos(), 2) then
				return false
			end
			object:SetOpen(false)
			return true
		end
		object:SetOpen(true)
		return true
	end

	function object:Attach(button, plain)
		button.MouseButton2Click:Connect(function()
			object:Flip()
		end)
		if plain then
			return function()
				return false
			end
		end
		return attachLongPress(win, button, function()
			object:Flip()
		end)
	end

	local function matches(input)
		local key = object.Key
		return key ~= nil and (key == input.KeyCode or key == input.UserInputType)
	end

	function object:_pressed(input)
		if not matches(input) then
			return
		end
		if not spec.Mode then
			spec.Fire(true)
			return
		end
		if object.Mode == "Hold" then
			if object.Live then
				return
			end
			object.Live = true
			spec.Fire(true)
		else
			object.Live = not object.Live
			spec.Fire(object.Live)
		end
	end

	function object:_released(input)
		if not spec.Mode or object.Mode ~= "Hold" or not object.Live or not matches(input) then
			return
		end
		object.Live = false
		spec.Fire(false)
	end

	table.insert(win.FnBinds, object)
	if spec.State then
		object:Sync(spec.State())
	end
	return object
end

registerBind = function(win, flag, object)
	local function add(suffix, get, set)
		win.Flags[flag .. suffix] = { Proxy = { Get = get, Set = set } }
	end
	add("/Key", function()
		return { Key = object.Key and object.Key.Name or false, Mode = object.Mode }
	end, function(data)
		if type(data) ~= "table" then
			data = { Key = data }
		end
		if data.Mode then
			object:SetMode(data.Mode, true)
		end
		object:SetKey(data.Key and parseKey(data.Key) or nil, true)
	end)
	if object.HasValue then
		add("/BindValue", function()
			return object.Value
		end, function(value)
			object:SetValue(value)
		end)
	end
	add("/Pad", function()
		return object.Pad
	end, function(value)
		object:SetPad(value == true)
	end)
	add("/PadSize", function()
		return object.PadSize
	end, function(value)
		object:SetPadSize(value)
	end)
	add("/PadRound", function()
		return object.PadRound
	end, function(value)
		object:SetPadRound(value)
	end)
	add("/PadSpot", function()
		return object.PadSpot and spotToString(object.PadSpot) or nil
	end, function(value)
		object:SetPadSpot(spotFromString(value))
	end)
end

function Section:Slider(options)
	local item = self:_item(Metrics.SliderH, "Slider", options.Name)
	local caption = label(item.Frame, { Text = options.Name, Truncate = Enum.TextTruncate.AtEnd, Fit = true })
	item.Label = caption
	local minimum, maximum = options.Min or 0, options.Max or 100
	local decimals, suffix = options.Decimals or 0, options.Suffix or ""
	local slider = { Value = minimum, Item = item, Callback = options.Callback }
	local chip, chipText = makeChip(item.Frame, "", true, Metrics.ValueChipH)
	chip.Position = Dim2(1, -1, 0, 0)
	local apply, fit = fitChip(chip, chipText, 24, function(width)
		caption.Size = Dim2(1, -(width + Metrics.Gap) - (item.LabelX or 0), 0, Metrics.Row)
	end)
	local track, fill, hit = makeTrack(item.Frame)
	local knob = makeKnob(track)

	local function render(animated)
		local alpha = maximum == minimum and 0 or (slider.Value - minimum) / (maximum - minimum)
		local pixels = knobPixels(alpha, trackWidth(self.Window))
		placeKnob(knob, pixels, animated)
		place(fill, "Size", Dim2(0, pixels, 1, 0), animated, "Follow")
	end

	function slider:Set(value, silent, animated)
		local step = 10 ^ -decimals
		value = math.clamp(floor(value / step + 0.5) * step, minimum, maximum)
		local changed = value ~= slider.Value
		slider.Value = value
		setText(chipText, formatNumber(value, decimals) .. suffix)
		render(animated ~= false)
		if changed and not silent then
			fire(slider.Callback, value)
		end
	end

	makeEditable(chip, chipText, function()
		return formatNumber(slider.Value, decimals)
	end, function(number)
		slider:Set(number)
	end, apply, fit)

	local function fromMouse(point)
		slider:Set(minimum + (maximum - minimum) * alphaAt(track, point))
	end
	hit.InputBegan:Connect(function(input)
		if not dragStart(input) then
			return
		end
		fromMouse(mousePos())
		beginDrag(fromMouse, nil, nil, input)
	end)

	table.insert(self.Window.ResizeJobs, function()
		render(false)
	end)
	slider:Set(options.Default or minimum, true, false)

	local original
	slider.Keybind = createBind(self, item, {
		Name = options.KeybindName or options.Name,
		Mode = true,
		Art = true,
		Icon = options.Icon,
		Value = {
			Min = minimum,
			Max = maximum,
			Step = 10 ^ -decimals,
			Dec = decimals,
			Suffix = suffix,
			Default = slider.Value,
		},
		Fire = function(active)
			local keybind = slider.Keybind
			if active then
				if original == nil then
					original = slider.Value
				end
				slider:Set(keybind.Value)
			elseif original ~= nil then
				slider:Set(original)
				original = nil
			end
			keybind:Lit(original ~= nil)
		end,
		State = function()
			return original ~= nil
		end,
	})
	local menuHit = new("TextButton", { Size = Dim2(1, 0, 0, Metrics.Row), ZIndex = 0 }, item.Frame)
	slider.Keybind:Attach(menuHit)
	hit.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton2 then
			slider.Keybind:Flip()
		end
	end)
	local flag = register(self, slider, options, item)
	if flag then
		registerBind(self.Window, flag, slider.Keybind)
	end
	return slider
end

function Section:Progress(options)
	local item = self:_item(Metrics.SliderH, "Progress", options.Name, false)
	local caption = label(item.Frame, { Text = options.Name, Truncate = Enum.TextTruncate.AtEnd, Fit = true })
	item.Label = caption
	local minimum, maximum = options.Min or 0, options.Max or 100
	local decimals, suffix = options.Decimals or 0, options.Suffix or ""
	local progress = { Value = minimum, Item = item }
	local chip, chipText = makeChip(item.Frame, "", true, Metrics.ValueChipH)
	chip.Position = Dim2(1, -1, 0, 0)
	fitChip(chip, chipText, 24, function(width)
		caption.Size = Dim2(1, -(width + Metrics.Gap) - (item.LabelX or 0), 0, Metrics.Row)
	end)
	local _, fill, hit = makeTrack(item.Frame)
	hit:Destroy()

	function progress:Set(value, animated)
		value = math.clamp(value, minimum, maximum)
		progress.Value = value
		local alpha = maximum == minimum and 0 or (value - minimum) / (maximum - minimum)
		if options.Percent then
			setText(chipText, formatNumber(alpha * 100, 0) .. "%")
		else
			setText(chipText, formatNumber(value, decimals) .. suffix)
		end
		place(fill, "Size", Dim2(alpha, 0, 1, 0), animated ~= false, "Smooth")
	end

	function progress:Get()
		return progress.Value
	end

	progress:Set(options.Default or minimum, false)
	extend(self, progress, options, item)
	return progress
end

function Section:RangeSlider(options)
	local item = self:_item(Metrics.SliderH, "Range Slider", options.Name)
	local caption = label(item.Frame, { Text = options.Name, Truncate = Enum.TextTruncate.AtEnd, Fit = true })
	item.Label = caption
	local minimum, maximum = options.Min or 0, options.Max or 100
	local decimals, suffix = options.Decimals or 0, options.Suffix or ""
	local default = options.Default or { minimum, maximum }
	local range = { Value = { default[1], default[2] }, Item = item, Callback = options.Callback }
	local highChip, highText = makeChip(item.Frame, "", true, Metrics.ValueChipH)
	local lowChip, lowText = makeChip(item.Frame, "", true, Metrics.ValueChipH)
	highChip.Position = Dim2(1, -1, 0, 0)
	local highWidth, lowWidth = 24, 24
	local function layoutChips()
		lowChip.Position = Dim2(1, -(highWidth + Metrics.ChipGap + 1), 0, 0)
		caption.Size =
			Dim2(1, -(highWidth + lowWidth + Metrics.ChipGap + Metrics.Gap) - (item.LabelX or 0), 0, Metrics.Row)
	end
	local applyHigh, fitHigh = fitChip(highChip, highText, 24, function(width)
		highWidth = width
		layoutChips()
	end)
	local applyLow, fitLow = fitChip(lowChip, lowText, 24, function(width)
		lowWidth = width
		layoutChips()
	end)
	local track, fill, hit = makeTrack(item.Frame)
	local lowKnob, highKnob = makeKnob(track), makeKnob(track)

	local function alphaOf(value)
		return (value - minimum) / (maximum - minimum)
	end

	local function render(animated)
		local width = trackWidth(self.Window)
		local low, high = knobPixels(alphaOf(range.Value[1]), width), knobPixels(alphaOf(range.Value[2]), width)
		placeKnob(lowKnob, low, animated)
		placeKnob(highKnob, high, animated)
		place(fill, "Position", Dim2(0, low, 0, 0), animated, "Follow")
		place(fill, "Size", Dim2(0, high - low, 1, 0), animated, "Follow")
	end

	function range:Set(value, silent, animated)
		range.Value = { math.min(value[1], value[2]), math.max(value[1], value[2]) }
		setText(lowText, formatNumber(range.Value[1], decimals) .. suffix)
		setText(highText, formatNumber(range.Value[2], decimals) .. suffix)
		render(animated ~= false)
		if not silent then
			fire(range.Callback, range.Value)
		end
	end

	local function snapped(value)
		local step = 10 ^ -decimals
		return math.clamp(floor(value / step + 0.5) * step, minimum, maximum)
	end

	makeEditable(lowChip, lowText, function()
		return formatNumber(range.Value[1], decimals)
	end, function(number)
		range:Set({ math.min(snapped(number), range.Value[2]), range.Value[2] })
	end, applyLow, fitLow)
	makeEditable(highChip, highText, function()
		return formatNumber(range.Value[2], decimals)
	end, function(number)
		range:Set({ range.Value[1], math.max(snapped(number), range.Value[1]) })
	end, applyHigh, fitHigh)

	local active = 1
	local function valueAt(point)
		return snapped(minimum + (maximum - minimum) * alphaAt(track, point))
	end
	local function fromMouse(point)
		local value, nextValue = valueAt(point), { range.Value[1], range.Value[2] }
		if active == 1 then
			nextValue[1] = math.min(value, nextValue[2])
		else
			nextValue[2] = math.max(value, nextValue[1])
		end
		range:Set(nextValue)
	end
	hit.InputBegan:Connect(function(input)
		if not dragStart(input) then
			return
		end
		local point = mousePos()
		local value = valueAt(point)
		active = math.abs(value - range.Value[1]) <= math.abs(value - range.Value[2]) and 1 or 2
		fromMouse(point)
		beginDrag(fromMouse, nil, nil, input)
	end)

	table.insert(self.Window.ResizeJobs, function()
		render(false)
	end)
	range:Set(range.Value, true, false)
	register(self, range, options, item)
	return range
end

local function buildDropdown(win, parent, options)
	local rowH = TouchOnly and 30 or Metrics.ListRowH
	local dropdown = {
		Options = options.Options or {},
		Multi = options.Multi == true,
		Open = false,
		Value = options.Multi and {} or options.Default,
		Callback = options.Callback,
	}
	if options.Multi and options.Default then
		for _, value in options.Default do
			dropdown.Value[value] = true
		end
	end

	local input = new("TextButton", {
		Position = Offset(1, (options.Y or 0) + 1),
		Size = Dim2(1, -2, 0, Metrics.InputH - 2),
		Radius = Metrics.Radius,
		BackgroundTransparency = 0,
	}, parent)
	interactive(input, "Element")
	addGradient(input)
	local stroke = new("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Thickness = 1 }, input)
	bind(stroke, "Color", function()
		return dropdown.Open and Current.Accent or Current.Outline
	end)
	local value = label(input, {
		Fg = "InactiveText",
		TextSize = 13,
		X = 7,
		RowH = Metrics.InputH - 2,
		Right = 28,
		Truncate = Enum.TextTruncate.AtEnd,
	})
	makeIcon(input, "layout", 14, "InactiveText", "Element", { AnchorPoint = Vec2(1, 0), Position = Dim2(1, -5, 0, 5) })

	local panel = new("TextButton", {
		Bg = "Background",
		BackgroundTransparency = 1,
		Radius = Metrics.Radius,
		Visible = false,
		Size = Offset(10, 0),
	}, win.Dropdowns)
	local panelStroke =
		new("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Thickness = 1, Transparency = 1 }, panel)
	bind(panelStroke, "Color", "Outline")
	local list =
		new("ScrollingFrame", { Size = Dim2(1, 0, 1, 0), ScrollBarThickness = 0, CanvasSize = Offset(0, 0) }, panel)
	local rows, panelH, flipped = {}, 0, false
	local emptyText = label(panel, {
		Fg = "InactiveText",
		Text = options.Empty or "No options",
		TextSize = 13,
		X = 9,
		RowH = rowH,
		Right = 8,
		TextTransparency = 1,
	})
	dropdown.Reveal = 0

	local function isSelected(option)
		if dropdown.Multi then
			return dropdown.Value[option] == true
		end
		return dropdown.Value == option
	end

	local function caption()
		if not dropdown.Multi then
			return dropdown.Value and tostring(dropdown.Value) or "None"
		end
		local names = {}
		for _, option in dropdown.Options do
			if dropdown.Value[option] then
				table.insert(names, tostring(option))
			end
		end
		return #names > 0 and table.concat(names, ", ") or "None"
	end

	local function applyRow(row)
		local reveal = dropdown.Reveal
		row.Button.BackgroundTransparency = 1 - math.max(row.Sel, row.Hov) * reveal
		row.Bar.BackgroundTransparency = 1 - row.Sel * reveal
		row.Text.TextTransparency = 1 - reveal
	end

	local function applyReveal()
		local reveal = dropdown.Reveal
		panel.BackgroundTransparency = 1 - reveal
		panelStroke.Transparency = 1 - reveal
		emptyText.TextTransparency = 1 - reveal
		for _, row in rows do
			applyRow(row)
		end
	end

	local function paint(animated)
		local preset = animated and "Fast" or false
		for _, row in rows do
			local selected = isSelected(row.Option)
			if animated then
				animate(row, "Sel", selected and 1 or 0, "Fast", {
					Step = function()
						applyRow(row)
					end,
				})
			else
				snap(row, "Sel", selected and 1 or 0)
				applyRow(row)
			end
			place(row.Text, "Position", Offset(selected and 17 or 8, row.TextY), animated, "Smooth")
			refresh(row.Text, preset)
			refresh(row.Button, preset)
		end
		setText(value, caption())
	end

	local function rebuild()
		for _, row in rows do
			row.Button:Destroy()
		end
		rows = {}
		local count = #dropdown.Options
		for index, option in dropdown.Options do
			local row = { Option = option, Sel = 0, Hov = 0, Hovering = false }
			row.Button = new("TextButton", {
				Bg = function()
					return row.Hovering and Current.Inline or Current.Tab
				end,
				BackgroundTransparency = 1,
				Position = Offset(0, (index - 1) * rowH),
				Size = Dim2(1, 0, 0, rowH),
				Radius = (index == 1 or index == count) and Metrics.Radius or nil,
			}, list)
			row.Bar = new(
				"Frame",
				{ Bg = "Accent", BackgroundTransparency = 1, Position = Offset(7, floor((rowH - 12) / 2)), Size = Offset(2, 12) },
				row.Button
			)
			row.Text = label(row.Button, {
				Text = tostring(option),
				X = 8,
				TextSize = 13,
				RowH = rowH,
				Right = 18,
				Truncate = Enum.TextTruncate.AtEnd,
				TextTransparency = 1,
				Fg = function()
					return isSelected(option) and Current.Text or Current.InactiveText
				end,
			})
			row.TextY = row.Text.Position.Y.Offset
			local function step()
				applyRow(row)
			end
			hoverable(row.Button, function()
				row.Hovering = true
				refresh(row.Button)
				animate(row, "Hov", 1, "Fast", { Step = step })
			end, function()
				row.Hovering = false
				refresh(row.Button)
				animate(row, "Hov", 0, "Fast", { Step = step })
			end)
			row.Button.MouseButton1Click:Connect(function()
				if dropdown.Multi then
					dropdown.Value[option] = not dropdown.Value[option] or nil
					paint(true)
					fire(dropdown.Callback, dropdown.Value)
				else
					dropdown:Set(option)
					dropdown:Toggle(false)
				end
			end)
			table.insert(rows, row)
		end
		list.CanvasSize = Offset(0, count * rowH)
		emptyText.Visible = count == 0
		paint(false)
	end

	local function measure()
		local fitRows = math.max(2, floor(win.Screen.AbsoluteSize.Y * 0.55 / rowH))
		panelH = math.clamp(#dropdown.Options, 1, math.min(options.MaxRows or 10, fitRows)) * rowH
	end

	local function follow()
		local p, s = input.AbsolutePosition, input.AbsoluteSize
		local screen = win.Screen.AbsolutePosition.Y + win.Screen.AbsoluteSize.Y
		flipped = p.Y + s.Y + 6 + panelH > screen - 8 and p.Y - 6 - panelH > win.Screen.AbsolutePosition.Y + 8
		local goal = toLayer(Vec2(p.X, flipped and p.Y - 6 or p.Y + s.Y + 6))
		panel.AnchorPoint = flipped and Vec2(0, 1) or Vec2(0, 0)
		panel.Position = Offset(goal.X, goal.Y)
	end
	dropdown.Follow = follow

	function dropdown:Toggle(open)
		if open == nil then
			open = not dropdown.Open
		end
		if open == dropdown.Open then
			return
		end
		dropdown.Open = open
		refresh(stroke)
		local width = input.AbsoluteSize.X
		if open then
			if win.OpenDropdown and win.OpenDropdown ~= dropdown then
				win.OpenDropdown:Toggle(false)
			end
			win.OpenDropdown = dropdown
			measure()
			follow()
			panel.Visible = true
			panel.Size = Offset(width, panelH)
			animate(dropdown, "Reveal", 1, "Fast", { Step = applyReveal })
			local selectedIndex = not dropdown.Multi and table.find(dropdown.Options, dropdown.Value)
			local furthest = math.max(0, #dropdown.Options * rowH - panelH)
			list.CanvasPosition = Vec2(
				0,
				selectedIndex
						and math.clamp(
							floor((selectedIndex - 1) * rowH - (panelH - rowH) / 2),
							0,
							furthest
						)
					or 0
			)
			for index, row in rows do
				local y = (index - 1) * rowH
				row.Button.Position = Offset(0, y + 6)
				task.delay(math.min(index, 10) * 0.012, function()
					if row.Button.Parent then
						place(row.Button, "Position", Offset(0, y), dropdown.Open, "Smooth")
					end
				end)
			end
		else
			if win.OpenDropdown == dropdown then
				win.OpenDropdown = nil
			end
			animate(dropdown, "Reveal", 0, "Fast", {
				Step = applyReveal,
				Done = function()
					panel.Visible = false
				end,
			})
		end
	end

	function dropdown:Set(newValue, silent)
		if dropdown.Multi then
			dropdown.Value = {}
			for _, option in newValue do
				dropdown.Value[option] = true
			end
		else
			dropdown.Value = newValue
		end
		paint(true)
		if not silent then
			fire(dropdown.Callback, dropdown.Multi and dropdown.Value or newValue)
		end
	end

	function dropdown:SetOptions(newOptions)
		dropdown.Options = newOptions
		rebuild()
		if dropdown.Open then
			measure()
			panel.Size = Offset(input.AbsoluteSize.X, panelH)
		end
	end

	dropdown.Input, dropdown.Panel = input, panel
	input.MouseButton1Click:Connect(function()
		if win.DropdownClosedBy == input and os.clock() - win.DropdownClosedAt < 0.25 then
			return
		end
		dropdown:Toggle()
	end)
	rebuild()
	return dropdown
end

function Section:Dropdown(options)
	local item = self:_item(Metrics.DropdownH, "Dropdown", options.Name)
	item.Label = label(item.Frame, { Text = options.Name, Truncate = Enum.TextTruncate.AtEnd, Fit = true })
	options.Y = Metrics.DropdownH - Metrics.InputH
	local dropdown = buildDropdown(self.Window, item.Frame, options)
	dropdown.Item = item
	register(self, dropdown, options, item)
	return dropdown
end

function Section:Button(options)
	local item = self:_item(Metrics.ButtonH, "Button", options.Name)
	local win = self.Window
	local button = new("TextButton", {
		Position = Offset(1, 1),
		Size = Dim2(1, -2, 0, Metrics.ButtonH - 2),
		Radius = Metrics.Radius,
		Border = "Outline",
		BackgroundTransparency = 0,
	}, item.Frame)
	interactive(button, "Element", "HoveredElement", "Inline")
	addGradient(button)
	local _, setWidth =
		centeredLabel(button, trackWidth(win), { Text = options.Name, TextSize = 13, RowH = Metrics.ButtonH - 2 })
	table.insert(win.ResizeJobs, function()
		setWidth(trackWidth(win))
	end)
	local object = { Item = item, Instance = button, Callback = options.Callback }

	object.Keybind = createBind(self, item, {
		Name = options.KeybindName or options.Name,
		Mode = false,
		Art = false,
		Icon = options.Icon,
		Fire = function(active)
			if active then
				fire(object.Callback)
			end
		end,
	})
	local consumed = object.Keybind:Attach(button)
	button.MouseButton1Click:Connect(function()
		if consumed() then
			return
		end
		fire(object.Callback)
	end)
	extend(self, object, options, item)
	if not options.NoSave then
		local base = options.Flag or (self.Tab.Name .. "/" .. self.Name .. "/" .. tostring(options.Name or item.Kind))
		local flag = uniqueFlag(win, base, "/Key")
		win.Flags[flag] = { Proxy = {
			Get = function() end,
			Set = function() end,
		} }
		registerBind(win, flag, object.Keybind)
	end
	return object
end

function Section:Textbox(options)
	local item = self:_item(Metrics.InputH, "Textbox", options.Name or options.Placeholder)
	local frame = new("Frame", {
		Bg = "Element",
		Position = Offset(1, 1),
		Size = Dim2(1, -2, 0, Metrics.InputH - 2),
		Radius = Metrics.Radius,
		Border = "Outline",
	}, item.Frame)
	addGradient(frame)
	local box = new("TextBox", {
		Fg = "Text",
		PlaceholderText = options.Placeholder or options.Name or "",
		Text = options.Default or "",
		TextSize = 13,
		Position = Offset(7, capOffset(Metrics.InputH - 2, 13)),
		Size = Dim2(1, -14, 0, 18),
		ClearTextOnFocus = false,
	}, frame)
	bind(box, "PlaceholderColor3", "InactiveText")
	local object = { Item = item, Instance = box, Value = box.Text, Callback = options.Callback }
	function object:Set(text, silent)
		box.Text = text
		object.Value = text
		if not silent then
			fire(object.Callback, text)
		end
	end
	local stroke = frame:FindFirstChildOfClass("UIStroke")
	local focused = false
	bind(stroke, "Color", function()
		return focused and Current.Accent or Current.Outline
	end)
	box.Focused:Connect(function()
		focused = true
		refresh(stroke)
	end)
	box.FocusLost:Connect(function()
		focused = false
		refresh(stroke)
		object:Set(box.Text)
	end)
	register(self, object, options, item)
	return object
end

function Section:Listbox(options)
	local height = options.Height or 177
	local item = self:_item(height, "Listbox", options.Name, false)
	local frame = new("ScrollingFrame", {
		Bg = "Inline",
		Position = Offset(1, 1),
		Size = Dim2(1, -2, 0, height - 2),
		Radius = Metrics.Radius,
		Border = "Outline",
		ScrollBarThickness = 0,
		CanvasSize = Offset(0, 0),
	}, item.Frame)
	local listbox = { Options = {}, Value = nil, Item = item, Callback = options.Callback }
	local rows = {}
	local emptyText = label(frame, {
		Fg = "InactiveText",
		Text = options.Empty or "Nothing here yet",
		TextSize = 13,
		X = 10,
		Y = 2,
		RowH = Metrics.ListRowH,
		Right = 8,
	})

	local function paint(animated)
		local preset = animated and "Fast" or false
		for _, row in rows do
			local selected = listbox.Value == row.Option
			refresh(row.Text, preset)
			place(row.Text, "Position", Offset(selected and 17 or 8, row.TextY), animated, "Smooth")
			place(row.Bar, "BackgroundTransparency", selected and 0 or 1, animated, "Fast")
		end
	end

	function listbox:Set(value, silent)
		listbox.Value = value
		paint(true)
		if not silent then
			fire(listbox.Callback, value)
		end
	end

	function listbox:SetOptions(optionsList)
		for _, row in rows do
			row.Button:Destroy()
		end
		rows, listbox.Options = {}, optionsList
		for index, option in optionsList do
			local row = { Option = option }
			row.Button = new("TextButton", {
				Bg = "HoveredElement",
				BackgroundTransparency = 1,
				Position = Offset(2, 2 + (index - 1) * Metrics.ListRowH),
				Size = Dim2(1, -4, 0, Metrics.ListRowH),
				Radius = Metrics.SmallRadius,
			}, frame)
			NoFade[row.Button] = true
			row.Bar = new(
				"Frame",
				{ Bg = "Accent", BackgroundTransparency = 1, Position = Offset(6, 6), Size = Offset(2, 12) },
				row.Button
			)
			row.Text = label(row.Button, {
				Text = option,
				X = 8,
				TextSize = 13,
				RowH = Metrics.ListRowH,
				Right = 18,
				Truncate = Enum.TextTruncate.AtEnd,
				Fg = function()
					return listbox.Value == option and Current.Text or Current.InactiveText
				end,
			})
			row.TextY = row.Text.Position.Y.Offset
			hoverable(row.Button, function()
				animate(row.Button, "BackgroundTransparency", 0, "Fast")
			end, function()
				animate(row.Button, "BackgroundTransparency", 1, "Fast")
			end)
			row.Button.MouseButton1Click:Connect(function()
				listbox:Set(option)
			end)
			table.insert(rows, row)
		end
		frame.CanvasSize = Offset(0, 4 + #optionsList * Metrics.ListRowH)
		emptyText.Visible = #optionsList == 0
		paint(false)
	end

	listbox:SetOptions(options.Options or {})
	extend(self, listbox, options, item)
	return listbox
end

local TOOL_H = 24
local STATUS_H = 14

local function normalizeEntry(entry)
	if type(entry) == "string" then
		if entry == "" then
			return nil
		end
		return { Name = entry, Label = entry }
	end
	if type(entry) ~= "table" then
		return nil
	end
	local name = entry.name or entry.Name or entry.label or entry.Label or entry.id or entry.Id
	if name == nil then
		return nil
	end
	name = tostring(name)
	local id = tonumber(
		entry.id
			or entry.Id
			or entry.ID
			or entry.asset
			or entry.Asset
			or entry.assetid
			or entry.AssetId
			or entry.userid
			or entry.UserId
	)
	local art = entry.image or entry.Image or entry.icon or entry.Icon or entry.art or entry.thumb or entry.Thumb
	if type(art) ~= "string" and type(art) ~= "number" then
		art = nil
	end
	return {
		Name = name,
		Label = tostring(entry.display or entry.Display or entry.label or entry.Label or name),
		Id = id,
		Art = art,
	}
end

function Section:Gallery(options)
	local win = self.Window
	local multi = options.Multi == true
	local height = math.clamp(floor(tonumber(options.Height) or 200), 90, 560)
	local cell = math.clamp(floor(tonumber(options.Cell) or 76), 44, 220)
	local gap = math.max(floor(tonumber(options.Gap) or 6), 2)
	local searchable = options.Search ~= false
	local buttons = type(options.Buttons) == "table" and options.Buttons or {}
	local tools = options.Tools ~= false
	local hasTools = tools or #buttons > 0
	local thumbFormat = Thumbs[string.lower(tostring(options.Thumb or "Asset"))]

	local searchY = Metrics.Row + 4
	local gridY = searchable and (searchY + Metrics.InputH + 4) or searchY
	local toolsY = gridY + height + 4
	local statusY = hasTools and (toolsY + TOOL_H + 4) or toolsY
	local item = self:_item(statusY + STATUS_H, "Gallery", options.Name)

	local caption = label(item.Frame, { Text = options.Name or "Gallery", Truncate = Enum.TextTruncate.AtEnd, Fit = true })
	item.Label = caption
	local chip, chipText = makeChip(item.Frame, "", true, Metrics.ValueChipH)
	chip.Position = Dim2(1, -1, 0, 0)
	fitChip(chip, chipText, 24, function(width)
		caption.Size = Dim2(1, -(width + Metrics.Gap) - (item.LabelX or 0), 0, Metrics.Row)
	end)

	local box
	if searchable then
		local field = new("Frame", {
			Bg = "Element",
			Position = Offset(1, searchY + 1),
			Size = Dim2(1, -2, 0, Metrics.InputH - 2),
			Radius = Metrics.Radius,
			Border = "Outline",
		}, item.Frame)
		addGradient(field)
		makeIcon(field, "search", 14, "InactiveText", "Element", { Position = Offset(6, 5) })
		box = new("TextBox", {
			Fg = "Text",
			PlaceholderText = options.Placeholder or "Search",
			Text = "",
			TextSize = 13,
			ClearTextOnFocus = false,
			Position = Offset(26, capOffset(Metrics.InputH - 2, 13)),
			Size = Dim2(1, -34, 0, 18),
		}, field)
		bind(box, "PlaceholderColor3", "InactiveText")
		local stroke = field:FindFirstChildOfClass("UIStroke")
		local focused = false
		bind(stroke, "Color", function()
			return focused and Current.Accent or Current.Outline
		end)
		box.Focused:Connect(function()
			focused = true
			refresh(stroke)
		end)
		box.FocusLost:Connect(function()
			focused = false
			refresh(stroke)
		end)
	end

	local grid = new("ScrollingFrame", {
		Bg = "Inline",
		Position = Offset(1, gridY + 1),
		Size = Dim2(1, -2, 0, height - 2),
		Radius = Metrics.Radius,
		Border = "Outline",
		ScrollBarThickness = 2,
		ScrollBarImageTransparency = 0,
		CanvasSize = Offset(0, 0),
		ScrollingDirection = Enum.ScrollingDirection.Y,
	}, item.Frame)
	bind(grid, "ScrollBarImageColor3", "Accent")
	local empty = label(grid, {
		Fg = "InactiveText",
		Text = options.Empty or "Nothing here yet",
		TextSize = 13,
		X = 10,
		Y = 2,
		RowH = Metrics.ListRowH,
		Right = 8,
		ZIndex = 2,
	})
	empty.Visible = false

	local status = label(item.Frame, {
		Fg = "InactiveText",
		Text = "",
		TextSize = 11,
		RowH = STATUS_H,
		Y = statusY,
		Truncate = Enum.TextTruncate.AtEnd,
	})
	local function setStatus(text)
		setText(status, text or "")
	end

	local gallery = { Item = item, Callback = options.Callback, Multi = multi, Value = nil, Instance = grid }
	local data, filtered, selected, pool = {}, {}, {}, {}
	local current, query = nil, ""
	local columns, cellW, pitch, poolSlots, scheduled = 1, cell, cell + 14 + gap, 0, false
	local labelShift = capOffset(14, 11)
	gallery.Data = data
	if multi then
		gallery.Value = selected
	end

	local function isSelected(name)
		if multi then
			return selected[name] == true
		end
		return current == name
	end

	local function paintCell(c, animated)
		local preset = animated and "Fast" or false
		refresh(c.Head, preset)
		refresh(c.Stroke, preset)
		refresh(c.Text, preset)
		refresh(c.Shot, preset)
		local on = c.Name ~= nil and isSelected(c.Name)
		c.Mark.Visible = on
		place(c.Shot, "ImageTransparency", on and 0 or (c.Warm and 0.06 or 0.2), animated, "Fast")
	end

	local function repaintAll(animated)
		for _, c in pool do
			if c.Name then
				paintCell(c, animated)
			end
		end
	end

	local function selectedCount()
		if not multi then
			return current and 1 or 0
		end
		local total = 0
		for _ in selected do
			total += 1
		end
		return total
	end

	local function updateCount()
		local shown, total = #filtered, #data
		if shown ~= total then
			setText(chipText, shown .. "/" .. total)
		elseif multi then
			setText(chipText, selectedCount() .. "/" .. total)
		else
			setText(chipText, tostring(total))
		end
	end

	local function emit()
		fire(gallery.Callback, gallery:Get())
	end

	local function pick(c)
		if not c.Name then
			return
		end
		if multi then
			selected[c.Name] = (not selected[c.Name]) or nil
		else
			if current == c.Name then
				if options.Reset then
					current = nil
				end
			else
				current = c.Name
			end
			gallery.Value = current
		end
		repaintAll(true)
		updateCount()
		emit()
	end

	local function imageOf(entry)
		if entry.Art then
			return resolveImage(entry.Art)
		end
		if thumbFormat and entry.Id and entry.Id > 0 then
			return string.format(thumbFormat, floor(entry.Id))
		end
		return ""
	end

	local function makeCell()
		local c = { Warm = false }
		local function on()
			return c.Name ~= nil and isSelected(c.Name)
		end
		c.Head = new("Frame", {
			Bg = function()
				if on() then
					return Current.Element:Lerp(Current.Accent, 0.12)
				end
				if c.Warm then
					return Current.HoveredElement
				end
				return Current.Element
			end,
			Size = Offset(cellW, cellW + 14),
			Radius = Metrics.Radius,
			Visible = false,
		}, grid)
		c.Stroke = new("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Thickness = 1 }, c.Head)
		bind(c.Stroke, "Color", function()
			return on() and Current.Accent or Current.Outline
		end)
		c.Shot = new("ImageLabel", {
			Position = Offset(4, 4),
			Size = Offset(cellW - 8, cellW - 8),
			Image = "",
			ScaleType = Enum.ScaleType.Fit,
			Radius = Metrics.SmallRadius,
			ZIndex = 2,
		}, c.Head)
		bind(c.Shot, "ImageColor3", function()
			return c.Blank and Current.InactiveText or Color3.new(1, 1, 1)
		end)
		c.Text = label(c.Head, {
			Text = "",
			TextSize = 11,
			X = 4,
			Right = 4,
			RowH = 14,
			Y = cellW - 3,
			ZIndex = 2,
			Truncate = Enum.TextTruncate.AtEnd,
			Fg = function()
				if on() or c.Warm then
					return Current.Text
				end
				return Current.InactiveText
			end,
		})
		c.Mark = new("Frame", {
			Bg = "Accent",
			AnchorPoint = Vec2(1, 0),
			Position = Dim2(1, -5, 0, 5),
			Size = Offset(14, 14),
			Radius = FULL,
			Visible = false,
			ZIndex = 4,
		}, c.Head)
		makeIcon(c.Mark, "check", 10, "Background", "Accent", { Position = Offset(2, 2), ZIndex = 5 })
		c.Button = new("TextButton", { Size = Dim2(1, 0, 1, 0), ZIndex = 6 }, c.Head)

		hoverable(c.Button, function()
			c.Warm = true
			paintCell(c, true)
			if c.Name then
				setStatus(c.Label)
			end
		end, function()
			c.Warm = false
			paintCell(c, true)
			setStatus("")
		end)
		c.Button.MouseButton1Click:Connect(function()
			if c.Skip then
				c.Skip = nil
				return
			end
			pick(c)
		end)

		if type(options.Context) == "function" then
			local function openContext()
				if not c.Name then
					return
				end
				local point = c.Head.AbsolutePosition
				task.spawn(
					options.Context,
					c.Name,
					gallery,
					point.X + c.Head.AbsoluteSize.X * 0.5,
					point.Y + 12,
					c.Head
				)
			end
			c.Button.MouseButton2Click:Connect(openContext)
			c.Button.InputBegan:Connect(function(input)
				if input.UserInputType ~= Enum.UserInputType.Touch then
					return
				end
				local stamp = os.clock()
				c.Hold = stamp
				task.delay(0.35, function()
					if c.Hold == stamp then
						c.Hold = nil
						c.Skip = true
						openContext()
					end
				end)
			end)
			c.Button.InputChanged:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.Touch then
					c.Hold = nil
				end
			end)
			c.Button.InputEnded:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.Touch then
					c.Hold = nil
				end
			end)
		end

		if type(options.Action) == "table" then
			local act = new("TextButton", {
				Bg = "Background",
				BackgroundTransparency = 0.2,
				Position = Offset(5, 5),
				Size = Offset(19, 19),
				Radius = Metrics.Radius,
				Border = "Outline",
				ZIndex = 8,
			}, c.Head)
			interactive(act, "Background", "HoveredElement", "Inline")
			makeIcon(
				act,
				options.Action.Icon or options.Action.icon or "sliders-horizontal",
				12,
				"Text",
				"Background",
				{
					AnchorPoint = Vec2(0.5, 0.5),
					Position = Dim2(0.5, 0, 0.5, 0),
					ZIndex = 9,
				}
			)
			act.MouseButton1Click:Connect(function()
				if not c.Name then
					return
				end
				local callback = options.Action.Callback or options.Action.callback
				if type(callback) == "function" then
					local point = c.Head.AbsolutePosition
					task.spawn(callback, c.Name, gallery, point.X + 22, point.Y + 20, c.Head)
				end
			end)
		end
		return c
	end

	local function applyMetrics()
		local width = grid.AbsoluteSize.X
		if width < 20 then
			width = trackWidth(win)
		end
		width -= 10
		local cols = math.max(floor((width + gap) / (cell + gap)), 1)
		local size = math.max(floor((width - gap * (cols - 1)) / cols), 30)
		if cols == columns and size == cellW then
			return
		end
		columns, cellW = cols, size
		pitch = cellW + 14 + gap
		for _, c in pool do
			c.Head.Size = Offset(cellW, cellW + 14)
			c.Shot.Size = Offset(cellW - 8, cellW - 8)
			c.Text.Position = Offset(4, cellW - 3 + labelShift)
		end
	end

	local function render()
		local count = #filtered
		grid.CanvasSize = Offset(0, math.max(math.ceil(count / columns) * pitch - gap + 10, 0))
		local top = grid.CanvasPosition.Y
		local firstRow = math.max(floor((top - 5) / pitch), 0)
		local lastRow = math.max(math.ceil((top + height - 7) / pitch), firstRow + 1)
		local first, last = firstRow * columns + 1, math.min(lastRow * columns, count)
		local slots = columns * math.max(lastRow - firstRow + 2, 3)
		if slots ~= poolSlots then
			poolSlots = slots
			for _, c in pool do
				c.Name = nil
				c.Head.Visible = false
			end
		end
		local seen = {}
		for index = first, last do
			local entry = filtered[index]
			if entry then
				local slot = ((index - 1) % slots) + 1
				local c = pool[slot]
				if not c then
					c = makeCell()
					pool[slot] = c
				end
				seen[slot] = true
				local changed = c.Name ~= entry.Name
				c.Name, c.Label = entry.Name, entry.Label
				local row, col = floor((index - 1) / columns), (index - 1) % columns
				c.Head.Position = Offset(5 + col * (cellW + gap), 5 + row * pitch)
				if changed then
					setText(c.Text, entry.Label)
					local source = imageOf(entry)
					c.Blank = source == ""
					if c.Blank then
						source = resolveImage(options.Blank or "image")
					end
					c.Shot.Image = source
				end
				c.Head.Visible = true
				paintCell(c, false)
			end
		end
		for slot, c in pool do
			if not seen[slot] then
				c.Name = nil
				c.Head.Visible = false
			end
		end
	end

	local function schedule()
		if scheduled then
			return
		end
		scheduled = true
		task.defer(function()
			scheduled = false
			applyMetrics()
			render()
		end)
	end

	local function applyFilter()
		table.clear(filtered)
		for _, entry in data do
			if
				query == ""
				or string.find(string.lower(entry.Label), query, 1, true)
				or string.find(string.lower(entry.Name), query, 1, true)
			then
				table.insert(filtered, entry)
			end
		end
		empty.Visible = #filtered == 0
		local limit = math.max(math.ceil(#filtered / math.max(columns, 1)) * pitch - (height - 2), 0)
		grid.CanvasPosition = Vector2.new(0, math.min(grid.CanvasPosition.Y, limit))
		updateCount()
		schedule()
	end

	function gallery:Get()
		if not multi then
			return current
		end
		local list = {}
		for _, entry in data do
			if selected[entry.Name] then
				table.insert(list, entry.Name)
			end
		end
		return list
	end

	function gallery:Set(value, silent)
		if multi then
			table.clear(selected)
			if type(value) == "table" then
				for key, entry in value do
					if entry == true and type(key) == "string" then
						selected[key] = true
					elseif type(entry) == "string" and entry ~= "" then
						selected[entry] = true
					end
				end
			elseif type(value) == "string" and value ~= "" then
				for part in string.gmatch(tostring(value), "[^,]+") do
					local trimmed = string.match(part, "^%s*(.-)%s*$")
					if trimmed ~= "" then
						selected[trimmed] = true
					end
				end
			end
		else
			if type(value) == "table" then
				value = value.Name or value.name
			end
			current = (type(value) == "string" and value ~= "") and value or nil
			gallery.Value = current
		end
		repaintAll(true)
		updateCount()
		if not silent then
			emit()
		end
	end

	function gallery:SetDefault(value)
		gallery:Set(value, true)
	end

	function gallery:SetData(list)
		table.clear(data)
		local seen = {}
		if type(list) == "table" then
			for _, raw in list do
				local entry = normalizeEntry(raw)
				if entry and not seen[entry.Name] then
					seen[entry.Name] = true
					table.insert(data, entry)
				end
			end
		end
		if multi then
			for name in selected do
				if not seen[name] then
					selected[name] = nil
				end
			end
		elseif current and not seen[current] then
			current = nil
			gallery.Value = nil
		end
		for _, c in pool do
			c.Name = nil
		end
		applyFilter()
	end

	function gallery:Clear()
		table.clear(selected)
		current = nil
		gallery.Value = multi and selected or nil
		repaintAll(true)
		updateCount()
		emit()
	end

	function gallery:All()
		if not multi then
			return
		end
		for _, entry in filtered do
			selected[entry.Name] = true
		end
		repaintAll(true)
		updateCount()
		emit()
	end

	function gallery:Refresh()
		applyFilter()
	end

	function gallery:Values()
		local list = {}
		for index, entry in data do
			list[index] = entry.Name
		end
		return list
	end

	function gallery:Search(text)
		if box then
			box.Text = tostring(text or "")
		end
	end

	if hasTools then
		local defs = {}
		if multi then
			table.insert(defs, {
				Icon = "check",
				Tip = "Select shown",
				Callback = function()
					gallery:All()
				end,
			})
			table.insert(defs, {
				Icon = "x",
				Tip = "Clear selection",
				Callback = function()
					gallery:Clear()
				end,
			})
		elseif tools then
			table.insert(defs, {
				Icon = "x",
				Tip = "Clear selection",
				Callback = function()
					gallery:Clear()
				end,
			})
		end
		if tools then
			table.insert(defs, {
				Icon = "refresh-cw",
				Tip = "Reload list",
				Callback = function()
					gallery:Refresh()
				end,
			})
		end
		for _, def in buttons do
			if type(def) == "table" then
				table.insert(defs, def)
			end
		end
		local bar = new("Frame", { Position = Offset(1, toolsY), Size = Dim2(1, -2, 0, TOOL_H) }, item.Frame)
		new("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 6),
		}, bar)
		local count = math.max(#defs, 1)
		for index, def in defs do
			local tool = new("TextButton", {
				Size = Dim2(1 / count, -(6 * (count - 1)) / count, 1, 0),
				LayoutOrder = index,
				Radius = Metrics.Radius,
				Border = "Outline",
				BackgroundTransparency = 0,
			}, bar)
			interactive(tool, "Element", "HoveredElement", "Inline")
			addGradient(tool)
			makeIcon(tool, def.Icon or def.icon or "circle-dot", 14, "InactiveText", "Element", {
				AnchorPoint = Vec2(0.5, 0.5),
				Position = Dim2(0.5, 0, 0.5, 0),
				ZIndex = 2,
			})
			local tip = def.Tip or def.tip or def.Name or def.name
			hoverable(tool, function()
				if tip then
					setStatus(tip)
				end
			end, function()
				setStatus("")
			end)
			tool.MouseButton1Click:Connect(function()
				local callback = def.Callback or def.callback
				if type(callback) == "function" then
					task.spawn(callback, gallery)
				end
			end)
		end
	end

	if box then
		box:GetPropertyChangedSignal("Text"):Connect(function()
			local text = string.lower(string.match(box.Text, "^%s*(.-)%s*$") or "")
			if text == query then
				return
			end
			query = text
			applyFilter()
		end)
	end
	grid:GetPropertyChangedSignal("CanvasPosition"):Connect(schedule)
	grid:GetPropertyChangedSignal("AbsoluteSize"):Connect(schedule)
	table.insert(win.ResizeJobs, schedule)

	gallery:SetData(options.List or options.Options or {})
	if options.Default ~= nil then
		gallery:Set(options.Default, true)
	end
	if options.Save == false then
		options.NoSave = true
	end
	register(self, gallery, options, item)
	schedule()
	return gallery
end

function Section:_beginDrag()
	if self.Dropping then
		return
	end
	local win, start = self.Window, mousePos()
	local grab = start - self.Root.AbsolutePosition
	local stroke = self.Card:FindFirstChildOfClass("UIStroke")
	local lifted, ghost, ghostFader = false, nil, nil
	local dragScale

	local function slotPosition(column)
		return column.Scroll.AbsolutePosition + Vec2(0, self.Y - column.Scroll.CanvasPosition.Y)
	end

	local function targetFor(point)
		local page = self.Tab
		local left, right = page.Columns[1], page.Columns[2]
		local boundary = (left.Scroll.AbsolutePosition.X + left.Scroll.AbsoluteSize.X + right.Scroll.AbsolutePosition.X)
			/ 2
		local column = point.X < boundary and left or right
		local current = table.find(column.Sections, self)
		local index = 1
		for position, other in column.Sections do
			if other ~= self then
				local middle = column.Scroll.AbsolutePosition.Y
					- column.Scroll.CanvasPosition.Y
					+ other.Y
					+ other.TotalH / 2
				local bias = (current and position < current) and -14 or 14
				if point.Y > middle + bias then
					index += 1
				end
			end
		end
		return column, index
	end

	local function lift()
		lifted = true
		self.Dragging = true
		win:CloseFloating()
		local absolute, size = self.Root.AbsolutePosition, self.Root.AbsoluteSize
		local layer = toLayer(absolute)
		local windowScale = win.Scale.Scale
		if windowScale ~= 1 and windowScale > 0 then
			dragScale = Instance.new("UIScale")
			dragScale.Scale = windowScale
			dragScale.Parent = self.Root
		end
		self.Root.Parent = win.DragLayer
		self.Root.Size = Offset(size.X / (dragScale and dragScale.Scale or 1), self.TotalH)
		self.Root.Position = Offset(layer.X, layer.Y)
		refresh(stroke)
		ghost = new("Frame", {
			Bg = "Accent",
			BackgroundTransparency = 0.92,
			Radius = Metrics.CardRadius,
			Border = "Accent",
			Position = Offset(layer.X, layer.Y),
			Size = Offset(size.X, self.TotalH * (dragScale and dragScale.Scale or 1)),
			ZIndex = -1,
		}, win.DragLayer)
		ghostFader = newFader(ghost)
		ghost.Visible = false
		ghostFader:Show(nil, "Fast")
	end

	local function move(point)
		if not lifted then
			if (point - start).Magnitude < 5 then
				return
			end
			lift()
		end
		local goal = toLayer(point - grab)
		animate(self.Root, "Position", Offset(goal.X, goal.Y), "Follow")
		local column, index = targetFor(point)
		local current = table.find(column.Sections, self)
		if column ~= self.Column or current ~= index then
			local previous = self.Column
			table.remove(previous.Sections, table.find(previous.Sections, self))
			table.insert(column.Sections, math.min(index, #column.Sections + 1), self)
			self.Column = column
			if previous ~= column then
				previous:Layout(true)
			end
			column:Layout(true)
		end
	end

	local function frame(point)
		if not lifted then
			return
		end
		local column = self.Column
		local scroll = column.Scroll
		local top, bottom = scroll.AbsolutePosition.Y, scroll.AbsolutePosition.Y + scroll.AbsoluteSize.Y
		if point.X >= scroll.AbsolutePosition.X and point.X <= scroll.AbsolutePosition.X + scroll.AbsoluteSize.X then
			if point.Y < top + 36 then
				column:ScrollTo(column.Target - 8)
			elseif point.Y > bottom - 36 then
				column:ScrollTo(column.Target + 8)
			end
		end
		local slot = toLayer(slotPosition(column))
		animate(ghost, "Position", Offset(slot.X, slot.Y), "Smooth")
	end

	beginDrag(move, function()
		if not lifted then
			return
		end
		local column = self.Column
		column:Layout(true)
		self.Dragging = false
		self.Dropping = true
		refresh(stroke)
		local goal = toLayer(slotPosition(column))
		local doomed = ghost
		ghostFader:Hide(function()
			doomed:Destroy()
		end)
		animate(self.Root, "Position", Offset(goal.X, goal.Y), "Smooth", {
			Done = function()
				self.Dropping = false
				if dragScale then
					dragScale:Destroy()
					dragScale = nil
				end
				self.Root.Parent = column.Scroll
				self.Root.Size = Dim2(1, 0, 0, self.TotalH)
				self.Root.Position = Offset(0, self.Y)
			end,
		})
	end, frame)
end

function Tab:Section(options)
	local win = self.Window
	local column = self.Columns[options.Side or 1]
	local headerH = options.Description and Metrics.HeaderDescH or Metrics.HeaderH
	local root = new("Frame", { Name = options.Name, Size = Dim2(1, 0, 0, headerH) }, column.Scroll)
	local header = new("TextButton", { Size = Dim2(1, 0, 0, headerH - 8) }, root)
	local hovering = false
	local titleColor = function()
		return hovering and Current.Text or Current.InactiveText
	end
	local icon = makeIcon(header, options.Icon or "cube", 16, titleColor, "Tab")
	local title = label(header, { Text = options.Name, X = 27, Fg = titleColor, Truncate = Enum.TextTruncate.AtEnd })
	if options.Description then
		label(header, {
			Fg = "InactiveText",
			Text = options.Description,
			TextSize = 11,
			RowH = 14,
			Y = 18,
			Truncate = Enum.TextTruncate.AtEnd,
		})
	end
	local section
	local card = new("Frame", {
		Bg = "Inline",
		BackgroundTransparency = 0.35,
		Active = true,
		Position = Offset(1, headerH + 1),
		Size = Dim2(1, -2, 0, 0),
		Radius = Metrics.CardRadius,
	}, root)
	local stroke = new("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Thickness = 1 }, card)
	bind(stroke, "Color", function()
		return section and section.Dragging and Current.Accent or Current.Outline
	end)
	local body =
		new("Frame", { Position = Offset(Metrics.Pad - 1, -1), Size = Dim2(1, -(Metrics.Pad - 1) * 2, 1, 2) }, card)
	section = setmetatable({
		Window = win,
		Tab = self,
		Column = column,
		Name = options.Name,
		Root = root,
		Card = card,
		Body = body,
		Items = {},
		HeaderH = headerH,
		TotalH = headerH,
		CardH = 0,
		Y = 0,
		Dragging = false,
		Dropping = false,
		Title = title,
	}, Section)
	table.insert(column.Sections, section)
	table.insert(win.Sections, section)
	hoverable(header, function()
		hovering = true
		icon.Update()
		refresh(title)
	end, function()
		hovering = false
		icon.Update()
		refresh(title)
	end)
	local pressToken = 0
	header.MouseButton1Down:Connect(function()
		if dragBusy() then
			return
		end
		if not TouchOnly then
			section:_beginDrag()
			return
		end

		pressToken += 1
		local mine, start = pressToken, mousePos()
		task.delay(0.4, function()
			if mine ~= pressToken or (mousePos() - start).Magnitude > 10 then
				return
			end
			pressToken += 1
			section:_beginDrag()
		end)
	end)
	header.MouseButton1Up:Connect(function()
		pressToken += 1
	end)
	header.InputEnded:Connect(function(input)
		if isClick(input) then
			pressToken += 1
		end
	end)
	section:Layout(false)
	return section
end

function Tab:clone(options)
	options = options or {}
	local side = options.side
	if side == nil then
		side = options.Side
	end
	if side == "right" or side == 2 then
		side = 2
	else
		side = 1
	end
	local height = math.clamp(math.floor(tonumber(options.height or options.Height) or 208), 90, 560)
	local name = options.name or options.Name or "Clone"
	local fov = math.clamp(tonumber(options.fov) or 45, 10, 100)
	local previewSection = self:Section({ Name = name, Icon = options.icon or options.Icon or "user", Side = side })
	local item = previewSection:_item(height, "clone", nil, false)
	local stage = new("Frame", {
		Name = "CharacterPreview",
		Size = Dim2(1, 0, 1, 0),
		Bg = "Background",
		BackgroundTransparency = 0.3,
		Radius = Metrics.CardRadius,
		ClipsDescendants = true,
		ZIndex = 3,
	}, item.Frame)
	local outline = Instance.new("UIStroke")
	outline.Thickness, outline.Transparency = 1, 0.72
	bind(outline, "Color", "Outline")
	outline.Parent = stage
	local viewport = new("ViewportFrame", {
		Name = "CharacterViewport",
		Size = Dim2(1, 0, 1, 0),
		BackgroundTransparency = 1,
		Ambient = RGB(148, 148, 160),
		LightColor = Color3.new(1, 1, 1),
		LightDirection = Vector3.new(-0.35, -1, -0.55),
		Active = true,
		ZIndex = 4,
	}, stage)
	local world = Instance.new("WorldModel")
	world.Name = "CharacterWorld"
	world.Parent = viewport
	local camera = Instance.new("Camera")
	camera.FieldOfView = fov
	camera.Parent = viewport
	viewport.CurrentCamera = camera

	local resetButton
	if options.reset ~= false then
		resetButton = new("TextButton", {
			Name = "ResetPreview",
			AnchorPoint = Vec2(1, 0),
			Position = UDim2.new(1, -7, 0, 7),
			Size = Offset(24, 24),
			Text = "R",
			TextSize = 12,
			Fg = "InactiveText",
			Bg = "Element",
			BackgroundTransparency = 0.15,
			Radius = Metrics.SmallRadius,
			ZIndex = 6,
		}, stage)
	end

	local preview = {
		Section = previewSection,
		Item = item,
		Frame = stage,
		Viewport = viewport,
		World = world,
		Camera = camera,
		Model = nil,
		Root = nil,
		Parts = {},
		Yaw = tonumber(options.yaw) or 18,
		Pitch = math.clamp(tonumber(options.pitch) or -6, -80, 80),
		Zoom = math.clamp(tonumber(options.zoom) or 1, 0.35, 4),
		Spin = tonumber(options.spin) or 24,
		Sensitivity = tonumber(options.sens) or 0.5,
		RotateEnabled = options.rotate ~= false,
		Active = false,
	}
	local player = Players.LocalPlayer
	local targetRootCFrame = CFrame.new()
	local boundsSize = Vector3.new(4, 6, 4)
	local boundsCenterY = 0
	local pendingAt = os.clock() + math.max(tonumber(options.delay) or 0.45, 0)
	local warmTime = math.max(tonumber(options.warm) or 1.1, 0.05)
	local warmElapsed = 0
	local renderCallbacks = {}
	local connections = {}
	local destroyed = false
	local dragging, dragInput, lastPoint = false, nil, nil
	local priorScrollEnabled = true

	local renderJob
	local function disconnectAll()
		for _, connection in connections do
			connection:Disconnect()
		end
		table.clear(connections)
	end

	local function updateCamera()
		local aspect = math.max(viewport.AbsoluteSize.X / math.max(viewport.AbsoluteSize.Y, 1), 0.05)
		local tangent = math.tan(math.rad(camera.FieldOfView * 0.5))
		local halfHeight = math.max(boundsSize.Y * 0.5, 0.5)
		local halfWidth = math.max(math.sqrt(boundsSize.X * boundsSize.X + boundsSize.Z * boundsSize.Z) * 0.5, 0.5)
		local distance = math.max(halfHeight / tangent, halfWidth / (tangent * aspect)) * 1.95 * preview.Zoom
		local rotation = CFrame.fromEulerAnglesYXZ(math.rad(preview.Pitch), math.rad(preview.Yaw), 0)
		local targetY = 0
		camera.CFrame = CFrame.new(0, targetY, 0) * rotation * CFrame.new(0, 0, distance)
	end

	local function clearModel()
		if preview.Model then
			preview.Model:Destroy()
		end
		preview.Model, preview.Root = nil, nil
		table.clear(preview.Parts)
	end

	local function makeModel()
		if destroyed then
			return
		end
		local character = player and player.Character
		if not character or not character.Parent then
			return
		end
		local sourceRoot = character:FindFirstChild("HumanoidRootPart")
			or character.PrimaryPart
			or character:FindFirstChild("UpperTorso")
			or character:FindFirstChild("Torso")
			or character:FindFirstChildWhichIsA("BasePart")
		if not sourceRoot then
			return
		end

		local changedArchivable = {}
		for _, descendant in character:GetDescendants() do
			if not descendant.Archivable then
				table.insert(changedArchivable, descendant)
				pcall(function()
					descendant.Archivable = true
				end)
			end
		end
		local wasArchivable = character.Archivable
		pcall(function()
			character.Archivable = true
		end)
		local ok, model = pcall(function()
			return character:Clone()
		end)
		pcall(function()
			character.Archivable = wasArchivable
		end)
		for _, descendant in changedArchivable do
			pcall(function()
				descendant.Archivable = false
			end)
		end
		if not ok or not model then
			return
		end

		for _, descendant in model:GetDescendants() do
			if descendant:IsA("BasePart") then
				descendant.Anchored = true
				descendant.CanCollide = false
				descendant.Massless = true
				descendant.CastShadow = false
				descendant.LocalTransparencyModifier = 0
			elseif descendant:IsA("Humanoid") then
				local animator = descendant:FindFirstChildOfClass("Animator")
				if animator then
					animator:Destroy()
				end
				pcall(function()
					descendant.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
					descendant.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
					descendant.NameDisplayDistance = 0
					descendant.HealthDisplayDistance = 0
					descendant.AutoRotate = false
					descendant.RequiresNeck = false
					descendant.EvaluateStateMachine = false
				end)
			elseif
				descendant:IsA("LuaSourceContainer")
				or descendant:IsA("Sound")
				or descendant:IsA("BodyMover")
				or descendant:IsA("Camera")
				or descendant:IsA("Fire")
				or descendant:IsA("Smoke")
			then
				descendant:Destroy()
			end
		end

		local sourceParts, cloneParts = {}, {}
		for _, descendant in character:GetDescendants() do
			if descendant:IsA("BasePart") then
				table.insert(sourceParts, descendant)
			end
		end
		for _, descendant in model:GetDescendants() do
			if descendant:IsA("BasePart") then
				table.insert(cloneParts, descendant)
			end
		end
		local pairs = {}
		local used = {}
		for index, sourcePart in sourceParts do
			local copy = cloneParts[index]
			if not copy or copy.Name ~= sourcePart.Name or copy.ClassName ~= sourcePart.ClassName or used[copy] then
				copy = nil
				for _, candidate in cloneParts do
					if
						not used[candidate]
						and candidate.Name == sourcePart.Name
						and candidate.ClassName == sourcePart.ClassName
					then
						copy = candidate
						break
					end
				end
			end
			if copy then
				used[copy] = true
				table.insert(pairs, { Source = sourcePart, Copy = copy })
			end
		end
		local cloneRoot
		for _, pair in pairs do
			if pair.Source == sourceRoot then
				cloneRoot = pair.Copy
				break
			end
		end
		if #pairs == 0 or not cloneRoot then
			model:Destroy()
			return
		end

		model.Name = "CharacterPreviewModel"
		model.Parent = world
		local okBounds, boxCFrame, boxSize = pcall(function()
			return model:GetBoundingBox()
		end)
		if okBounds and typeof(boxSize) == "Vector3" and boxSize.Y > 0 then
			boundsSize = boxSize
			boundsCenterY = boxCFrame.Position.Y
		end
		targetRootCFrame = CFrame.new(0, cloneRoot.Position.Y - boundsCenterY, 0)
		local recenter = targetRootCFrame * cloneRoot.CFrame:Inverse()
		model:PivotTo(recenter * model:GetPivot())
		preview.Model, preview.Root, preview.Parts = model, sourceRoot, pairs
		warmElapsed = 0
		viewport.ImageTransparency = 1
		updateCamera()
		if type(options.callback) == "function" then
			task.spawn(options.callback, model, preview)
		end
	end

	function preview:set(yaw, pitch)
		if tonumber(yaw) then
			preview.Yaw = tonumber(yaw) % 360
		end
		if tonumber(pitch) then
			preview.Pitch = math.clamp(tonumber(pitch), -80, 80)
		end
		updateCamera()
	end
	function preview:get()
		return preview.Yaw, preview.Pitch, preview.Zoom
	end
	function preview:setzoom(zoom)
		preview.Zoom = math.clamp(tonumber(zoom) or 1, 0.35, 4)
		updateCamera()
	end
	function preview:setspin(spin)
		preview.Spin = tonumber(spin) or 0
	end
	function preview:setfov(value)
		camera.FieldOfView = math.clamp(tonumber(value) or 45, 10, 100)
		updateCamera()
	end
	function preview:reset()
		preview.Yaw = tonumber(options.yaw) or 18
		preview.Pitch = math.clamp(tonumber(options.pitch) or -6, -80, 80)
		preview.Zoom = math.clamp(tonumber(options.zoom) or 1, 0.35, 4)
		camera.FieldOfView = fov
		updateCamera()
		self:refresh()
	end
	function preview:refresh()
		clearModel()
		pendingAt = os.clock() + math.max(tonumber(options.delay) or 0.45, 0)
	end
	function preview:redraw()
		viewport.CurrentCamera = camera
		camera.Parent = viewport
	end
	function preview:onrender(callback)
		if type(callback) ~= "function" then
			return function() end
		end
		table.insert(renderCallbacks, callback)
		return function()
			local index = table.find(renderCallbacks, callback)
			if index then
				table.remove(renderCallbacks, index)
			end
		end
	end
	local function projectPoint(position)
		local size, absolute = viewport.AbsoluteSize, viewport.AbsolutePosition
		if size.X < 1 or size.Y < 1 then
			return Vec2(0, 0), false, -1
		end
		local localPoint = camera.CFrame:PointToObjectSpace(position)
		local depth = -localPoint.Z
		if depth <= 0.05 then
			return Vec2(0, 0), false, depth
		end
		local tangent = math.tan(math.rad(camera.FieldOfView * 0.5))
		local aspect = size.X / size.Y
		local x = size.X * (0.5 + localPoint.X / (depth * tangent * aspect) * 0.5)
		local y = size.Y * (0.5 - localPoint.Y / (depth * tangent) * 0.5)
		return Vec2(absolute.X + x, absolute.Y + y), x >= 0 and y >= 0 and x <= size.X and y <= size.Y, depth
	end
	function preview:project(position)
		if typeof(position) ~= "Vector3" then
			return Vec2(0, 0), false
		end
		local point, visible = projectPoint(position)
		return point, visible
	end
	function preview:rect(target)
		target = target or preview.Model
		if not target or not target.Parent then
			return nil
		end
		local parts = {}
		if target:IsA("BasePart") then
			parts[1] = target
		else
			for _, descendant in target:GetDescendants() do
				if descendant:IsA("BasePart") and descendant.Transparency < 1 then
					table.insert(parts, descendant)
				end
			end
		end
		local minX, minY, maxX, maxY = math.huge, math.huge, -math.huge, -math.huge
		local visible = false
		for _, part in parts do
			local half = part.Size * 0.5
			for sx = -1, 1, 2 do
				for sy = -1, 1, 2 do
					for sz = -1, 1, 2 do
						local worldPoint =
							part.CFrame:PointToWorldSpace(Vector3.new(half.X * sx, half.Y * sy, half.Z * sz))
						local point, onScreen, depth = projectPoint(worldPoint)
						if depth > 0.05 then
							local x, y = point.X - viewport.AbsolutePosition.X, point.Y - viewport.AbsolutePosition.Y
							minX, minY = math.min(minX, x), math.min(minY, y)
							maxX, maxY = math.max(maxX, x), math.max(maxY, y)
							visible = visible or onScreen
						end
					end
				end
			end
		end
		if not visible or maxX <= minX or maxY <= minY then
			return nil
		end
		local size = viewport.AbsoluteSize
		minX, minY = math.clamp(minX, 0, size.X), math.clamp(minY, 0, size.Y)
		maxX, maxY = math.clamp(maxX, 0, size.X), math.clamp(maxY, 0, size.Y)
		if maxX <= minX or maxY <= minY then
			return nil
		end
		return viewport.AbsolutePosition.X + minX, viewport.AbsolutePosition.Y + minY, maxX - minX, maxY - minY
	end
	function preview:onscreen()
		return viewport.AbsolutePosition, viewport.AbsoluteSize, preview.Active
	end
	function preview:destroy()
		if destroyed then
			return
		end
		destroyed = true
		dragging = false
		disconnectAll()
		Jobs[renderJob] = nil
		clearModel()
		if stage.Parent then
			stage:Destroy()
		end
	end

	local function stopDragging()
		if not dragging then
			return
		end
		dragging, dragInput, lastPoint = false, nil, nil
		previewSection.Column.Scroll.ScrollingEnabled = priorScrollEnabled
	end
	table.insert(
		connections,
		viewport.InputBegan:Connect(function(input)
			if not preview.RotateEnabled or not isClick(input) then
				return
			end
			dragging, dragInput = true, input.UserInputType == Enum.UserInputType.Touch and input or nil
			lastPoint = Vec2(input.Position.X, input.Position.Y)
			priorScrollEnabled = previewSection.Column.Scroll.ScrollingEnabled
			previewSection.Column.Scroll.ScrollingEnabled = false
		end)
	)
	table.insert(
		connections,
		UserInputService.InputChanged:Connect(function(input)
			if not dragging then
				return
			end
			local point
			if dragInput then
				if input ~= dragInput then
					return
				end
				point = Vec2(input.Position.X, input.Position.Y)
			elseif
				input.UserInputType == Enum.UserInputType.MouseMovement
				and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
			then
				point = Vec2(input.Position.X, input.Position.Y)
			else
				return
			end
			if lastPoint then
				local delta = point - lastPoint
				preview.Yaw = (preview.Yaw - delta.X * preview.Sensitivity) % 360
				preview.Pitch = math.clamp(preview.Pitch - delta.Y * preview.Sensitivity, -80, 80)
				updateCamera()
			end
			lastPoint = point
		end)
	)
	table.insert(
		connections,
		UserInputService.InputEnded:Connect(function(input)
			if
				input.UserInputType == Enum.UserInputType.MouseButton1
				or (dragInput and input == dragInput)
				or input.UserInputType == Enum.UserInputType.Touch
			then
				stopDragging()
			end
		end)
	)
	table.insert(connections, viewport:GetPropertyChangedSignal("AbsoluteSize"):Connect(updateCamera))
	if resetButton then
		resetButton.Activated:Connect(function()
			preview:reset()
		end)
	end
	table.insert(
		connections,
		player.CharacterAdded:Connect(function()
			pendingAt = os.clock() + math.max(tonumber(options.delay) or 0.45, 0)
			clearModel()
		end)
	)
	table.insert(
		connections,
		player.CharacterRemoving:Connect(function(character)
			if preview.Root and character == preview.Root.Parent then
				clearModel()
			end
		end)
	)
	table.insert(
		connections,
		viewport.Destroying:Connect(function()
			if not destroyed then
				destroyed = true
				disconnectAll()
				Jobs[renderJob] = nil
				clearModel()
			end
		end)
	)

	renderJob = function(dt)
		if destroyed then
			return
		end
		preview.Active = self.Window.Visible and self.Window.CurrentTab == self and viewport.Visible
		if not preview.Active then
			return
		end
		if not preview.Model and os.clock() >= pendingAt then
			makeModel()
		end
		if preview.Model and preview.Root and preview.Root.Parent then
			local sourceRootCFrame = preview.Root.CFrame
			local targetRoot = targetRootCFrame
			for _, pair in preview.Parts do
				if pair.Source.Parent and pair.Copy.Parent then
					pair.Copy.CFrame = targetRoot * sourceRootCFrame:ToObjectSpace(pair.Source.CFrame)
				end
			end
			warmElapsed += dt
			viewport.ImageTransparency = 1 - math.clamp(warmElapsed / warmTime, 0, 1)
			if preview.Spin ~= 0 then
				preview.Yaw = (preview.Yaw + preview.Spin * dt) % 360
				updateCamera()
			end
		end
		for index = #renderCallbacks, 1, -1 do
			if not pcall(renderCallbacks[index], preview, dt) then
				table.remove(renderCallbacks, index)
			end
		end
	end
	preview.Window = self.Window
	Jobs[renderJob] = true
	table.insert(self.Window.Jobs, renderJob)
	return preview
end

Tab.Clone = Tab.clone

local function guiParent(screen)
	local ok = false
	if typeof(gethui) == "function" then
		ok = pcall(function()
			screen.Parent = gethui()
		end)
	end
	if not ok then
		ok = pcall(function()
			screen.Parent = game:GetService("CoreGui")
		end)
	end
	if not ok or not screen.Parent then
		screen.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
	end
end

function Window:Category(name)
	self:_detachSettings()
	local y = self.SidebarY + (self.SidebarHasTabs and Metrics.TabToCategory or 0)
	label(self.TabList, {
		Fg = "InactiveText",
		Text = name,
		TextSize = 9,
		X = Metrics.Pad,
		RowH = 12,
		Y = y - 6 - Metrics.SidebarTop,
		W = 120,
	})
	self.SidebarY = y
	self.SidebarAfterCategory = true
	self:_attachSettings()
	self:_fitSidebar()
end

function Window:Tab(options)
	self:_detachSettings()
	local y = self.SidebarY + (self.SidebarAfterCategory and Metrics.CategoryToTab or Metrics.TabPitch)
	self.SidebarAfterCategory, self.SidebarHasTabs = false, true
	self.SidebarY = y

	local tab =
		setmetatable({ Window = self, Name = options.Name, Y = y - Metrics.TabH / 2, OnSelect = options.OnSelect }, Tab)
	local button = new("TextButton", {
		Position = Offset(Metrics.Pad, tab.Y - Metrics.SidebarTop),
		Size = Offset(Metrics.TabW, Metrics.TabH),
		ZIndex = 2,
	}, self.TabList)
	tab.Button = button
	local hovering = false
	local isActive = function()
		return self.CurrentTab == tab
	end
	local color = function()
		return (isActive() or hovering) and Current.Text or Current.InactiveText
	end
	local hole = function()
		return isActive() and Current.Inline or Current.Background
	end
	tab.Icon = makeIcon(button, options.Icon or "cube", 16, color, hole, { Position = Offset(6, 6) })
	tab.Label = label(button, {
		Text = options.Name,
		X = 33,
		TextSize = 13,
		RowH = Metrics.TabH,
		Fg = color,
		Right = 6,
		Truncate = Enum.TextTruncate.AtEnd,
	})
	tab.LabelY = tab.Label.Position.Y.Offset

	tab.Page = new("Frame", { Name = options.Name, Size = Dim2(1, 0, 1, 0), Visible = false }, self.Pages)
	tab.Columns = {}
	for index = 1, 2 do
		local scroll = new("ScrollingFrame", {
			Position = Offset(Metrics.Pad + (index - 1) * (self.ColumnW + Metrics.Pad), 0),
			Size = Dim2(0, self.ColumnW, 1, 0),
			ScrollBarThickness = 0,
			CanvasSize = Offset(0, 0),
			ScrollingEnabled = not UserInputService.MouseEnabled,
			ClipsDescendants = true,
		}, tab.Page)
		local column = setmetatable(
			{ Scroll = scroll, Sections = {}, Target = 0, ContentH = 0, Tab = tab, ShowTop = false, ShowBottom = false },
			Column
		)
		local function edge(position, rotation)
			local frame = new("Frame", {
				Bg = "Tab",
				BackgroundTransparency = 1,
				Position = position,
				Size = Offset(self.ColumnW, 14),
				ZIndex = 4,
			}, tab.Page)
			new("UIGradient", { Rotation = rotation, Transparency = NumberSequence.new(1, 0) }, frame)
			return frame
		end
		local edgeX = Metrics.Pad + (index - 1) * (self.ColumnW + Metrics.Pad)
		column.FadeTop, column.FadeBottom = edge(Offset(edgeX, 0), 270), edge(Dim2(0, edgeX, 1, -14), 90)
		table.insert(self.Columns, column)
		tab.Columns[index] = column
	end

	local function paint()
		tab.Icon.Update()
		refresh(tab.Label)
		animate(tab.Label, "Position", Offset(hovering and not isActive() and 35 or 33, tab.LabelY), "Smooth")
	end
	tab.Paint = paint
	hoverable(button, function()
		hovering = true
		paint()
	end, function()
		hovering = false
		paint()
	end)
	button.MouseButton1Click:Connect(function()
		self:SelectTab(tab)
	end)
	table.insert(self.Tabs, tab)
	self:_attachSettings()
	self:_fitSidebar()
	if
		not self.CurrentTab
		or (self.SettingsTab and self.CurrentTab == self.SettingsTab and #self.Tabs == 2 and tab ~= self.SettingsTab)
	then
		self:SelectTab(tab, true)
	end
	return tab
end

function Window:SelectTab(tab, instant)
	if self.CurrentTab == tab then
		return
	end
	local previous = self.CurrentTab
	self.CurrentTab = tab
	self:CloseFloating()
	if previous then
		previous.Page.Visible = false
		previous.Paint()
	end
	tab.Page.Visible = true
	tab.Paint()
	self.Indicator.Visible = true
	place(self.Indicator, "Position", Offset(Metrics.Pad + 1, tab.Y + 1 - Metrics.SidebarTop), not instant, "Soft")
	self:_revealInSidebar(tab.Y - Metrics.SidebarTop, not instant)
	if not instant then
		self.Veil.BackgroundTransparency = 0
		animate(self.Veil, "BackgroundTransparency", 1, "Soft")
		tab.Page.Position = Offset(0, 10)
		animate(tab.Page, "Position", Offset(0, 0), "Soft")
	end
	if tab.OnSelect then
		fire(tab.OnSelect, tab, previous)
	end
	if self.OnTabChanged then
		fire(self.OnTabChanged, tab, previous)
	end
end

function Window:SetOverlayVisible(frame, visible)
	local fader = frame == self.Watermark and self.WatermarkFader or self.HotkeysFader
	if not frame or not fader or self.OverlayTarget[frame] == visible then
		return
	end
	self.OverlayTarget[frame] = visible
	local rest = self.OverlayRest[frame] or frame.Position
	local hiddenOffset = frame == self.Watermark and Offset(0, 9) or Offset(-11, 0)
	self.OverlayAnimating[frame] = true
	if visible then
		if not frame.Visible then
			snap(frame, "Position", rest + hiddenOffset)
		end
		fader:Show(function()
			if self.OverlayTarget[frame] == true then
				self.OverlayAnimating[frame] = nil
			end
		end, "Smooth")
		animate(frame, "Position", rest, "Smooth")
	else
		animate(frame, "Position", rest + hiddenOffset, "Smooth")
		fader:Hide(function()
			if self.OverlayTarget[frame] == false then
				self.OverlayAnimating[frame] = nil
			end
		end, "Smooth")
	end
end

local function makeIxaCard(parent, name, width, height, padding, gap, order)
	local card = new("Frame", {
		Name = name,
		Size = Offset(width or 0, height),
		AutomaticSize = width and Enum.AutomaticSize.None or Enum.AutomaticSize.X,
		Bg = "Element",
		BackgroundTransparency = 0.16,
		Radius = 8,
		Border = "Outline",
		LayoutOrder = order or 1,
		ZIndex = 901,
	}, parent)
	for _, child in card:GetChildren() do
		if child:IsA("UIStroke") then
			child.Transparency = 0.45
			break
		end
	end
	addShadow(card, "Medium")
	local glow = new("Frame", {
		Name = "Glow",
		Size = Dim2(1, 0, 1, 0),
		Bg = "Accent",
		BackgroundTransparency = 0.84,
		Radius = 8,
		ZIndex = 901,
	}, card)
	local glowGradient = Instance.new("UIGradient")
	glowGradient.Rotation = 90
	glowGradient.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.45),
		NumberSequenceKeypoint.new(0.6, 0.82),
		NumberSequenceKeypoint.new(1, 0.9),
	})
	glowGradient.Parent = glow
	local shine = new("Frame", {
		Name = "TopShine",
		AnchorPoint = Vec2(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 1),
		Size = Dim2(1, -14, 0, 1),
		Bg = "Accent",
		BackgroundTransparency = 0.7,
		ZIndex = 902,
	}, card)
	local shineGradient = Instance.new("UIGradient")
	shineGradient.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.5, 0.1),
		NumberSequenceKeypoint.new(1, 1),
	})
	shineGradient.Parent = shine
	local body = new("Frame", {
		Name = "Content",
		Size = width and Dim2(1, 0, 1, 0) or Offset(0, height),
		AutomaticSize = width and Enum.AutomaticSize.None or Enum.AutomaticSize.X,
		BackgroundTransparency = 1,
		ZIndex = 903,
	}, card)
	local paddingObject = Instance.new("UIPadding")
	paddingObject.PaddingLeft = UDim.new(0, padding)
	paddingObject.PaddingRight = UDim.new(0, padding)
	paddingObject.Parent = body
	local layout = Instance.new("UIListLayout")
	layout.FillDirection = Enum.FillDirection.Horizontal
	layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout.VerticalAlignment = Enum.VerticalAlignment.Center
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Padding = UDim.new(0, gap)
	layout.Parent = body
	return card, body
end

local function makeIxaKeyboard(parent, size, order)
	local root = new("Frame", {
		Name = "KeyboardIcon",
		Size = Offset(size, size),
		BackgroundTransparency = 1,
		LayoutOrder = order,
		ZIndex = 904,
	}, parent)
	local shell = new("Frame", {
		Name = "Shell",
		AnchorPoint = Vec2(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = Offset(size - 2, size - 4),
		BackgroundTransparency = 1,
		Radius = 2,
		Border = "Outline",
		ZIndex = 904,
	}, root)
	local stroke = shell:FindFirstChildOfClass("UIStroke")
	if stroke then
		bind(stroke, "Color", "InactiveText")
	end
	for row = 0, 1 do
		for column = 0, 3 do
			new("Frame", {
				Name = "Key",
				Position = Offset(3 + column * 2.5, 3 + row * 3.5),
				Size = Offset(1.5, 1.5),
				Bg = "InactiveText",
				BackgroundTransparency = 0.12,
				ZIndex = 905,
			}, root)
		end
	end
	return root
end

local function makeIxaClock(parent, size, order)
	local root = new(
		"Frame",
		{ Name = "ClockIcon", Size = Offset(size, size), BackgroundTransparency = 1, LayoutOrder = order, ZIndex = 904 },
		parent
	)
	local dial = new("Frame", {
		Name = "Dial",
		AnchorPoint = Vec2(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = Offset(size - 2, size - 2),
		BackgroundTransparency = 1,
		Radius = FULL,
		Border = "Outline",
		ZIndex = 904,
	}, root)
	local stroke = dial:FindFirstChildOfClass("UIStroke")
	if stroke then
		bind(stroke, "Color", "InactiveText")
	end
	new("Frame", {
		Name = "HourHand",
		AnchorPoint = Vec2(0.5, 1),
		Position = UDim2.new(0.5, 0, 0.55, 0),
		Size = Offset(1, math.max(3, math.floor(size * 0.24))),
		Bg = "InactiveText",
		ZIndex = 905,
	}, root)
	new("Frame", {
		Name = "MinuteHand",
		AnchorPoint = Vec2(0, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = Offset(math.max(3, math.floor(size * 0.28)), 1),
		Bg = "InactiveText",
		ZIndex = 905,
	}, root)
	return root
end

function Window:_layoutHotkeys(animated)
	local entries = self.HotkeyEntries
	for _, object in self.HotkeyOrder do
		local entry = entries[object]
		entry.NameWidth = math.ceil(entry.Label.TextBounds.X)
	end

	table.sort(self.HotkeyOrder, function(a, b)
		local ea, eb = entries[a], entries[b]
		if ea.NameWidth ~= eb.NameWidth then
			return ea.NameWidth < eb.NameWidth
		end
		return string.lower(ea.Name) < string.lower(eb.Name)
	end)
	local maxWidth = math.ceil(self.HotkeysHeader.AbsoluteSize.X)
	for _, object in self.HotkeyOrder do
		local entry = entries[object]
		local nameCard = 28 + entry.NameWidth
		if entry.Worth.Visible then
			nameCard += 10 + math.ceil(entry.Worth.TextBounds.X)
		end
		local keyCard = math.max(32, 24 + math.ceil(entry.KeyLabel.TextBounds.X))
		entry.NameCard.Size = Offset(nameCard, 32)
		entry.KeyCard.Size = Offset(keyCard, 32)
		local rowWidth = (entry.Thumb and 37 or 0) + nameCard + 5 + keyCard + 4
		entry.Frame.Size = Offset(rowWidth, 36)
		maxWidth = math.max(maxWidth, rowWidth)
	end
	self.HotkeysContent.Size = Offset(maxWidth, #self.HotkeyOrder * 36)
	for index, object in self.HotkeyOrder do
		local entry = entries[object]
		entry.Frame.LayoutOrder = index
		if not entry.Frame.Visible then
			entry.Frame.Visible = true
		end
	end
	if not self.Moved[self.Hotkeys] and not self.OverlayAnimating[self.Hotkeys] then
		self:_placeOverlays()
	end
end

function Window:_paintHotkey(entry, animated)
	if not entry.Rail then
		return
	end
	local preset = animated and "Fast" or false
	refresh(entry.Rail, preset)
	refresh(entry.Bead, preset)
	place(entry.Bead, "Position", UDim2.new(entry.Lit and 0.68 or 0.32, 0, 0.5, 0), animated, "Knob")
	place(entry.Bead, "BackgroundTransparency", entry.Lit and 0 or 0.45, animated, "Fast")
end

local function setHotkeyWorth(entry, worth)
	if worth and worth ~= "" then
		entry.Worth.Visible = true
		setText(entry.Worth, worth)
	else
		entry.Worth.Visible = false
	end
end

function Window:SetHotkey(object, data)
	local entry = self.HotkeyEntries[object]
	if entry then
		entry.Name = data.Name or "Key"
		entry.Press = data.Press
		entry.Lit = data.Lit == true
		setText(entry.Label, entry.Name)
		setText(entry.KeyLabel, data.Key or "-")
		setHotkeyWorth(entry, data.Worth)
		self:_paintHotkey(entry, true)
		self:_layoutHotkeys(true)
		return
	end
	local frame = new("Frame", {
		Name = "HotkeyRow",
		Size = Offset(0, 36),
		BackgroundTransparency = 1,
		Visible = false,
		ZIndex = 902,
	}, self.HotkeysContent)
	local rowLayout = Instance.new("UIListLayout")
	rowLayout.FillDirection = Enum.FillDirection.Horizontal
	rowLayout.VerticalAlignment = Enum.VerticalAlignment.Center
	rowLayout.SortOrder = Enum.SortOrder.LayoutOrder
	rowLayout.Padding = UDim.new(0, 5)
	rowLayout.Parent = frame
	entry = { Frame = frame, Name = data.Name or "Key", Lit = data.Lit == true, Press = data.Press }
	if data.Art then
		local thumb, thumbBody = self.HotkeysCardBuilder(frame, "ThumbCard", 0, 32, 32, 0, 0)
		entry.Thumb = thumb
		entry.Rail = new("Frame", {
			Name = "Rail",
			Bg = function()
				return entry.Lit and Current.Accent or Current.Background
			end,
			Size = Offset(24, 13),
			Radius = FULL,
			ZIndex = 906,
		}, thumbBody)
		entry.Bead = new("Frame", {
			Name = "Bead",
			Bg = function()
				return entry.Lit and Current.Background or Color3.new(1, 1, 1)
			end,
			BackgroundTransparency = 0.45,
			AnchorPoint = Vec2(0.5, 0.5),
			Position = UDim2.new(0.32, 0, 0.5, 0),
			Size = Offset(9, 9),
			Radius = FULL,
			ZIndex = 907,
		}, entry.Rail)
		local click = new("TextButton", { Name = "Click", Size = Dim2(1, 0, 1, 0), ZIndex = 910 }, thumb)
		click.MouseButton1Click:Connect(function()
			if entry.Press then
				entry.Press()
			end
		end)
	end
	local nameCard, nameBody = self.HotkeysCardBuilder(frame, "NameCard", 1, nil, 32, 14, 10)
	entry.NameCard = nameCard
	entry.Label = new("TextLabel", {
		Name = "Name",
		AutomaticSize = Enum.AutomaticSize.X,
		Size = Offset(0, 20),
		BackgroundTransparency = 1,
		TextSize = 14,
		Weight = Enum.FontWeight.Medium,
		Fg = "Text",
		TextTransparency = 0.05,
		LayoutOrder = 1,
		ZIndex = 906,
	}, nameBody)
	entry.Worth = new("TextLabel", {
		Name = "Worth",
		AutomaticSize = Enum.AutomaticSize.X,
		Size = Offset(0, 20),
		BackgroundTransparency = 1,
		TextSize = 14,
		Weight = Enum.FontWeight.Medium,
		Fg = "InactiveText",
		TextTransparency = 0.25,
		LayoutOrder = 2,
		Visible = false,
		ZIndex = 906,
	}, nameBody)
	local keyCard, keyBody = self.HotkeysCardBuilder(frame, "KeyCard", 2, nil, 32, 12, 0)
	entry.KeyCard = keyCard
	entry.KeyLabel = new("TextLabel", {
		Name = "Key",
		AutomaticSize = Enum.AutomaticSize.X,
		Size = Offset(0, 20),
		BackgroundTransparency = 1,
		TextSize = 14,
		Weight = Enum.FontWeight.Medium,
		Fg = "Accent",
		TextTransparency = 0.1,
		ZIndex = 906,
	}, keyBody)
	entry.Fader = newFader(frame)
	entry.NameWidth = 0
	self.HotkeyEntries[object] = entry
	table.insert(self.HotkeyOrder, object)
	setText(entry.Label, entry.Name)
	setText(entry.KeyLabel, data.Key or "-")
	setHotkeyWorth(entry, data.Worth)
	self:_paintHotkey(entry, false)
	local function fitRow()
		if frame.Parent then
			self:_layoutHotkeys(true)
		end
	end
	entry.Label:GetPropertyChangedSignal("TextBounds"):Connect(fitRow)
	entry.Worth:GetPropertyChangedSignal("TextBounds"):Connect(fitRow)
	entry.KeyLabel:GetPropertyChangedSignal("TextBounds"):Connect(fitRow)
	entry.Fader:Show(nil, "Smooth")
	if self.OverlayEnabled[self.Hotkeys] ~= false then
		self:SetOverlayVisible(self.Hotkeys, true)
	end
	self:_layoutHotkeys(true)
end

function Window:SetHotkeyLit(object, lit)
	local entry = self.HotkeyEntries[object]
	lit = lit == true
	if not entry or entry.Lit == lit then
		return
	end
	entry.Lit = lit
	self:_paintHotkey(entry, true)
end

function Window:RemoveHotkey(object)
	local entry = self.HotkeyEntries[object]
	if not entry then
		return
	end
	self.HotkeyEntries[object] = nil
	local index = table.find(self.HotkeyOrder, object)
	if index then
		table.remove(self.HotkeyOrder, index)
	end
	entry.Fader:Hide(function()
		entry.Frame:Destroy()
	end, "Smooth")
	self:_layoutHotkeys(true)
	if #self.HotkeyOrder == 0 and self.OverlayTarget[self.Hotkeys] == true then
		self:SetOverlayVisible(self.Hotkeys, false)
	end
end

function Window:SetHotkeyActive(object, active)
	if active and object.Key ~= nil then
		self:SetHotkey(object, { Name = object.Name or "Key", Key = keyName(object.Key) })
	else
		self:RemoveHotkey(object)
	end
end

function Window:Notify(options)
	if type(options) == "string" then
		options = { Text = options }
	end
	local frame = new(
		"Frame",
		{ Bg = "Background", Size = Offset(60, 28), Radius = Metrics.FloatRadius, Border = "Outline", Visible = false },
		self.Notifications
	)
	local tones = {
		success = RGB(112, 205, 132),
		info = RGB(126, 170, 255),
		warning = RGB(255, 198, 96),
		error = RGB(255, 108, 108),
	}
	local kind = tones[options.Type] and options.Type or "success"
	local tone = tones[kind]
	local maxW = math.max(120, math.min(340, self.Screen.AbsoluteSize.X - 100))
	makeIcon(frame, options.Icon or (kind == "success" and "check" or "target"), 14, function()
		return tone
	end, "Background", { Position = Offset(8, 7) })
	local text = label(
		frame,
		{ Text = options.Text, TextSize = 12, X = 28, RowH = 28, W = maxW, Truncate = Enum.TextTruncate.AtEnd }
	)
	local entry = { Frame = frame, Fader = newFader(frame) }
	local function fit()
		frame.Size = Offset(math.min(math.ceil(text.TextBounds.X), maxW) + 38, 28)
	end
	text:GetPropertyChangedSignal("TextBounds"):Connect(fit)
	fit()
	table.insert(self.NotifyStack, 1, entry)
	local function stack()
		local count = #self.NotifyStack
		for index, item in self.NotifyStack do
			local y = (count - index) * 36
			if not item.Placed then
				item.Placed = true
				item.Frame.Position = Offset(-36, y)
			end
			animate(item.Frame, "Position", Offset(0, y), "Settle")
		end
	end
	function entry.Dismiss()
		if entry.Gone then
			return
		end
		entry.Gone = true
		table.remove(self.NotifyStack, table.find(self.NotifyStack, entry))
		animate(frame, "Position", Offset(-36, frame.Position.Y.Offset), "Smooth")
		entry.Fader:Hide(function()
			frame:Destroy()
		end)
		stack()
	end
	stack()
	entry.Fader:Show()
	if #self.NotifyStack > 6 then
		self.NotifyStack[#self.NotifyStack].Dismiss()
	end
	task.delay(options.Duration or 3, entry.Dismiss)
end

local function outlineShape(shape, color, thickness, transparency)
	local stroke = Instance.new("UIStroke")
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	stroke.Color = color
	stroke.Thickness = thickness or 1
	stroke.Transparency = transparency or 0
	stroke.Parent = shape
	return stroke
end

local function seasonalShape(parent, name, x, y, width, height, color, radius, rotation, zIndex, transparency)
	return new("Frame", {
		Name = name,
		Position = Offset(x, y),
		Size = Offset(width, height),
		BackgroundColor3 = color,
		BackgroundTransparency = transparency or 0,
		Radius = radius or FULL,
		Rotation = rotation or 0,
		ZIndex = zIndex or 35,
	}, parent)
end

local function buildHalloweenIcon(parent, kind, x, y, index)
	local iconSize = kind == "Broom" and 66 or 54
	local root = new("Frame", {
		Name = kind .. "Silhouette",
		Position = UDim2.fromScale(x, y),
		Size = Offset(iconSize, iconSize),
		BackgroundTransparency = 1,
		Active = false,
		Selectable = false,
		ZIndex = 34,
	}, parent)
	root:SetAttribute("FloatIndex", index)
	root:SetAttribute("BaseX", x)
	root:SetAttribute("BaseY", y)
	if kind == "Pumpkin" then
		local shade, edge = RGB(255, 137, 48), RGB(255, 194, 105)
		local left = seasonalShape(root, "PumpkinRib", 4, 22, 21, 24, shade, FULL, 0, 35, 0.08)
		local right = seasonalShape(root, "PumpkinRib", 28, 22, 21, 24, shade, FULL, 0, 35, 0.08)
		outlineShape(left, edge, 1, 0.58)
		outlineShape(right, edge, 1, 0.58)
		local body = seasonalShape(root, "PumpkinBody", 13, 18, 32, 30, shade, FULL, 0, 35, 0.03)
		outlineShape(body, edge, 1, 0.5)
		seasonalShape(root, "PumpkinStem", 26, 8, 8, 15, RGB(91, 158, 88), 3, 9, 37, 0)
		seasonalShape(root, "PumpkinEye", 21, 29, 5, 8, RGB(60, 29, 34), 2, 18, 37, 0)
		seasonalShape(root, "PumpkinEye", 34, 29, 5, 8, RGB(60, 29, 34), 2, -18, 37, 0)
		seasonalShape(root, "PumpkinMouth", 25, 41, 11, 3, RGB(60, 29, 34), 2, 0, 37, 0)
	elseif kind == "Ghost" then
		local shade, edge = RGB(242, 241, 255), RGB(190, 177, 230)
		local tail = seasonalShape(root, "GhostShroud", 12, 26, 33, 25, shade, 13, 0, 35, 0.03)
		local head = seasonalShape(root, "GhostHead", 16, 8, 26, 30, shade, FULL, 0, 36, 0.02)
		outlineShape(head, edge, 1, 0.66)
		outlineShape(tail, edge, 1, 0.72)
		seasonalShape(root, "GhostEye", 23, 26, 4, 8, RGB(43, 34, 58), FULL, -5, 37, 0)
		seasonalShape(root, "GhostEye", 34, 26, 4, 8, RGB(43, 34, 58), FULL, 5, 37, 0)
	elseif kind == "Skull" then
		local bone, edge, ink = RGB(233, 225, 244), RGB(255, 243, 224), RGB(51, 35, 57)
		local cranium = seasonalShape(root, "SkullCranium", 11, 5, 34, 31, bone, 15, 0, 35, 0.03)
		local jaw = seasonalShape(root, "SkullJaw", 16, 28, 24, 17, bone, 5, 0, 35, 0.02)
		outlineShape(cranium, edge, 1, 0.62)
		outlineShape(jaw, edge, 1, 0.68)
		seasonalShape(root, "SkullSocket", 17, 20, 9, 10, ink, FULL, 0, 37, 0)
		seasonalShape(root, "SkullSocket", 31, 20, 9, 10, ink, FULL, 0, 37, 0)
		seasonalShape(root, "SkullNose", 26, 31, 4, 5, ink, 1, 45, 37, 0)
		for i = 1, 4 do
			seasonalShape(root, "SkullTooth", 19 + (i - 1) * 5, 38, 2, 6, edge, 1, 0, 37, 0)
		end
	elseif kind == "Broom" then
		local wood, straw = RGB(116, 75, 63), RGB(218, 177, 116)
		seasonalShape(root, "BroomHandle", 31, 5, 3, 53, wood, 2, 28, 35, 0.04)
		for i = 1, 7 do
			seasonalShape(
				root,
				"BroomStraw",
				12 + i * 4,
				35 + math.abs(4 - i) * 2,
				3,
				22 - math.abs(4 - i) * 2,
				straw,
				2,
				20 + (i - 4) * 5,
				35,
				0.03
			)
		end
	end
	return root
end

local function buildHalloweenWeb(parent)
	local web = new("Frame", {
		Name = "Spiderweb",
		AnchorPoint = Vec2(1, 0),
		Position = Dim2(1, -2, 0, 2),
		Size = Offset(88, 88),
		BackgroundTransparency = 1,
		ZIndex = 34,
	}, parent)
	local color, origin = RGB(166, 153, 184), Vec2(88, 0)
	local rays = { Vec2(8, 0), Vec2(34, 3), Vec2(66, 16), Vec2(87, 42), Vec2(86, 77) }
	local function line(x1, y1, x2, y2, alpha, width)
		local dx, dy = x2 - x1, y2 - y1
		local segment = new("Frame", {
			Name = "WebThread",
			AnchorPoint = Vec2(0.5, 0.5),
			Position = Offset((x1 + x2) / 2, (y1 + y2) / 2),
			Size = Offset(math.sqrt(dx * dx + dy * dy), width or 1),
			Rotation = math.deg(math.atan2(dy, dx)),
			BackgroundColor3 = color,
			BackgroundTransparency = alpha,
			ZIndex = 35,
		}, web)
		return segment
	end
	for _, point in rays do
		line(origin.X, origin.Y, point.X, point.Y, 0.62, 1)
	end
	for _, radius in { 0.25, 0.48, 0.71, 0.94 } do
		for index = 1, #rays - 1 do
			local first, second = rays[index], rays[index + 1]
			line(
				origin.X + (first.X - origin.X) * radius,
				origin.Y + (first.Y - origin.Y) * radius,
				origin.X + (second.X - origin.X) * radius,
				origin.Y + (second.Y - origin.Y) * radius,
				0.68,
				1
			)
		end
	end
	return web
end

function Window:_buildSeasonalDecorations()
	local fx = new("Frame", {
		Name = "SeasonalFX",
		Size = Dim2(1, 0, 1, 0),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		Active = false,
		Selectable = false,
		ZIndex = -1,
	}, self.Root)
	self.SeasonFX = fx
	local winterFx = new("Frame", {
		Name = "WinterLayer",
		Size = Dim2(1, 0, 1, 0),
		BackgroundTransparency = 1,
		Active = false,
		Selectable = false,
		ZIndex = 30,
		Visible = false,
	}, fx)
	local halloweenFx = new("Frame", {
		Name = "HalloweenLayer",
		Size = Dim2(1, 0, 1, 0),
		BackgroundTransparency = 1,
		Active = false,
		Selectable = false,
		ZIndex = 31,
		Visible = false,
	}, fx)
	self.WinterFader, self.HalloweenFader = newFader(winterFx), newFader(halloweenFx)
	self.SeasonSnow, self.SeasonLights, self.SeasonGhosts, self.GarlandSegments = {}, {}, {}, {}
	self.ThemeNodes, self.ThemeLines = {}, {}
	local themeNetwork = new("Frame", {
		Name = "ThemeNetwork",
		Size = Dim2(1, 0, 1, 0),
		BackgroundTransparency = 1,
		Active = false,
		Selectable = false,
		ZIndex = 30,
	}, fx)
	self.ThemeNetwork = themeNetwork
	local rng = Random.new(1337)
	for index = 1, 30 do
		local angle, speed = rng:NextNumber(0, math.pi * 2), rng:NextNumber(0.015, 0.035)
		local dot = new("Frame", {
			Name = "NetworkPoint",
			AnchorPoint = Vec2(0.5, 0.5),
			Size = Offset(3, 3),
			BackgroundColor3 = Color3.new(1, 1, 1),
			BackgroundTransparency = 0.25,
			Radius = FULL,
			ZIndex = 31,
			Visible = false,
		}, themeNetwork)
		table.insert(self.ThemeNodes, {
			Frame = dot,
			X = rng:NextNumber(0.03, 0.97),
			Y = rng:NextNumber(0.04, 0.96),
			VX = math.cos(angle) * speed,
			VY = math.sin(angle) * speed,
		})
	end
	local lineCount = UserInputService.TouchEnabled and 60 or 90
	for index = 1, lineCount do
		table.insert(
			self.ThemeLines,
			new("Frame", {
				Name = "NetworkLine",
				AnchorPoint = Vec2(0.5, 0.5),
				Size = Offset(0, 1),
				BackgroundColor3 = Color3.new(1, 1, 1),
				BackgroundTransparency = 1,
				ZIndex = 30,
				Visible = false,
			}, themeNetwork)
		)
	end
	local lightColors =
		{ RGB(220, 60, 68), RGB(220, 165, 50), RGB(60, 190, 120), RGB(80, 150, 220), RGB(210, 100, 170) }
	for i = 1, 12 do
		local segment = new("Frame", {
			Name = "GarlandWireSegment",
			AnchorPoint = Vec2(0.5, 0.5),
			Size = Dim2(1 / 12, 0, 0, 1),
			BackgroundColor3 = RGB(42, 78, 54),
			BackgroundTransparency = 0.35,
			ZIndex = 32,
		}, winterFx)
		segment:SetAttribute("SegmentIndex", i)
		table.insert(self.GarlandSegments, segment)
	end
	for i = 1, 13 do
		local x = 0.045 + (i - 1) * 0.076
		local nodeY = 3 + math.sin((i - 1) / 12 * math.pi) * 7
		local color = lightColors[(i - 1) % #lightColors + 1]
		local outerGlow = new("Frame", {
			Name = "BulbBloomOuter",
			AnchorPoint = Vec2(0.5, 0),
			Position = UDim2.new(x, 0, 0, nodeY + 3),
			Size = Offset(10, 11),
			Radius = FULL,
			BackgroundColor3 = color,
			BackgroundTransparency = 0.96,
			ZIndex = 33,
		}, winterFx)
		local glow = new("Frame", {
			Name = "BulbBloom",
			AnchorPoint = Vec2(0.5, 0),
			Position = UDim2.new(x, 0, 0, nodeY + 4),
			Size = Offset(6, 7),
			Radius = FULL,
			BackgroundColor3 = color,
			BackgroundTransparency = 0.80,
			ZIndex = 34,
		}, winterFx)
		local socket = new("Frame", {
			Name = "BulbSocket",
			AnchorPoint = Vec2(0.5, 0),
			Position = UDim2.new(x, 0, 0, nodeY + 1),
			Size = Offset(2, 3),
			Radius = 1,
			BackgroundColor3 = RGB(42, 60, 46),
			ZIndex = 35,
		}, winterFx)
		local bulb = new("Frame", {
			Name = "GarlandBulb",
			AnchorPoint = Vec2(0.5, 0),
			Position = UDim2.new(x, 0, 0, nodeY + 4),
			Size = Offset(3, 4),
			Radius = FULL,
			BackgroundColor3 = color,
			ZIndex = 36,
		}, winterFx)
		outlineShape(bulb, color:Lerp(Color3.new(1, 1, 1), 0.3), 0.9, 0.18)
		bulb:SetAttribute("LightIndex", i)
		bulb:SetAttribute("BaseX", x)
		bulb:SetAttribute("BulbColor", color)
		glow:SetAttribute("LightIndex", i)
		outerGlow:SetAttribute("LightIndex", i)
		socket:SetAttribute("LightIndex", i)
		table.insert(
			self.SeasonLights,
			{ Bulb = bulb, Glow = glow, OuterGlow = outerGlow, Socket = socket, X = x, Color = color }
		)
	end
	for i = 1, 12 do
		local snow = new("TextLabel", {
			Name = "Snowflake",
			Text = i % 3 == 0 and "✦" or "❄",
			TextSize = 10 + (i % 4) * 3,
			TextColor3 = RGB(225, 243, 255),
			TextTransparency = 0.15,
			BackgroundTransparency = 1,
			Position = UDim2.new(0.06 + ((i * 37) % 86) / 100, 0, (i * 19 % 90) / 100, 0),
			Size = Offset(18, 18),
			ZIndex = 34,
		}, winterFx)
		snow:SetAttribute("SnowIndex", i)
		table.insert(self.SeasonSnow, snow)
	end
	self.SeasonClock = 0
	self:_updateSeasonalDecorations(self.ThemeName)
end

function Window:_updateSeasonalDecorations(name)
	local fx = self.SeasonFX
	if not fx then
		return
	end
	fx.Visible = true
	self.ThemeNetwork.Visible = true
	self:_updateThemeNetwork(0)
	task.defer(function()
		if self.Screen and self.Screen.Parent then
			self:_updateThemeNetwork(0)
		end
	end)
	local winter, halloween = false, false
	self:_tintNetwork()
	if winter and not self.WinterFader.Root.Visible then
		self.WinterFader:Show(nil, "Soft")
	elseif not winter and self.WinterFader.Root.Visible then
		self.WinterFader:Hide(nil, "Smooth")
	end
	if halloween and not self.HalloweenFader.Root.Visible then
		self.HalloweenFader:Show(nil, "Soft")
	elseif not halloween and self.HalloweenFader.Root.Visible then
		self.HalloweenFader:Hide(nil, "Smooth")
	end
end

function Window:_updateThemeNetwork(dt)
	local network = self.ThemeNetwork
	if not network or not network.Visible then
		return
	end

	local now = os.clock()
	local cache = self.NetCache
	if not cache then
		cache = { Pos = {}, Line = {}, At = -1, W = 1, H = 1 }
		self.NetCache = cache
	end
	if now - cache.At > 0.5 then
		cache.At = now
		local scale = self.Scale and self.Scale.Scale or 1
		if scale <= 0 then
			scale = 1
		end
		local size = network.AbsoluteSize / scale
		cache.W, cache.H = math.max(size.X, 1), math.max(size.Y, 1)
	end
	local width, height = cache.W, cache.H
	local nodes, pool = self.ThemeNodes, self.ThemeLines
	local touchDevice = UserInputService.TouchEnabled
	local density = touchDevice and 13000 or 9500
	local maxNodes = math.min(touchDevice and 22 or 30, #nodes)
	local active = math.clamp(math.floor(width * height / density), 14, maxNodes)
	local maxDist = math.clamp(math.sqrt(width * height / active) * 1.45, 90, 190)
	local posCache = cache.Pos
	for index, node in nodes do
		local on = index <= active
		if node.Frame.Visible ~= on then
			node.Frame.Visible = on
		end
		if on then
			node.X += node.VX * dt
			node.Y += node.VY * dt
			if node.X < 0.02 or node.X > 0.98 then
				node.VX = -node.VX
				node.X = math.clamp(node.X, 0.02, 0.98)
			end
			if node.Y < 0.03 or node.Y > 0.97 then
				node.VY = -node.VY
				node.Y = math.clamp(node.Y, 0.03, 0.97)
			end

			local px, py = floor(node.X * width), floor(node.Y * height)
			local last = posCache[node]
			if not last or last[1] ~= px or last[2] ~= py then
				posCache[node] = { px, py }
				node.Frame.Position = UDim2.fromScale(node.X, node.Y)
			end
		end
	end
	local lineCache = cache.Line
	local used, total, limit = 0, #pool, maxDist * maxDist
	local lineCap = math.min(total, touchDevice and 60 or 90)
	for i = 1, active - 1 do
		if used >= lineCap then
			break
		end
		local a = nodes[i]
		for j = i + 1, active do
			if used >= lineCap then
				break
			end
			local b = nodes[j]
			local dx, dy = (b.X - a.X) * width, (b.Y - a.Y) * height
			local squared = dx * dx + dy * dy
			if squared < limit then
				local distance = math.sqrt(squared)
				used += 1
				local frame = pool[used]
				local lc = lineCache[used]
				if not lc then
					lc = { 0, 0, 0, 0, 0, 0 }
					lineCache[used] = lc
				end
				if not frame.Visible then
					frame.Visible = true
				end
				local mx, my = floor((a.X + b.X) * 0.5 * width), floor((a.Y + b.Y) * 0.5 * height)
				if mx ~= lc[1] or my ~= lc[2] then
					lc[1], lc[2] = mx, my
					frame.Position = UDim2.fromScale((a.X + b.X) / 2, (a.Y + b.Y) / 2)
				end
				local len = floor(distance)
				if len ~= lc[3] then
					lc[3] = len
					frame.Size = UDim2.fromOffset(len, 1)
				end
				local rot = floor(math.deg(math.atan2(dy, dx)) * 2) / 2
				if rot ~= lc[4] then
					lc[4] = rot
					frame.Rotation = rot
				end

				local tr = floor((0.4 + 0.45 * (distance / maxDist)) * 20) / 20
				if tr ~= lc[5] then
					lc[5] = tr
					frame.BackgroundTransparency = tr
				end
			end
		end
	end
	local prevUsed = cache.Used or total
	for i = used + 1, math.min(prevUsed, total) do
		if pool[i].Visible then
			pool[i].Visible = false
		end
	end
	cache.Used = used
end

function Window:_stepSeasonalDecorations(dt)
	if not self.Visible or not self.Holder.Visible or not self.SeasonFX or not self.SeasonFX.Visible then
		return
	end
	self.SeasonClock += dt
	local clock = self.SeasonClock
	self.ThemeNetworkClock = (self.ThemeNetworkClock or 0) + dt
	local networkInterval = UserInputService.TouchEnabled and (1 / 10) or (1 / 15)
	if self.VisibilityTransition then
		networkInterval *= 2
	end
	if self.ThemeNetworkClock >= networkInterval then
		self:_updateThemeNetwork(self.ThemeNetworkClock)
		self.ThemeNetworkClock %= networkInterval
	end
end

function Window:_tintNetwork()
	local color = Current.Network or Current.Gradient
	if self.NetTint == color then
		return
	end
	self.NetTint = color
	for _, node in self.ThemeNodes or {} do
		node.Frame.BackgroundColor3 = color
	end
	for _, line in self.ThemeLines or {} do
		line.BackgroundColor3 = color
	end
end

local ThemeKeys = {
	{ "Background", "Background" },
	{ "Accent", "Accent" },
	{ "Gradient", "Gradient" },
	{ "Text", "Text" },
	{ "Tab", "Tab" },
	{ "Inline", "Inline" },
	{ "Element", "Element" },
	{ "Outline", "Outline" },
	{ "HoveredElement", "Hovered Element" },
	{ "InactiveText", "Inactive Text" },
	{ "Network", "Background Lines" },
}

function Window:_applyColors(theme)
	for key, value in theme do
		if typeof(value) == "Color3" then
			Current[key] = value
		end
	end
	local seen = {}
	for _, set in ByKey do
		for inst in set do
			if not seen[inst] then
				seen[inst] = true
				refresh(inst, "Fast")
			end
		end
	end
	for inst in Dynamic do
		if not seen[inst] then
			seen[inst] = true
			refresh(inst, "Fast")
		end
	end
	self:_tintNetwork()
end

function Window:SetTheme(name, silent)
	local theme = Themes[name]
	if not theme then
		return false
	end
	self.ThemeName = name
	self:_applyColors(theme)
	self:_updateSeasonalDecorations(name)
	if not silent then
		self:Notify({ Text = ('Theme set to "%s".'):format(name), Type = "success" })
	end
	return true
end

function Window:ThemeList()
	local list = table.clone(ThemeOrder)
	local custom = {}
	for name in self.CustomThemes or {} do
		table.insert(custom, name)
	end
	table.sort(custom)
	for _, name in custom do
		table.insert(list, name)
	end
	return list
end

function Window:GetThemes()
	return self:ThemeList()
end

function Window:IsBuiltinTheme(name)
	for _, builtin in ThemeOrder do
		if builtin == name then
			return true
		end
	end
	return name == "Obsidian"
end

function Window:AddCustomTheme(name, colors)
	if type(name) ~= "string" or name == "" or self:IsBuiltinTheme(name) then
		return false
	end
	local theme = {}
	for _, entry in ThemeKeys do
		local value = colors[entry[1]]
		theme[entry[1]] = typeof(value) == "Color3" and value or Themes.Default[entry[1]]
	end
	theme.Shadow = BLACK
	self.CustomThemes = self.CustomThemes or {}
	self.CustomThemes[name] = theme
	Themes[name] = theme
	return true
end

function Window:RemoveCustomTheme(name)
	if not (self.CustomThemes and self.CustomThemes[name]) then
		return false
	end
	self.CustomThemes[name] = nil
	Themes[name] = nil
	if self.ThemeName == name then
		self:SetTheme("Default", true)
	end
	return true
end

function Window:_registerCustomThemeFlag(onChanged)
	self.Flags["Menu/CustomThemes"] = {
		Proxy = {
			Get = function()
				local out = {}
				for name, theme in self.CustomThemes or {} do
					local data = {}
					for _, entry in ThemeKeys do
						local color = theme[entry[1]]
						if typeof(color) == "Color3" then
							data[entry[1]] = color:ToHex()
						end
					end
					out[name] = data
				end
				return out
			end,
			Set = function(value)
				assert(type(value) == "table", "bad custom themes")
				for old in table.clone(self.CustomThemes or {}) do
					Themes[old] = nil
				end
				self.CustomThemes = {}
				for name, data in value do
					if type(name) == "string" and type(data) == "table" then
						local colors = {}
						for _, entry in ThemeKeys do
							local hex = data[entry[1]]
							if type(hex) == "string" then
								local ok, color = pcall(Color3.fromHex, hex)
								if ok then
									colors[entry[1]] = color
								end
							end
						end
						self:AddCustomTheme(name, colors)
					end
				end
				if not Themes[self.ThemeName] then
					self:SetTheme("Default", true)
				end
				if onChanged then
					onChanged()
				end
			end,
		},
	}
end

function Window:SetWatermarkItem(key, value)
	local state = self.WatermarkState
	if not state or state[key] == nil then
		return false
	end
	state[key] = value and true or false
	if self.WatermarkApply then
		self.WatermarkApply()
	end
	return true
end

function Window:GetWatermarkOptions()
	return {
		{ "Brand", "Logo & Title", true },
		{ "User", "Username", true },
		{ "Fps", "FPS", true },
		{ "Ping", "Ping", true },
		{ "Time", "Time", true },
		{ "Seconds", "Show Seconds", false },
		{ "Date", "Date", false },
		{ "Players", "Players", false },
		{ "Memory", "Memory", false },
		{ "Session", "Session Time", false },
		{ "Place", "Game Name", false },
		{ "Executor", "Executor", false },
		{ "Position", "Position", false },
	}
end

function Window:SetCasing(name, silent)
	Casing = name
	applyTextSettings()
	if not silent then
		self:Notify(('Set casing to "%s".'):format(name))
	end
end

function Window:SetFont(name)
	FontFamily = Fonts[name] or name
	applyTextSettings()
end

function Window:SetTextWeight(name)
	BodyWeight = Enum.FontWeight[name]
	applyTextSettings()
end

function Window:CloseFloating()
	if self.OpenDropdown then
		self.OpenDropdown:Toggle(false)
	end
	self:ClosePopup()
	local optionSection = self.ActiveLegacyOptionSection
	if optionSection and optionSection.Close then
		optionSection:Close()
	end
end

function Window:ClosePopup()
	local popup = self.ActivePopup
	if not popup then
		return
	end
	self.ActivePopup = nil
	self.LastPopupAnchor, self.LastPopupTime = popup.Anchor, os.clock()
	if popup.OnClose then
		popup.OnClose()
	end
	local position = popup.Frame.Position
	animate(popup.Frame, "Position", Offset(position.X.Offset, position.Y.Offset - 4), "Fast")
	popup.Fader:Hide()
end

function Window:_openPopup(popup, anchor, absolute)
	if self.LastPopupAnchor == anchor and os.clock() - self.LastPopupTime < 0.2 then
		return false
	end
	self:ClosePopup()
	local point = toLayer(absolute)
	local viewport, size = self.Screen.AbsoluteSize, popup.Frame.Size

	local fit = math.min(1, (viewport.X - 16) / math.max(1, size.X.Offset), (viewport.Y - 16) / math.max(1, size.Y.Offset))
	local fitScale = popup.Frame:FindFirstChild("PopupFit")
	if not fitScale then
		fitScale = Instance.new("UIScale")
		fitScale.Name = "PopupFit"
		fitScale.Parent = popup.Frame
	end
	fitScale.Scale = fit
	local width, height = size.X.Offset * fit, size.Y.Offset * fit
	local x = math.clamp(floor(point.X), 8, math.max(8, viewport.X - width - 8))
	local y = math.clamp(floor(point.Y), 8, math.max(8, viewport.Y - height - 8))
	popup.Anchor = anchor
	popup.Frame.Position = Offset(x, y - 6)
	animate(popup.Frame, "Position", Offset(x, y), "Settle")
	popup.Fader:Show()
	self.ActivePopup = popup
	return true
end

function Window:OpenKeybindMenu(chip, object)
	local menu = self.KeybindMenu
	menu.Target = object
	menu.Paint(false)
	local p, s = chip.AbsolutePosition, chip.AbsoluteSize
	self:_openPopup(menu, chip, Vec2(p.X, p.Y + s.Y + Metrics.Gap))
end

function Window:OpenPicker(swatch, color)
	local picker = self.Picker
	if self.LastPopupAnchor == swatch and os.clock() - self.LastPopupTime < 0.2 then
		return
	end
	local p, s = swatch.AbsolutePosition, swatch.AbsoluteSize
	picker.Target = color
	picker.Sync()
	self:_openPopup(picker, swatch, Vec2(p.X - 8, p.Y + s.Y + Metrics.Pad))
end

function Window:_clamped(target, x, y)
	local screen, size, anchor = self.Screen.AbsoluteSize, target.AbsoluteSize, target.AnchorPoint
	local keep = math.min(60, size.X)
	local left = math.clamp(x - anchor.X * size.X, keep - size.X, math.max(keep - size.X, screen.X - keep))
	local top = math.clamp(y - anchor.Y * size.Y, 0, math.max(0, screen.Y - 30))
	return Offset(round(left + anchor.X * size.X), round(top + anchor.Y * size.Y))
end

function Window:_modalPosition(offsetY)
	return Offset(floor((self.Width - 420) / 2), floor((self.Height - 340) / 2) + offsetY)
end

local function evenClamp(value, minimum, maximum)
	local clamped = math.clamp(floor(value), minimum, math.max(minimum, maximum))
	return clamped - clamped % 2
end

function Window:_minHeight()
	local minimum = Metrics.SidebarTop + Metrics.TabH * 3 + Metrics.SidebarReserve
	return evenClamp(math.max(self.MinSize.Y, minimum), 0, math.huge)
end

function Window:_sidebarViewH()
	return math.max(0, self.Height - Metrics.SidebarTop - Metrics.SidebarReserve)
end

function Window:_clampSidebar()
	local maxScroll = math.max(0, self.TabList.CanvasSize.Y.Offset - self:_sidebarViewH())
	self.SidebarTarget = math.clamp(self.SidebarTarget or 0, 0, maxScroll)
	return self.SidebarTarget
end

function Window:_scrollSidebarTo(y, animated)
	self.SidebarTarget = y
	self:_clampSidebar()
	if animated then
		animate(self.TabList, "CanvasPosition", Vec2(0, self.SidebarTarget), "Soft")
	else
		snap(self.TabList, "CanvasPosition", Vec2(0, self.SidebarTarget))
	end
end

function Window:_revealInSidebar(y, animated)
	local view, current = self:_sidebarViewH(), self.SidebarTarget or 0
	local top, bottom = y - 22, y + Metrics.TabH + 8
	if top < current then
		self:_scrollSidebarTo(math.max(0, top), animated)
	elseif bottom > current + view then
		self:_scrollSidebarTo(bottom - view, animated)
	end
end

function Window:_fitSidebar()
	if not self.TabList then
		return
	end
	local contentH = self.SidebarY + Metrics.TabH / 2 + Metrics.Pad - Metrics.SidebarTop
	self.TabList.CanvasSize = Offset(0, contentH)
	self:_clampSidebar()
	if self.SidebarFade then
		self.SidebarFade()
	end
end

function Window:_updateTooltip(dt)
	local tip = self.Tooltip
	local target
	if not TouchOnly and self.Visible and not self.Search.Open and not self.ActivePopup and not self.OpenDropdown and self.CurrentTab then
		local point = mousePos()
		for _, item in self.TooltipItems do
			local section = item.Section
			if
				item.Visible
				and section.Tab == self.CurrentTab
				and not section.Dragging
				and inside(section.Column.Scroll, point)
				and inside(item.Frame, point)
			then
				target = item
				break
			end
		end
	end
	if target ~= tip.Item then
		tip.Item, tip.Time, tip.Shown = target, 0, false
		tip.Frame.Visible = false
	end
	if not target then
		return
	end
	tip.Time += dt
	if not tip.Shown and tip.Time >= 0.45 then
		tip.Shown = true
		setText(tip.Text, target.Tooltip)
		tip.Frame.Visible = true
	end
	if tip.Shown then
		local point, screen, size = mousePos(), self.Screen.AbsoluteSize, tip.Frame.AbsoluteSize
		local x = math.clamp(point.X + 14, 4, math.max(4, screen.X - size.X - 4))
		local y = math.clamp(point.Y + 18, 4, math.max(4, screen.Y - size.Y - 4))
		tip.Frame.Position = Offset(x, y)
	end
end

function Window:_applySize(width, height)
	self.Width, self.Height = width, height
	self.ColumnW = (width - Metrics.ContentX - Metrics.Pad * 3) / 2
	self.Holder.Size = Offset(width, height)
	for _, tab in self.Tabs do
		for index, column in tab.Columns do
			local x = Metrics.Pad + (index - 1) * (self.ColumnW + Metrics.Pad)
			column.Scroll.Position = Offset(x, 0)
			column.Scroll.Size = Dim2(0, self.ColumnW, 1, 0)
			column.FadeTop.Position, column.FadeTop.Size = Offset(x, 0), Offset(self.ColumnW, 14)
			column.FadeBottom.Position, column.FadeBottom.Size = Dim2(0, x, 1, -14), Offset(self.ColumnW, 14)
			column:ClampScroll()
			if column.Scroll.CanvasPosition.Y > column.Target then
				snap(column.Scroll, "CanvasPosition", Vec2(0, column.Target))
			end
		end
	end
	for _, job in self.ResizeJobs do
		job()
	end
	if self.TabList then
		self:_clampSidebar()
		snap(self.TabList, "CanvasPosition", Vec2(0, self.SidebarTarget))
	end
	if self.Search and not self.Search.Open then
		self.Search.Modal.Position = self:_modalPosition(0)
	end
end

function Window:SetSize(width, height)
	width = evenClamp(width, self.MinSize.X, math.huge)
	height = evenClamp(height, self:_minHeight(), math.huge)
	local position = self.Holder.Position
	snap(
		self.Holder,
		"Position",
		Offset(position.X.Offset + (width - self.Width) / 2, position.Y.Offset + (height - self.Height) / 2)
	)
	self.Moved[self.Holder] = true
	self.PanelRestPosition = self.Holder.Position
	self:_applySize(width, height)
end

function Window:_beginResize(axisX, axisY, onEnd)
	if self.Search.Open then
		return
	end
	self:CloseFloating()
	local start, startW, startH = mousePos(), self.Width, self.Height
	local minHeight = self:_minHeight()
	local position = self.Holder.Position
	local left, top = position.X.Offset - startW / 2, position.Y.Offset - startH / 2
	beginDrag(function(point)
		local delta, screen = point - start, self.Screen.AbsoluteSize
		local width = axisX == 1 and evenClamp(startW + delta.X, self.MinSize.X, screen.X - left - 4) or startW
		local height = axisY == 1 and evenClamp(startH + delta.Y, minHeight, screen.Y - top - 4) or startH
		if width == self.Width and height == self.Height then
			return
		end
		self.Moved[self.Holder] = true
		self.PanelRestPosition = Offset(left + width / 2, top + height / 2)
		snap(self.Holder, "Position", self.PanelRestPosition)
		self:_applySize(width, height)
	end, onEnd)
end

function Window:_buildResize()
	local hovering, resizing = 0, false
	local color = function()
		return (hovering > 0 or resizing) and Current.InactiveText or Current.Outline
	end
	local grip = makeIcon(
		self.Root,
		"grip",
		12,
		color,
		"Tab",
		{ AnchorPoint = Vec2(1, 1), Position = Dim2(1, -2, 1, -2), ZIndex = 15 }
	)
	local function handle(name, position, size, anchor, axisX, axisY)
		local button = new(
			"TextButton",
			{ Name = name, AnchorPoint = anchor, Position = position, Size = size, ZIndex = 16 },
			self.Root
		)
		hoverable(button, function()
			hovering += 1
			grip.Update()
		end, function()
			hovering -= 1
			grip.Update()
		end)
		button.MouseButton1Down:Connect(function()
			resizing = true
			grip.Update()
			self:_beginResize(axisX, axisY, function()
				resizing = false
				grip.Update()
			end)
		end)
		table.insert(self.ResizeHandles, button)
	end
	handle("ResizeRight", Dim2(1, 3, 0, 12), Dim2(0, 6, 1, -30), Vec2(1, 0), 1, 0)
	handle("ResizeBottom", Dim2(0, 12, 1, 3), Dim2(1, -30, 0, 6), Vec2(0, 1), 0, 1)
	handle("ResizeCorner", Dim2(1, 3, 1, 3), Offset(18, 18), Vec2(1, 1), 1, 1)
end

function Window:_makeDraggable(handle, target, allowed)
	handle.InputBegan:Connect(function(input)
		if not dragStart(input) then
			return
		end
		local start, origin = mousePos(), target.Position
		if allowed and not allowed(start) then
			return
		end
		beginDrag(function(point)
			local delta = point - start
			if delta.Magnitude < 1 and not self.Moved[target] then
				return
			end
			self.Moved[target] = true
			local position = self:_clamped(target, origin.X.Offset + delta.X, origin.Y.Offset + delta.Y)
			if target == self.Holder then
				self.PanelRestPosition = position
			end
			if target == self.Watermark or target == self.Hotkeys then
				self.OverlayRest[target] = position
			end
			animate(target, "Position", position, "Follow")
		end, nil, nil, input)
	end)
end

function Window:_overControl(point)
	if self.Search.Open then
		return true
	end
	if self.OpenDropdown and inside(self.OpenDropdown.Panel, point) then
		return true
	end
	if self.ActivePopup and inside(self.ActivePopup.Frame, point) then
		return true
	end
	if inside(self.SearchButton, point) then
		return true
	end
	for _, handle in self.ResizeHandles do
		if inside(handle, point) then
			return true
		end
	end
	for _, tab in self.Tabs do
		if inside(tab.Button, point) then
			return true
		end
	end
	if self.CurrentTab then
		for _, column in self.CurrentTab.Columns do
			if inside(column.Scroll, point) then
				for _, section in column.Sections do
					if inside(section.Root, point) then
						return true
					end
				end
			end
		end
	end
	return false
end

function Window:_popupFrame(width, height)
	local wrapper = new("Frame", { Size = Offset(width, height), Visible = false, Active = true }, self.Popups)
	local body = new(
		"TextButton",
		{ Bg = "Background", Size = Dim2(1, 0, 1, 0), Radius = Metrics.PopupRadius, Border = "Outline" },
		wrapper
	)
	addShadow(body, "Large")
	local controls = {}
	self:_makeDraggable(body, wrapper, function(point)
		for _, control in controls do
			if inside(control, point, 6) then
				return false
			end
		end
		return true
	end)
	return wrapper, body, controls
end

function Window:_buildKeybindMenu()
	local pad, gap, rowH = Metrics.Pad, Metrics.Gap, Metrics.InputH
	local width = 202
	local inner = width - pad * 2
	local half = (inner - gap) / 2
	local frame, body, controls = self:_popupFrame(width, pad * 2 + rowH * 2 + gap)
	local menu = { Frame = frame, Fader = newFader(frame), Target = nil }
	local pill = new("Frame", {
		Bg = "Accent",
		Size = Offset(half - 2, rowH - 2),
		Position = Offset(pad + half + gap + 1, pad + 1),
		Radius = Metrics.Radius,
		Border = "Outline",
	}, body)
	addGradient(pill)
	local onToggle = new("TextButton", { Position = Offset(pad, pad), Size = Offset(half, rowH), ZIndex = 2 }, body)
	centeredLabel(onToggle, half, { Text = "On Toggle", RowH = rowH })
	local onHold =
		new("TextButton", { Position = Offset(pad + half + gap, pad), Size = Offset(half, rowH), ZIndex = 2 }, body)
	centeredLabel(onHold, half, { Text = "On Hold", RowH = rowH })
	local reset = new("TextButton", {
		Position = Offset(pad + 1, pad + rowH + gap + 1),
		Size = Offset(inner - 2, rowH - 2),
		Radius = Metrics.Radius,
		Border = "Outline",
		BackgroundTransparency = 0,
	}, body)
	interactive(reset, "Element")
	addGradient(reset)
	table.insert(controls, onToggle)
	table.insert(controls, onHold)
	table.insert(controls, reset)
	local center = floor(inner / 2)
	makeIcon(reset, "reset", 14, "Text", "Element", { Position = Offset(center - 32, 5) })
	label(reset, { Text = "Reset", X = center - 12, RowH = rowH - 2, W = 50 })

	function menu.Paint(animated)
		local target = menu.Target
		if not target then
			return
		end
		local x = target.Mode == "Hold" and pad + half + gap or pad
		place(pill, "Position", Offset(x + 1, pad + 1), animated, "Knob")
	end
	onToggle.MouseButton1Click:Connect(function()
		if menu.Target then
			menu.Target.Mode = "Toggle"
			menu.Paint(true)
		end
	end)
	onHold.MouseButton1Click:Connect(function()
		if menu.Target then
			menu.Target.Mode = "Hold"
			menu.Paint(true)
		end
	end)
	reset.MouseButton1Click:Connect(function()
		if menu.Target then
			menu.Target:Set(nil)
		end
		self:ClosePopup()
	end)
	self.KeybindMenu = menu
end

function Window:_buildPicker()
	local pad, gap = Metrics.Pad, Metrics.Gap
	local width = 216
	local svW, svH, barW = width - pad * 3 - 12, 168, 12
	local alphaY = pad + svH + pad
	local labelY = alphaY + barW + pad
	local inputY = labelY + Metrics.Row + gap
	local frame, body, controls = self:_popupFrame(width, inputY + Metrics.InputH + pad)
	local picker =
		{ Frame = frame, Fader = newFader(frame), Target = nil, H = 0, S = 0, V = 1, Alpha = 0, Dragging = false }

	local sv = new("Frame", {
		BackgroundTransparency = 0,
		Position = Offset(pad + 1, pad + 1),
		Size = Offset(svW - 2, svH - 2),
		Radius = Metrics.Radius,
		Border = "Outline",
	}, body)
	local white = new("Frame", {
		BackgroundTransparency = 0,
		BackgroundColor3 = Color3.new(1, 1, 1),
		Size = Dim2(1, 0, 1, 0),
		Radius = Metrics.Radius,
	}, sv)
	new("UIGradient", { Transparency = NumberSequence.new(0, 1) }, white)
	local black = new("Frame", {
		BackgroundTransparency = 0,
		BackgroundColor3 = Color3.new(0, 0, 0),
		Size = Dim2(1, 0, 1, 0),
		Radius = Metrics.Radius,
	}, sv)
	new("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(1, 0) }, black)

	local function ringKnob(parent)
		local size = Metrics.PickerKnob
		local knob = new("Frame", {
			Name = "Knob",
			BackgroundTransparency = 0,
			AnchorPoint = Vec2(0.5, 0.5),
			Size = Offset(size, size),
			Radius = FULL,
			ZIndex = 3,
		}, parent)
		local ring = new("UIStroke", { Thickness = 2 }, knob)
		bind(ring, "Color", "Text")
		addShadow(knob, "PickerKnob")
		return knob
	end
	local svKnob = ringKnob(sv)
	picker.SVKnob = svKnob
	local INSET = (Metrics.PickerKnob + 4) / 2 - 1
	local function along(scale)
		return round(INSET - INSET * 2 * scale)
	end
	local function fromPointer(position, origin, length)
		return clamp01((position - origin - INSET) / (length - INSET * 2))
	end

	local hue = new("Frame", {
		BackgroundTransparency = 0,
		BackgroundColor3 = Color3.new(1, 1, 1),
		Position = Offset(pad * 2 + svW + 1, pad + 1),
		Size = Offset(barW - 2, svH - 2),
		Radius = Metrics.Radius,
		Border = "Outline",
	}, body)
	local keys = {}
	for index = 0, 6 do
		table.insert(keys, ColorSequenceKeypoint.new(index / 6, Color3.fromHSV((index / 6) % 1, 1, 1)))
	end
	new("UIGradient", { Rotation = 90, Color = ColorSequence.new(keys) }, hue)
	local hueKnob = ringKnob(hue)

	local alphaBar = new("Frame", {
		Bg = "Background",
		Position = Offset(pad + 1, alphaY + 1),
		Size = Offset(width - pad * 2 - 2, barW - 2),
		Radius = Metrics.Radius,
		Border = "Outline",
	}, body)
	local alphaClip = new("CanvasGroup", {
		Name = "AlphaClip",
		BackgroundTransparency = 0,
		BackgroundColor3 = Color3.new(1, 1, 1),
		Size = Dim2(1, 0, 1, 0),
		Radius = Metrics.Radius,
	}, alphaBar)
	for column = 0, 48 do
		for row = 0, 2 do
			if (column + row) % 2 == 1 then
				new("Frame", {
					BackgroundTransparency = 0,
					BackgroundColor3 = RGB(190, 190, 190),
					Position = Offset(column * 4, row * 4),
					Size = Offset(4, 4),
				}, alphaClip)
			end
		end
	end
	local alphaFill = new("Frame", { BackgroundTransparency = 0, Size = Dim2(1, 0, 1, 0) }, alphaClip)
	new("UIGradient", { Transparency = NumberSequence.new(0, 1) }, alphaFill)
	local alphaKnob = ringKnob(alphaBar)

	label(body, { Text = "Animations", X = pad, Y = labelY })
	local holder =
		new("Frame", { Position = Offset(pad, inputY), Size = Offset(width - pad * 2, Metrics.InputH) }, body)
	for _, control in { sv, hue, alphaBar, holder } do
		table.insert(controls, control)
	end

	local function paint()
		local color = Color3.fromHSV(picker.H, picker.S, picker.V)
		local pure = Color3.fromHSV(picker.H, 1, 1)
		sv.BackgroundColor3 = pure
		svKnob.BackgroundColor3 = color
		svKnob.Position = Dim2(picker.S, along(picker.S), 1 - picker.V, along(1 - picker.V))
		hueKnob.Position = Dim2(0.5, 0, picker.H, along(picker.H))
		hueKnob.BackgroundColor3 = pure
		alphaFill.BackgroundColor3 = color
		alphaKnob.Position = Dim2(picker.Alpha, along(picker.Alpha), 0.5, 0)
		alphaKnob.BackgroundColor3 = color
	end

	local function commit()
		paint()
		if picker.Target then
			picker.Target:Set(Color3.fromHSV(picker.H, picker.S, picker.V), picker.Alpha)
		end
	end

	function picker.Sync()
		local target = picker.Target
		if not target then
			return
		end
		local h, s, v = target.Value:ToHSV()
		if s > 0 and v > 0 then
			picker.H = h
		end
		picker.S, picker.V, picker.Alpha = s, v, target.Alpha or 0
		paint()
		if picker.Animation then
			picker.Animation:Set(target.Animation or "None", true)
		end
	end

	local function dragArea(area, knob, update)
		local pad = TouchOnly and 11 or 6
		local hit = new(
			"TextButton",
			{ Position = Offset(-pad, -pad), Size = Dim2(1, pad * 2, 1, pad * 2), ZIndex = 5 },
			area
		)
		hit.InputBegan:Connect(function(input)
			if not dragStart(input) then
				return
			end
			picker.Dragging = true
			update(mousePos())
			beginDrag(update, function()
				picker.Dragging = false
			end, nil, input)
		end)
	end
	dragArea(sv, svKnob, function(point)
		picker.S = fromPointer(point.X, sv.AbsolutePosition.X, sv.AbsoluteSize.X)
		picker.V = 1 - fromPointer(point.Y, sv.AbsolutePosition.Y, sv.AbsoluteSize.Y)
		commit()
	end)
	dragArea(hue, hueKnob, function(point)
		picker.H = math.min(fromPointer(point.Y, hue.AbsolutePosition.Y, hue.AbsoluteSize.Y), 0.9999)
		commit()
	end)
	dragArea(alphaBar, alphaKnob, function(point)
		picker.Alpha = fromPointer(point.X, alphaBar.AbsolutePosition.X, alphaBar.AbsoluteSize.X)
		commit()
	end)

	self.Picker = picker
	picker.Animation = buildDropdown(self, holder, {
		Options = { "None", "Rainbow", "Pulse" },
		Default = "None",
		MaxRows = 3,
		Callback = function(value)
			if picker.Target then
				picker.Target.Animation = value
			end
		end,
	})
	picker.OnClose = function()
		picker.Animation:Toggle(false)
	end
end

function Window:_buildSearch()
	local width, height, pad = 420, 340, Metrics.Pad
	local overlay = new("TextButton", {
		BackgroundTransparency = 0.45,
		BackgroundColor3 = Color3.new(0, 0, 0),
		Size = Dim2(1, 0, 1, 0),
		Visible = false,
		ZIndex = 20,
		Radius = Metrics.WindowRadius,
	}, self.Root)
	local modal = new("TextButton", {
		Bg = "Background",
		Position = self:_modalPosition(0),
		Size = Offset(width, height),
		Radius = Metrics.WindowRadius,
		Border = "Outline",
	}, overlay)
	local title = label(
		modal,
		{ Text = "Search", TextSize = 14, Weight = Enum.FontWeight.SemiBold, X = pad * 2, Y = pad + 2, RowH = 20 }
	)
	local field = new("Frame", {
		Bg = "Inline",
		Position = Offset(pad * 2 + 1, 43),
		Size = Offset(width - pad * 4 - 2, 34),
		Radius = Metrics.PillRadius,
		Border = "Outline",
	}, modal)
	makeIcon(field, "search", 14, "InactiveText", "Inline", { Position = Offset(10, 10) })
	local box = new("TextBox", {
		Fg = "Text",
		PlaceholderText = "Type to search...",
		Position = Offset(34, capOffset(34, 13)),
		Size = Dim2(1, -45, 0, 20),
		ClearTextOnFocus = false,
	}, field)
	bind(box, "PlaceholderColor3", "InactiveText")
	local results = new("ScrollingFrame", {
		Position = Offset(pad * 2, 88),
		Size = Offset(width - pad * 4 + 6, height - 88 - pad),
		CanvasSize = Offset(0, 0),
		ScrollBarThickness = 2,
		ScrollBarImageTransparency = 0,
	}, modal)
	bind(results, "ScrollBarImageColor3", "Accent")

	local noResults = centeredLabel(modal, width, { Fg = "InactiveText", Text = "No results", Y = 170 })
	noResults.Visible = false
	local search = {
		Overlay = overlay,
		Modal = modal,
		Fader = newFader(overlay),
		Open = false,
		Rows = {},
		Dirty = false,
		Box = box,
		Order = {},
	}

	local function goTo(entry)
		self:CloseSearch()
		local section = entry.Section or entry
		self:SelectTab(section.Tab)
		section.Column:ScrollTo(section.Y + (entry.Section and section.HeaderH + entry.Y or 0) - 40)
		if entry.Frame then
			local flash = new("Frame", {
				Bg = "Accent",
				BackgroundTransparency = 0.7,
				Position = Offset(-6, -3),
				Size = Dim2(1, 12, 1, 6),
				Radius = Metrics.Radius,
				ZIndex = 0,
			}, entry.Frame)
			task.delay(0.2, function()
				animate(flash, "BackgroundTransparency", 1, "Soft", {
					Done = function()
						flash:Destroy()
					end,
				})
			end)
		end
	end

	local function retire(row)
		row.Retired = true
		row.Frame:Destroy()
	end

	local function makeRow(entry, name, sub, y)
		local frame = new("TextButton", {
			Bg = "HoveredElement",
			BackgroundTransparency = 1,
			Position = Offset(10, y),
			Size = Offset(width - pad * 4, 44),
			Radius = Metrics.Radius,
		}, results)
		NoFade[frame] = true
		local row = { Frame = frame, Y = y, Retired = false }
		row.Bar = new("Frame", {
			Bg = "Accent",
			BackgroundTransparency = 1,
			Position = Offset(4, 8),
			Size = Offset(3, 28),
			Radius = Metrics.SmallRadius,
		}, frame)
		row.Name = label(frame, {
			Text = name,
			TextSize = 13,
			X = 14,
			Y = 5,
			RowH = 18,
			TextTransparency = 1,
			Right = 10,
			Truncate = Enum.TextTruncate.AtEnd,
		})
		row.Sub = label(frame, {
			Fg = "InactiveText",
			Text = sub,
			TextSize = 11,
			X = 14,
			Y = 22,
			RowH = 16,
			TextTransparency = 1,
			Right = 10,
			Truncate = Enum.TextTruncate.AtEnd,
		})
		hoverable(frame, function()
			animate(frame, "BackgroundTransparency", 0.4, "Fast")
		end, function()
			animate(frame, "BackgroundTransparency", 1, "Fast")
		end)
		frame.MouseButton1Click:Connect(function()
			goTo(entry)
		end)
		return row
	end

	local function sync()
		local text = box.Text
		setText(title, text ~= "" and text or "Search")
		setText(self.SearchLabel, text ~= "" and text or "Search...")
		local wanted, order = {}, {}
		if text ~= "" then
			local needle = string.lower(text)
			local function add(entry, name, sub)
				if #order < 30 and name and string.find(string.lower(name), needle, 1, true) then
					wanted[entry] = true
					table.insert(order, { entry, name, sub })
				end
			end
			for _, section in self.Sections do
				add(section, section.Name, section.Tab.Name .. " / " .. section.Name .. "  \u{00B7}  Section")
			end
			for _, item in self.Index do
				if item.Visible then
					add(
						item,
						item.Name,
						item.Section.Tab.Name .. " / " .. item.Section.Name .. "  \u{00B7}  " .. item.Kind
					)
				end
			end
		end
		for entry, row in search.Rows do
			if not wanted[entry] then
				search.Rows[entry] = nil
				retire(row)
			end
		end
		local fresh = 0
		for index, data in order do
			local entry, y = data[1], (index - 1) * 48
			local row = search.Rows[entry]
			if row then
				row.Y = y
				animate(row.Frame, "Position", Offset(0, y), "Smooth")
			else
				row = makeRow(entry, data[2], data[3], y)
				search.Rows[entry] = row
				fresh += 1
				task.delay(math.min(fresh, 8) * 0.025, function()
					if row.Retired then
						return
					end
					animate(row.Frame, "Position", Offset(0, row.Y), "Smooth")
					animate(row.Bar, "BackgroundTransparency", 0, "Smooth")
					animate(row.Name, "TextTransparency", 0, "Smooth")
					animate(row.Sub, "TextTransparency", 0, "Smooth")
				end)
			end
		end
		results.CanvasSize = Offset(0, #order * 48)
		search.Order = order
		noResults.Visible = text ~= "" and #order == 0
	end

	box:GetPropertyChangedSignal("Text"):Connect(function()
		search.Dirty = true
	end)
	box.FocusLost:Connect(function(enterPressed)
		if UserInputService:IsKeyDown(Enum.KeyCode.Escape) then
			self:CloseSearch()
		elseif enterPressed then
			if search.Dirty then
				search.Dirty = false
				sync()
			end
			if search.Order[1] then
				goTo(search.Order[1][1])
			end
		end
	end)
	overlay.MouseButton1Click:Connect(function()
		self:CloseSearch()
	end)
	search.Sync = sync
	self.Search = search
end

function Window:OpenSearch()
	local search = self.Search
	if search.Open then
		return
	end
	search.Open = true
	self:CloseFloating()
	search.Modal.Position = self:_modalPosition(10)
	animate(search.Modal, "Position", self:_modalPosition(0), "Smooth")
	search.Fader:Show()
	search.Box:CaptureFocus()
end

function Window:CloseSearch()
	local search = self.Search
	if not search.Open then
		return
	end
	search.Open = false
	search.Box:ReleaseFocus()
	animate(search.Modal, "Position", self:_modalPosition(7), "Fast")
	search.Fader:Hide()
end

function Window:_updateResponsiveScale()
	if not self.Screen or not self.Holder then
		return
	end
	local viewport = self.Screen.AbsoluteSize
	if viewport.X <= 0 or viewport.Y <= 0 then
		return
	end
	local marginY = UserInputService.TouchEnabled and 24 or 16

	local marginX = TouchOnly and 64 or marginY
	local fit = math.min((viewport.X - marginX) / self.Width, (viewport.Y - marginY) / self.Height, 1)
	self.ResponsiveScale = math.clamp(fit, 0.35, 1)
	if not self.VisibilityTransition then
		self.Scale.Scale = self.ResponsiveScale
	end
end

function Window:SetVisible(visible)
	if self.Visible == visible then
		return
	end
	self.Visible = visible
	self.VisibilityGeneration += 1
	local generation = self.VisibilityGeneration
	self.VisibilityTransition = true
	self:CloseFloating()
	if not visible then
		local optionSection = self.ActiveLegacyOptionSection
		if optionSection and optionSection.Close then
			optionSection:Close()
		end
	end
	self.ModalButton.Visible = visible
	local baseScale = self.ResponsiveScale or 1
	if not self.Scale.Parent then
		self.Scale.Parent = self.Holder
	end
	local basePosition = self.PanelRestPosition or self.Holder.Position
	local transitionOffset = Offset(0, 9)
	local remaining = 2
	local function finishTransition()
		remaining -= 1
		if remaining > 0 or generation ~= self.VisibilityGeneration then
			return
		end
		if not visible then
			self.Holder.Visible = false
		end
		self.Scale.Scale = baseScale
		self.VisibilityTransition = false
	end
	if visible then
		if not self.Holder.Visible then
			snap(self.Holder, "Position", basePosition + transitionOffset)
		end
		self.Holder.Visible = true
		self.Scale.Scale = baseScale * 0.91
		animate(self.Holder, "Position", basePosition, "Smooth", { Done = finishTransition })
		animate(self.Scale, "Scale", baseScale, "Smooth", { Done = finishTransition })
	else
		animate(self.Holder, "Position", basePosition + transitionOffset, "Smooth", { Done = finishTransition })
		animate(self.Scale, "Scale", baseScale * 0.94, "Smooth", { Done = finishTransition })
	end
end

function Window:Toggle()
	self:SetVisible(not self.Visible)
end

local ConfigCore = {}
do
	local clone = type(clonefunction) == "function" and clonefunction or function(f)
		return f
	end
	local function grab(f)
		if type(f) ~= "function" then
			return nil
		end
		local ok, copy = pcall(clone, f)
		return ok and copy or f
	end
	local fs = {
		isfile = grab(isfile),
		isfolder = grab(isfolder),
		listfiles = grab(listfiles),
		readfile = grab(readfile),
		writefile = grab(writefile),
		makefolder = grab(makefolder),
		delfile = grab(delfile),
	}
	local encodeJSON, decodeJSON = HttpService.JSONEncode, HttpService.JSONDecode

	local ROOT, AUTOLOAD, VERSION = "ixa", "ixa/autoload.txt", 2
	local Memory, AutoloadMemory = {}, nil

	local function call(fn, ...)
		if not fn then
			return false
		end
		return pcall(fn, ...)
	end

	local function exists(path)
		local ok, result = call(fs.isfile, path)
		return ok and result == true
	end

	local function ensureRoot()
		if not fs.makefolder then
			return
		end
		local ok, result = call(fs.isfolder, ROOT)
		if not (ok and result == true) then
			call(fs.makefolder, ROOT)
		end
	end

	local function pathOf(name)
		return ROOT .. "/" .. name .. ".json"
	end

	local function readText(path)
		if not (fs.readfile and exists(path)) then
			return nil
		end
		local ok, text = call(fs.readfile, path)
		if ok and type(text) == "string" then
			return text
		end
		return nil
	end

	function ConfigCore.clean(name)
		if type(name) ~= "string" then
			return nil
		end
		name = string.gsub(name, '[%c<>:"/\\|%?%*]', "")
		name = string.match(name, "^%s*(.-)%s*$")
		name = string.gsub(name, "[%. ]+$", "")
		if name == "" or #name > 48 or string.lower(name) == "autoload" then
			return nil
		end
		return name
	end

	function ConfigCore.attach(win)
		local order, seq = {}, 0
		win.FlagOrder = order
		setmetatable(win.Flags, {
			__newindex = function(flags, flag, object)
				rawset(flags, flag, object)
				if object == nil then
					return
				end
				seq += 1
				order[flag] = seq
				local pending = win.ConfigPending
				if pending and pending[flag] ~= nil then
					local value = pending[flag]
					pending[flag] = nil
					task.defer(function()
						ConfigCore.applyOne(win, flag, value)
					end)
				end
			end,
		})
	end

	local function sortedFlags(win)
		local list = {}
		for flag in win.Flags do
			table.insert(list, flag)
		end
		local order = win.FlagOrder or {}
		table.sort(list, function(a, b)
			local oa, ob = order[a] or math.huge, order[b] or math.huge
			if oa ~= ob then
				return oa < ob
			end
			return a < b
		end)
		return list
	end

	local function encode(object)
		if type(object) ~= "table" then
			return nil
		end
		if object.Proxy then
			local ok, value = pcall(object.Proxy.Get)
			if ok then
				return value
			end
			return nil
		end
		if object.Swatch then
			if typeof(object.Value) ~= "Color3" then
				return nil
			end
			return { Color = object.Value:ToHex(), Alpha = object.Alpha }
		end
		if object.Chip then
			return { Key = object.Key and object.Key.Name or false, Mode = object.Mode }
		end
		if object.Multi then
			local list = {}
			if type(object.Value) == "table" then
				for key, enabled in object.Value do
					if enabled == true and type(key) == "string" then
						table.insert(list, key)
					elseif type(enabled) == "string" then
						table.insert(list, enabled)
					end
				end
			end
			table.sort(list)
			return list
		end
		return object.Value
	end

	local function sanitize(value, depth)
		local kind = typeof(value)
		if kind == "boolean" or kind == "string" then
			return value, true
		end
		if kind == "number" then
			if value ~= value or value == math.huge or value == -math.huge then
				return nil, false
			end
			return value, true
		end
		if kind == "table" and depth < 4 then
			local out = {}
			for key, inner in value do
				if type(key) ~= "string" and type(key) ~= "number" then
					return nil, false
				end
				local cleaned, valid = sanitize(inner, depth + 1)
				if not valid then
					return nil, false
				end
				out[key] = cleaned
			end
			return out, true
		end
		return nil, false
	end

	function ConfigCore.serialize(win, name)
		local flags = {}
		for _, flag in sortedFlags(win) do
			local ok, value = pcall(encode, win.Flags[flag])
			if ok and value ~= nil then
				local cleaned, valid = sanitize(value, 0)
				if valid and pcall(encodeJSON, HttpService, { cleaned }) then
					flags[flag] = cleaned
				end
			end
		end
		return encodeJSON(HttpService, {
			version = VERSION,
			name = name or "",
			timestamp = os.time(),
			flags = flags,
		})
	end

	function ConfigCore.parse(json)
		if type(json) ~= "string" then
			return nil, "Empty config"
		end
		json = string.gsub(json, "^\239\187\191", "")
		if string.match(json, "^%s*$") then
			return nil, "Empty config"
		end
		local ok, data = pcall(decodeJSON, HttpService, json)
		if not ok or type(data) ~= "table" then
			return nil, "Config is corrupted"
		end
		if type(data.version) == "number" and type(data.flags) == "table" then
			return data.flags
		end
		return data
	end

	local function optionExists(object, value)
		local options = object.Options
		if type(options) ~= "table" or #options == 0 then
			return true
		end
		return table.find(options, value) ~= nil
	end

	local function set(object, value)
		if object.Proxy then
			object.Proxy.Set(value)
			return
		end
		if object.Swatch then
			assert(type(value) == "table" and type(value.Color) == "string", "bad color")
			object:Set(Color3.fromHex(value.Color), tonumber(value.Alpha))
			return
		end
		if object.Chip then
			assert(type(value) == "table", "bad keybind")
			if type(value.Mode) == "string" then
				if object.SetMode then
					object:SetMode(value.Mode, true)
				else
					object.Mode = value.Mode
				end
			end
			local key = nil
			if type(value.Key) == "string" then
				key = parseKey(value.Key)
			end
			object:Set(key)
			return
		end
		if object.Multi then
			assert(type(value) == "table", "bad list")
			local list = {}
			for key, entry in value do
				if type(entry) == "string" then
					table.insert(list, entry)
				elseif entry == true and type(key) == "string" then
					table.insert(list, key)
				end
			end
			if type(object.Options) == "table" and #object.Options > 0 then
				local filtered = {}
				for _, option in list do
					if table.find(object.Options, option) then
						table.insert(filtered, option)
					end
				end
				list = filtered
			end
			object:Set(list)
			return
		end
		local kind = type(object.Value)
		if kind == "boolean" then
			assert(type(value) == "boolean", "expected boolean")
		elseif kind == "number" then
			value = tonumber(value)
			assert(value, "expected number")
		elseif kind == "table" then
			assert(type(value) == "table" and tonumber(value[1]) and tonumber(value[2]), "expected range")
			value = { tonumber(value[1]), tonumber(value[2]) }
		elseif kind == "string" then
			assert(type(value) == "string", "expected string")
			assert(optionExists(object, value), "option no longer exists")
		else
			assert(type(value) == "string" or type(value) == "number" or type(value) == "boolean", "bad value")
			assert(optionExists(object, value), "option no longer exists")
		end
		object:Set(value)
	end

	function ConfigCore.applyOne(win, flag, value)
		local object = win.Flags[flag]
		if not object then
			return false, "missing"
		end
		return pcall(set, object, value)
	end

	function ConfigCore.apply(win, flags)
		local pending = {}
		for flag, value in flags do
			if type(flag) == "string" then
				pending[flag] = value
			end
		end
		win.ConfigPending = pending
		local applied, failed = 0, 0
		for _, flag in sortedFlags(win) do
			local value = pending[flag]
			if value ~= nil then
				pending[flag] = nil
				if ConfigCore.applyOne(win, flag, value) then
					applied += 1
				else
					failed += 1
				end
			end
		end
		local missing = 0
		for _ in pending do
			missing += 1
		end
		return applied, failed, missing
	end

	local function configExists(name)
		return exists(pathOf(name)) or Memory[name] ~= nil
	end

	function ConfigCore.exists(rawName)
		local name = ConfigCore.clean(rawName)
		return name ~= nil and configExists(name)
	end

	function ConfigCore.list()
		local names, seen = {}, {}
		local function add(name)
			if name and name ~= "" and string.lower(name) ~= "autoload" and not seen[name] then
				seen[name] = true
				table.insert(names, name)
			end
		end
		if fs.listfiles then
			local ok, files = call(fs.listfiles, ROOT)
			if ok and type(files) == "table" then
				for _, path in files do
					if type(path) == "string" then
						add(string.match(path, "([^/\\]+)%.json$"))
					end
				end
			end
		end
		for name in Memory do
			add(name)
		end
		table.sort(names, function(a, b)
			return string.lower(a) < string.lower(b)
		end)
		return names
	end

	function ConfigCore.save(win, rawName)
		local name = ConfigCore.clean(rawName)
		if not name then
			return false, "Invalid config name"
		end
		local ok, json = pcall(ConfigCore.serialize, win, name)
		if not ok then
			return false, "Could not encode config"
		end
		Memory[name] = json
		if not (fs.writefile and fs.isfile) then
			return true, "session only"
		end
		ensureRoot()
		local path = pathOf(name)
		local old = readText(path)
		if old then
			call(fs.writefile, path .. ".bak", old)
		end
		local wrote, err = call(fs.writefile, path, json)
		if not wrote then
			return false, "Write failed: " .. tostring(err)
		end
		if fs.readfile and readText(path) ~= json then
			if old then
				call(fs.writefile, path, old)
			end
			return false, "Could not verify the saved file"
		end
		return true
	end

	function ConfigCore.load(win, rawName)
		local name = ConfigCore.clean(rawName)
		if not name then
			return false, "Invalid config name"
		end
		local flags, err
		local text = readText(pathOf(name))
		if text then
			flags, err = ConfigCore.parse(text)
		end
		if not flags then
			local backup = readText(pathOf(name) .. ".bak")
			if backup then
				flags = ConfigCore.parse(backup)
			end
		end
		if not flags and Memory[name] then
			flags, err = ConfigCore.parse(Memory[name])
		end
		if not flags then
			return false, err or "Config not found"
		end
		local applied, failed, missing = ConfigCore.apply(win, flags)
		return true, applied, failed, missing
	end

	local function rawAutoload()
		local text
		if fs.readfile and fs.isfile then
			text = readText(AUTOLOAD)
		else
			text = AutoloadMemory
		end
		if type(text) ~= "string" then
			return nil
		end
		return ConfigCore.clean(text)
	end

	function ConfigCore.getAutoload()
		local name = rawAutoload()
		if name and configExists(name) then
			return name
		end
		return nil
	end

	function ConfigCore.setAutoload(rawName)
		if rawName == nil then
			AutoloadMemory = nil
			if exists(AUTOLOAD) then
				call(fs.delfile, AUTOLOAD)
			end
			return true
		end
		local name = ConfigCore.clean(rawName)
		if not (name and configExists(name)) then
			return false, "Config does not exist"
		end
		AutoloadMemory = name
		if fs.writefile then
			ensureRoot()
			local ok = call(fs.writefile, AUTOLOAD, name)
			if not ok then
				return false, "Could not write autoload file"
			end
		end
		return true
	end

	function ConfigCore.delete(rawName)
		local name = ConfigCore.clean(rawName)
		if not name then
			return false, "Invalid config name"
		end
		local wasAutoload = rawAutoload() == name
		Memory[name] = nil
		local path = pathOf(name)
		if exists(path) then
			local ok = call(fs.delfile, path)
			if not ok then
				return false, "Could not delete the file"
			end
		end
		if exists(path .. ".bak") then
			call(fs.delfile, path .. ".bak")
		end
		if wasAutoload then
			ConfigCore.setAutoload(nil)
		end
		return true
	end

	function ConfigCore.export(win)
		return ConfigCore.serialize(win, "shared")
	end

	function ConfigCore.import(win, json)
		local flags, err = ConfigCore.parse(json)
		if not flags then
			return false, err
		end
		local applied, failed, missing = ConfigCore.apply(win, flags)
		if applied + failed == 0 then
			return false, "No matching settings in this config"
		end
		return true, applied, failed, missing
	end

	table.freeze(ConfigCore)
end

function Window:_serialize()
	return ConfigCore.serialize(self)
end

function Window:_deserialize(json)
	local flags, err = ConfigCore.parse(json)
	if not flags then
		error(err, 0)
	end
	ConfigCore.apply(self, flags)
end

function Window:ListConfigs()
	return ConfigCore.list()
end

function Window:SaveConfig(name)
	return ConfigCore.save(self, name)
end

function Window:LoadConfig(name)
	return (ConfigCore.load(self, name))
end

function Window:DeleteConfig(name)
	return (ConfigCore.delete(name))
end

function Window:ExportConfig()
	return ConfigCore.export(self)
end

function Window:ImportConfig(json)
	return (ConfigCore.import(self, json))
end

function Window:BuildSettings(tab)
	if self.SettingsBuilt then
		return
	end
	self.SettingsBuilt = true
	local selected
	local saved = ConfigCore.getAutoload()
	local autoloadOn, autoloadName = saved ~= nil, saved
	local autoloadList, autoloadToggle
	local function report(verb, name, ok, applied, failed, missing)
		if not ok then
			self:Notify({ Text = tostring(applied or "Something went wrong."), Type = "error" })
			return
		end
		local text = ('%s "%s" (%d settings)'):format(verb, name, applied or 0)
		if (failed or 0) > 0 then
			text ..= (", %d skipped"):format(failed)
		end
		self:Notify({ Text = text, Type = (failed or 0) > 0 and "warning" or "success" })
	end
	local profiles = tab:Section({ Name = "Profiles", Icon = "cube", Side = 1 })
	profiles:Label({ Name = "Configs" })
	local listbox = profiles:Listbox({
		Height = 177,
		Empty = "No configs yet",
		Options = ConfigCore.list(),
		Callback = function(value)
			selected = value
		end,
	})
	local nameBox = profiles:Textbox({ Placeholder = "Config name", NoSave = true })
	local function refreshList()
		local names = ConfigCore.list()
		listbox:SetOptions(names)
		if autoloadList then
			autoloadList:SetOptions(names)
		end
		if selected and not table.find(names, selected) then
			selected = nil
			listbox:Set(nil, true)
		end
	end
	profiles:Button({
		Name = "Create",
		Callback = function()
			local name = ConfigCore.clean(nameBox.Instance.Text)
			if not name then
				self:Notify({ Text = "Enter a valid config name first.", Type = "warning" })
				return
			end
			if ConfigCore.exists(name) then
				self:Notify({ Text = ('"%s" already exists, select it and press Overwrite.'):format(name), Type = "warning" })
				return
			end
			local ok, err = ConfigCore.save(self, name)
			if not ok then
				self:Notify({ Text = tostring(err), Type = "error" })
				return
			end
			refreshList()
			selected = name
			listbox:Set(name, true)
			nameBox:Set("", true)
			self:Notify({ Text = ('Created "%s"%s.'):format(name, err and (" (" .. err .. ")") or ""), Type = "success" })
		end,
	})
	profiles:Button({
		Name = "Load",
		Callback = function()
			if not selected then
				self:Notify({ Text = "Select a config first.", Type = "warning" })
				return
			end
			local ok, applied, failed, missing = ConfigCore.load(self, selected)
			report("Loaded", selected, ok, applied, failed, missing)
		end,
	})
	profiles:Button({
		Name = "Delete",
		Callback = function()
			if not selected then
				self:Notify({ Text = "Select a config first.", Type = "warning" })
				return
			end
			local name = selected
			local ok, err = ConfigCore.delete(name)
			if not ok then
				self:Notify({ Text = tostring(err), Type = "error" })
				return
			end
			if autoloadName == name then
				autoloadName, autoloadOn = nil, false
				if autoloadToggle then
					autoloadToggle:Set(false, true)
				end
				if autoloadList then
					autoloadList:Set(nil, true)
				end
			end
			selected = nil
			listbox:Set(nil, true)
			refreshList()
			self:Notify({ Text = ('Deleted "%s".'):format(name), Type = "success" })
		end,
	})
	profiles:Button({
		Name = "Overwrite",
		Callback = function()
			if not selected then
				self:Notify({ Text = "Select a config first.", Type = "warning" })
				return
			end
			local ok, err = ConfigCore.save(self, selected)
			if ok then
				self:Notify({ Text = ('Overwrote "%s".'):format(selected), Type = "success" })
			else
				self:Notify({ Text = tostring(err), Type = "error" })
			end
		end,
	})

	local share = tab:Section({ Name = "Share", Icon = "cube", Side = 1 })
	local shareBox = share:Textbox({ Placeholder = "Config string", NoSave = true })
	share:Button({
		Name = "Export",
		Callback = function()
			local json = ConfigCore.export(self)
			shareBox:Set(json, true)
			if typeof(setclipboard) == "function" then
				setclipboard(json)
				self:Notify({ Text = "Config copied to clipboard.", Type = "success" })
			else
				self:Notify({ Text = "Clipboard unavailable, copy it from the box.", Type = "warning" })
			end
		end,
	})
	share:Button({
		Name = "Import",
		Callback = function()
			local ok, applied, failed = ConfigCore.import(self, shareBox.Instance.Text)
			if ok then
				self:Notify({
					Text = ("Config imported (%d settings%s)."):format(applied, failed > 0 and (", " .. failed .. " skipped") or ""),
					Type = failed > 0 and "warning" or "success",
				})
			else
				self:Notify({ Text = tostring(applied or "Invalid config string."), Type = "error" })
			end
		end,
	})

	local autoload = tab:Section({ Name = "Autoload", Icon = "cube", Side = 1 })
	autoloadToggle = autoload:Toggle({
		Name = "Load on start",
		Default = autoloadOn,
		NoSave = true,
		Callback = function(value)
			autoloadOn = value
			if not value then
				ConfigCore.setAutoload(nil)
			elseif autoloadName then
				ConfigCore.setAutoload(autoloadName)
			else
				self:Notify({ Text = "Pick a config below to autoload.", Type = "info" })
			end
		end,
	})
	autoloadList = autoload:Dropdown({
		Name = "Config",
		Options = ConfigCore.list(),
		Default = saved,
		Empty = "No configs yet",
		NoSave = true,
		Callback = function(value)
			autoloadName = value
			if autoloadOn and value then
				ConfigCore.setAutoload(value)
			end
		end,
	})

	self.SettingsPreview = tab:clone({
		name = "Preview Test",
		icon = "user",
		side = "right",
		height = 208,
		fov = 45,
		zoom = 1,
		yaw = 18,
		pitch = -6,
		spin = 24,
		rotate = true,
		reset = true,
		sens = 0.5,
		delay = 0.45,
		warm = 1.1,
	})

	local themeDropdown, syncEditor
	self:_registerCustomThemeFlag(function()
		if themeDropdown then
			themeDropdown:SetOptions(self:ThemeList())
			themeDropdown:Set(self.ThemeName, true)
		end
		if syncEditor then
			syncEditor()
		end
	end)
	local menu = tab:Section({ Name = "Menu", Icon = "cube", Side = 2 })
	themeDropdown = menu:Dropdown({
		Name = "Theme",
		Options = self:ThemeList(),
		Default = self.ThemeName or "Default",
		Callback = function(value)
			if value and value ~= self.ThemeName then
				self:SetTheme(value, true)
			end
			if syncEditor then
				syncEditor()
			end
		end,
	})
	menu:Dropdown({
		Name = "Casing",
		Options = Casings,
		Default = "Normal",
		Callback = function(value)
			self:SetCasing(value)
		end,
	})
	local menuBind = menu:Keybind({ Name = "Menu Key", Default = self.MenuKey, NoSave = true, Hotkey = false })
	menuBind.OnKeyChanged = function()
		self.MenuKey = menuBind.Key
	end
	menu:Toggle({
		Name = "Watermark",
		Default = true,
		NoSave = true,
		Callback = function(value)
			self.OverlayEnabled[self.Watermark] = value
			self:SetOverlayVisible(self.Watermark, value)
		end,
	})
	menu:Toggle({
		Name = "Hotkey List",
		Default = false,
		NoSave = true,
		Callback = function(value)
			self.OverlayEnabled[self.Hotkeys] = value
			self:SetOverlayVisible(self.Hotkeys, value and #self.HotkeyOrder > 0)
		end,
	})
	menu:Dropdown({
		Name = "Font",
		Options = FontOrder,
		Default = "Inter",
		Callback = function(value)
			self:SetFont(value)
		end,
	})
	menu:Dropdown({
		Name = "Text Weight",
		Options = WeightOrder,
		Default = BodyWeight.Name,
		Callback = function(value)
			self:SetTextWeight(value)
		end,
	})

	local editor = tab:Section({ Name = "Theme Editor", Icon = "cube", Side = 2 })
	local editorColors, pickers, previewGen = {}, {}, 0
	for _, entry in ThemeKeys do
		editorColors[entry[1]] = Current[entry[1]]
	end
	local function previewEditor()
		previewGen += 1
		local gen = previewGen
		task.delay(0.1, function()
			if gen == previewGen then
				self:_applyColors(editorColors)
			end
		end)
	end
	local function setEditorColor(key, color)
		editorColors[key] = color
		if pickers[key] then
			pickers[key]:Set(color, nil, true)
		end
	end
	syncEditor = function()
		for _, entry in ThemeKeys do
			setEditorColor(entry[1], Current[entry[1]])
		end
	end
	local nameBox = editor:Textbox({ Placeholder = "Theme name", NoSave = true })
	for _, entry in ThemeKeys do
		local key = entry[1]
		pickers[key] = editor:Colorpicker({
			Name = entry[2],
			Default = Current[key],
			NoSave = true,
			Callback = function(color)
				if editorColors[key] ~= color then
					editorColors[key] = color
					previewEditor()
				end
			end,
		})
	end
	editor:Button({
		Name = "Generate From Main Colors",
		Callback = function()
			local bg, accent, gradient, text =
				editorColors.Background, editorColors.Accent, editorColors.Gradient, editorColors.Text
			local brightness = bg.R * 0.299 + bg.G * 0.587 + bg.B * 0.114
			local theme = brightness > 0.5 and lightTheme(bg, accent, gradient, text)
				or darkTheme(bg, accent, gradient, text)
			for _, entry in ThemeKeys do
				setEditorColor(entry[1], theme[entry[1]])
			end
			previewEditor()
		end,
	})
	editor:Button({
		Name = "Load Current Theme",
		Callback = function()
			syncEditor()
			self:Notify({ Text = "Loaded the colors of the current theme.", Type = "info" })
		end,
	})
	editor:Button({
		Name = "Save Theme",
		Callback = function()
			local name = string.sub(string.gsub(nameBox.Instance.Text, "^%s*(.-)%s*$", "%1"), 1, 24)
			if name == "" then
				self:Notify({ Text = "Enter a theme name first.", Type = "warning" })
				return
			end
			if self:IsBuiltinTheme(name) then
				self:Notify({ Text = "That name belongs to a built-in theme.", Type = "warning" })
				return
			end
			self:AddCustomTheme(name, editorColors)
			self:SetTheme(name, true)
			themeDropdown:SetOptions(self:ThemeList())
			themeDropdown:Set(name, true)
			self:Notify({ Text = ('Saved theme "%s". It is stored in your config.'):format(name), Type = "success" })
		end,
	})
	editor:Button({
		Name = "Delete Current Theme",
		Callback = function()
			local name = self.ThemeName
			if not self:RemoveCustomTheme(name) then
				self:Notify({ Text = "Select one of your custom themes first.", Type = "warning" })
				return
			end
			themeDropdown:SetOptions(self:ThemeList())
			themeDropdown:Set(self.ThemeName, true)
			syncEditor()
			self:Notify({ Text = ('Deleted theme "%s".'):format(name), Type = "info" })
		end,
	})

	local watermarkSection = tab:Section({ Name = "Watermark", Icon = "cube", Side = 2 })
	for _, entry in self:GetWatermarkOptions() do
		local key = entry[1]
		watermarkSection:Toggle({
			Name = entry[2],
			Default = entry[3],
			Callback = function(value)
				self:SetWatermarkItem(key, value)
			end,
		})
	end
	watermarkSection:Dropdown({
		Name = "Time Format",
		Options = { "24-hour", "12-hour" },
		Default = "24-hour",
		Callback = function(value)
			self:SetWatermarkItem("Format24", value ~= "12-hour")
		end,
	})

	if saved then
		task.defer(function()
			local ok, applied, failed, missing = ConfigCore.load(self, saved)
			if ok then
				report("Autoloaded", saved, ok, applied, failed, missing)
			end
		end)
	end
end

function Window:_detachSettings()
	local tab, snap = self.SettingsTab, self.SettingsSnapshot
	if not tab or not snap then
		return
	end
	self.SidebarY, self.SidebarAfterCategory, self.SidebarHasTabs = snap.Y, snap.After, snap.Has
	local index = table.find(self.Tabs, tab)
	if index then
		table.remove(self.Tabs, index)
	end
end

function Window:_attachSettings()
	local tab = self.SettingsTab
	if not tab then
		return
	end
	self.SettingsSnapshot = { Y = self.SidebarY, After = self.SidebarAfterCategory, Has = self.SidebarHasTabs }
	local y = self.SidebarY + (self.SidebarAfterCategory and Metrics.CategoryToTab or Metrics.TabPitch)
	self.SidebarAfterCategory, self.SidebarHasTabs, self.SidebarY = false, true, y
	tab.Y = y - Metrics.TabH / 2
	tab.Button.Position = Offset(Metrics.Pad, tab.Y - Metrics.SidebarTop)
	table.insert(self.Tabs, tab)
	if self.CurrentTab == tab then
		place(self.Indicator, "Position", Offset(Metrics.Pad + 1, tab.Y + 1 - Metrics.SidebarTop), false)
	end
	self:_fitSidebar()
end

local function tabIsEmpty(tab)
	for _, column in tab.Columns do
		if #column.Sections > 0 then
			return false
		end
	end
	return true
end

function Window:_ensureSettings()
	if self.SettingsBuilt or not self.Screen or not self.Screen.Parent then
		return
	end

	local taken = false
	for _, existing in self.Tabs do
		if tostring(existing.Name):lower() == "settings" then
			if tabIsEmpty(existing) then
				self:BuildSettings(existing)
				return
			end
			taken = true
		end
	end
	local snapshot = { Y = self.SidebarY, After = self.SidebarAfterCategory, Has = self.SidebarHasTabs }
	local tab = self:Tab({ Name = taken and "Menu Settings" or "Settings", Icon = "settings" })
	self.SettingsTab, self.SettingsSnapshot = tab, snapshot
	self:BuildSettings(tab)
end

function Window:_buildWatermark(options)
	local player = Players.LocalPlayer
	local frame = new("Frame", {
		Name = "IxaWatermark",
		AnchorPoint = Vec2(1, 0),
		Position = UDim2.new(1, -8, 0, 8),
		Size = Offset(0, 50),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundTransparency = 1,
		Active = true,
		ZIndex = 900,
	}, self.Screen)
	local watermarkScale = Instance.new("UIScale")
	watermarkScale.Scale = UserInputService.TouchEnabled and 0.78 or 1
	watermarkScale.Parent = frame
	self.WatermarkScale = watermarkScale
	local rowLayout = Instance.new("UIListLayout")
	rowLayout.FillDirection = Enum.FillDirection.Horizontal
	rowLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
	rowLayout.VerticalAlignment = Enum.VerticalAlignment.Center
	rowLayout.SortOrder = Enum.SortOrder.LayoutOrder
	rowLayout.Padding = UDim.new(0, 8)
	rowLayout.Parent = frame
	local padding = Instance.new("UIPadding")
	padding.PaddingTop, padding.PaddingBottom = UDim.new(0, 10), UDim.new(0, 10)
	padding.PaddingLeft, padding.PaddingRight = UDim.new(0, 10), UDim.new(0, 10)
	padding.Parent = frame

	local function makeCard(name, order, horizontalPadding, spacing)
		local card = new("Frame", {
			Name = name,
			Size = Offset(0, 30),
			AutomaticSize = Enum.AutomaticSize.X,
			Bg = "Element",
			BackgroundTransparency = 0.16,
			ClipsDescendants = true,
			LayoutOrder = order,
			ZIndex = 902,
		}, frame)
		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(0, 8)
		corner.Parent = card
		local stroke = Instance.new("UIStroke")
		stroke.Thickness, stroke.Transparency = 1, 0.45
		bind(stroke, "Color", "Outline")
		stroke.Parent = card
		local glow = new(
			"Frame",
			{ Name = "Glow", Size = Dim2(1, 0, 1, 0), Bg = "Gradient", BackgroundTransparency = 0.82, ZIndex = 902 },
			card
		)
		local glowCorner = Instance.new("UICorner")
		glowCorner.CornerRadius = UDim.new(0, 8)
		glowCorner.Parent = glow
		local gradient = Instance.new("UIGradient")
		gradient.Rotation = 90
		gradient.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.5),
			NumberSequenceKeypoint.new(0.6, 0.82),
			NumberSequenceKeypoint.new(1, 0.9),
		})
		gradient.Parent = glow
		local topLine = new("Frame", {
			Name = "GlowLine",
			AnchorPoint = Vec2(0.5, 0),
			Position = UDim2.new(0.5, 0, 0, 1),
			Size = Dim2(1, -14, 0, 1),
			Bg = "Gradient",
			BackgroundTransparency = 0.7,
			ZIndex = 903,
		}, card)
		local lineGradient = Instance.new("UIGradient")
		lineGradient.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(0.5, 0.1),
			NumberSequenceKeypoint.new(1, 1),
		})
		lineGradient.Parent = topLine
		local body = new("Frame", {
			Name = "Body",
			Size = Offset(0, 30),
			AutomaticSize = Enum.AutomaticSize.X,
			BackgroundTransparency = 1,
			ZIndex = 904,
		}, card)
		local inset = Instance.new("UIPadding")
		inset.PaddingLeft, inset.PaddingRight = UDim.new(0, horizontalPadding), UDim.new(0, horizontalPadding)
		inset.Parent = body
		local layout = Instance.new("UIListLayout")
		layout.FillDirection = Enum.FillDirection.Horizontal
		layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
		layout.VerticalAlignment = Enum.VerticalAlignment.Center
		layout.SortOrder = Enum.SortOrder.LayoutOrder
		layout.Padding = UDim.new(0, spacing)
		layout.Parent = body
		card.Active = true
		return card, body
	end

	local brandCard, brandBody = makeCard("BrandCard", 1, 13, 8)
	local brandButton = new("TextButton", {
		Name = "ToggleMenu",
		Size = Dim2(1, 0, 1, 0),
		BackgroundTransparency = 1,
		Text = "",
		ZIndex = 910,
	}, brandCard)
	brandButton.Activated:Connect(function()
		self:Toggle()
	end)
	makeIxaMark(brandBody, 16, { ZIndex = 906 }).LayoutOrder = 1
	local title = new("TextLabel", {
		Name = "Brand",
		AutomaticSize = Enum.AutomaticSize.X,
		Size = Offset(0, 20),
		BackgroundTransparency = 1,
		Text = options.Title or "ixa script",
		TextSize = 14,
		Weight = Enum.FontWeight.Medium,
		Fg = "Text",
		ZIndex = 906,
	}, brandBody)
	title.LayoutOrder = 2

	local infoCard, infoBody = makeCard("PlayerCard", 2, 13, 8)
	local Stats = game:GetService("Stats")
	local state = {
		Brand = true,
		User = true,
		Fps = true,
		Ping = true,
		Time = true,
		Date = false,
		Players = false,
		Memory = false,
		Session = false,
		Place = false,
		Executor = false,
		Position = false,
		Seconds = false,
		Format24 = true,
	}
	self.WatermarkState = state
	local startTime = os.time()
	local placeName = game.Name
	task.spawn(function()
		local ok, info = pcall(function()
			return game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId)
		end)
		if ok and info and info.Name then
			placeName = info.Name
		end
	end)
	local executorName = "Unknown"
	if typeof(identifyexecutor) == "function" then
		local ok, name = pcall(identifyexecutor)
		if ok and name then
			executorName = tostring(name)
		end
	end
	local function clip(text, limit)
		if #text > limit then
			return string.sub(text, 1, limit - 1) .. "…"
		end
		return text
	end

	local specs = {
		{
			"User",
			"avatar",
			function()
				return player and player.DisplayName or "Player"
			end,
		},
		{
			"Fps",
			"layout",
			function()
				local now, frames = os.clock(), self.WatermarkFrames or 0
				local lastAt, lastFrames = self.WatermarkFpsAt, self.WatermarkFpsFrames
				self.WatermarkFpsAt, self.WatermarkFpsFrames = now, frames
				if lastAt and now > lastAt and frames > (lastFrames or 0) then
					return tostring(math.floor((frames - lastFrames) / (now - lastAt) + 0.5)) .. " fps"
				end
				local ok, fps = pcall(function()
					return workspace:GetRealPhysicsFPS()
				end)
				return ok and type(fps) == "number" and (tostring(math.floor(fps + 0.5)) .. " fps") or nil
			end,
		},
		{
			"Ping",
			"globe",
			function()
				local ok, ping = pcall(function()
					return Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
				end)
				return ok and type(ping) == "number" and (tostring(math.floor(ping + 0.5)) .. "ms") or nil
			end,
		},
		{
			"Time",
			"clock",
			function()
				local fmt
				if state.Format24 then
					fmt = state.Seconds and "%H:%M:%S" or "%H:%M"
				else
					fmt = state.Seconds and "%I:%M:%S %p" or "%I:%M %p"
				end
				return os.date(fmt)
			end,
		},
		{
			"Date",
			"file",
			function()
				return os.date("%d.%m.%Y")
			end,
		},
		{
			"Players",
			"user",
			function()
				return ("%d/%d"):format(#Players:GetPlayers(), Players.MaxPlayers)
			end,
		},
		{
			"Memory",
			"cube",
			function()
				local ok, mb = pcall(function()
					return Stats:GetTotalMemoryUsageMb()
				end)
				return ok and type(mb) == "number" and (tostring(math.floor(mb + 0.5)) .. " MB") or nil
			end,
		},
		{
			"Session",
			"clock",
			function()
				local t = math.max(os.time() - startTime, 0)
				return ("%02d:%02d:%02d"):format(t // 3600, t // 60 % 60, t % 60)
			end,
		},
		{
			"Place",
			"bullet",
			function()
				return clip(placeName, 26)
			end,
		},
		{
			"Executor",
			"gear",
			function()
				return clip(executorName, 20)
			end,
		},
		{
			"Position",
			"target",
			function()
				local character = player and player.Character
				local root = character and character:FindFirstChild("HumanoidRootPart")
				if not root then
					return "—"
				end
				local p = root.Position
				return ("%d, %d, %d"):format(math.floor(p.X + 0.5), math.floor(p.Y + 0.5), math.floor(p.Z + 0.5))
			end,
		},
	}
	local items, labels = {}, {}
	for index, spec in specs do
		local key, iconName, getter = spec[1], spec[2], spec[3]
		local group = new("Frame", {
			Name = "Item" .. key,
			AutomaticSize = Enum.AutomaticSize.X,
			Size = Offset(0, 30),
			BackgroundTransparency = 1,
			LayoutOrder = index,
			ZIndex = 906,
		}, infoBody)
		local groupLayout = Instance.new("UIListLayout")
		groupLayout.FillDirection = Enum.FillDirection.Horizontal
		groupLayout.VerticalAlignment = Enum.VerticalAlignment.Center
		groupLayout.SortOrder = Enum.SortOrder.LayoutOrder
		groupLayout.Padding = UDim.new(0, 8)
		groupLayout.Parent = group
		local divider = new("Frame", {
			Name = "Divider",
			Size = Offset(14, 16),
			BackgroundTransparency = 1,
			LayoutOrder = 0,
			ZIndex = 906,
		}, group)
		local line = new("Frame", {
			AnchorPoint = Vec2(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = Offset(1, 16),
			Bg = "Gradient",
			BackgroundTransparency = 0.62,
			ZIndex = 906,
		}, divider)
		local fade = Instance.new("UIGradient")
		fade.Rotation = 90
		fade.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.85),
			NumberSequenceKeypoint.new(0.5, 0),
			NumberSequenceKeypoint.new(1, 0.85),
		})
		fade.Parent = line
		if iconName == "avatar" then
			local avatar = new("ImageLabel", {
				Name = "Avatar",
				Size = Offset(22, 22),
				BackgroundTransparency = 0.3,
				Bg = "Background",
				Image = player and string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150", player.UserId) or "",
				ScaleType = Enum.ScaleType.Crop,
				Radius = 99,
				LayoutOrder = 1,
				ZIndex = 906,
			}, group)
			local avatarStroke = Instance.new("UIStroke")
			avatarStroke.Thickness, avatarStroke.Transparency = 1, 0.35
			bind(avatarStroke, "Color", "Outline")
			avatarStroke.Parent = avatar
		elseif iconName == "clock" then
			makeIxaClock(group, 15, 1)
		else
			makeIcon(group, iconName, 15, "InactiveText", "Background", { ZIndex = 906 }).Root.LayoutOrder = 1
		end
		local text = new("TextLabel", {
			Name = key,
			AutomaticSize = Enum.AutomaticSize.X,
			Size = Offset(0, 20),
			BackgroundTransparency = 1,
			Text = "",
			TextSize = 14,
			Weight = Enum.FontWeight.Medium,
			Fg = "Text",
			ZIndex = 906,
		}, group)
		text.LayoutOrder = 2
		table.insert(items, { Key = key, Group = group, Divider = divider, Label = text, Get = getter })
		labels[key] = text
	end

	local function updateTexts()
		for _, item in items do
			if state[item.Key] then
				local ok, value = pcall(item.Get)
				if ok and value and item.Label.Text ~= value then
					setText(item.Label, value)
				end
			end
		end
	end
	local function applyVisibility()
		local first = true
		for _, item in items do
			local on = state[item.Key] == true
			item.Group.Visible = on
			if on then
				item.Divider.Visible = not first
				first = false
			end
		end
		infoCard.Visible = not first
		brandCard.Visible = state.Brand == true
		updateTexts()
	end
	self.WatermarkClockUpdate = updateTexts
	self.WatermarkApply = applyVisibility
	applyVisibility()
	self.Watermark = frame
	self.WatermarkFader = newFader(frame)
	self.WatermarkParts = { User = labels.User }
	self.WatermarkLayout = function()
		self:_placeOverlays()
	end
	table.insert(
		self.Connections,
		frame:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
			self:_placeOverlays()
		end)
	)
	self:_makeDraggable(frame, frame)
end

function Window:_buildHotkeys()
	local holder = new("Frame", {
		Name = "IxaKeybindList",
		AnchorPoint = Vec2(0, 0.5),
		Position = UDim2.new(0, 8, 0.5, 0),
		Size = Offset(0, 0),
		AutomaticSize = Enum.AutomaticSize.XY,
		BackgroundTransparency = 1,
		Active = true,
		ZIndex = 900,
	}, self.Screen)
	local layout = Instance.new("UIListLayout")
	layout.FillDirection = Enum.FillDirection.Vertical
	layout.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Padding = UDim.new(0, 3)
	layout.Parent = holder
	local padding = Instance.new("UIPadding")
	padding.PaddingTop, padding.PaddingBottom = UDim.new(0, 10), UDim.new(0, 10)
	padding.PaddingLeft, padding.PaddingRight = UDim.new(0, 10), UDim.new(0, 10)
	padding.Parent = holder

	local function makeCard(parent, name, order, width, height, horizontalPadding, spacing)
		local card = new("Frame", {
			Name = name,
			Size = Offset(width or 0, height),
			AutomaticSize = width and Enum.AutomaticSize.None or Enum.AutomaticSize.X,
			Bg = "Element",
			BackgroundTransparency = 0.16,
			ClipsDescendants = true,
			LayoutOrder = order,
			ZIndex = 902,
		}, parent)
		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(0, 8)
		corner.Parent = card
		local stroke = Instance.new("UIStroke")
		stroke.Thickness, stroke.Transparency = 1, 0.45
		bind(stroke, "Color", "Outline")
		stroke.Parent = card
		local glow = new(
			"Frame",
			{ Name = "Glow", Size = Dim2(1, 0, 1, 0), Bg = "Gradient", BackgroundTransparency = 0.82, ZIndex = 902 },
			card
		)
		local glowCorner = Instance.new("UICorner")
		glowCorner.CornerRadius = UDim.new(0, 8)
		glowCorner.Parent = glow
		local gradient = Instance.new("UIGradient")
		gradient.Rotation = 90
		gradient.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.5),
			NumberSequenceKeypoint.new(0.6, 0.82),
			NumberSequenceKeypoint.new(1, 0.9),
		})
		gradient.Parent = glow
		local line = new("Frame", {
			AnchorPoint = Vec2(0.5, 0),
			Position = UDim2.new(0.5, 0, 0, 1),
			Size = Dim2(1, -14, 0, 1),
			Bg = "Gradient",
			BackgroundTransparency = 0.7,
			ZIndex = 903,
		}, card)
		local lineGradient = Instance.new("UIGradient")
		lineGradient.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(0.5, 0.1),
			NumberSequenceKeypoint.new(1, 1),
		})
		lineGradient.Parent = line
		local body = new("Frame", {
			Name = "Body",
			Size = Offset(0, height),
			AutomaticSize = Enum.AutomaticSize.X,
			BackgroundTransparency = 1,
			ZIndex = 904,
		}, card)
		local inset = Instance.new("UIPadding")
		inset.PaddingLeft, inset.PaddingRight = UDim.new(0, horizontalPadding), UDim.new(0, horizontalPadding)
		inset.Parent = body
		local rowLayout = Instance.new("UIListLayout")
		rowLayout.FillDirection = Enum.FillDirection.Horizontal
		rowLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
		rowLayout.VerticalAlignment = Enum.VerticalAlignment.Center
		rowLayout.SortOrder = Enum.SortOrder.LayoutOrder
		rowLayout.Padding = UDim.new(0, spacing)
		rowLayout.Parent = body
		return card, body
	end

	local head, headBody = makeCard(holder, "HeaderCard", 1, nil, 36, 14, 8)
	makeIxaKeyboard(headBody, 17, 1)
	local title = new("TextLabel", {
		Name = "Title",
		AutomaticSize = Enum.AutomaticSize.X,
		Size = Offset(0, 20),
		BackgroundTransparency = 1,
		Text = "hotkeys",
		TextSize = 14,
		Weight = Enum.FontWeight.Medium,
		Fg = "Text",
		ZIndex = 906,
	}, headBody)
	title.LayoutOrder = 2
	local content =
		new("Frame", { Name = "KbContent", Size = Offset(0, 0), BackgroundTransparency = 1, LayoutOrder = 2 }, holder)
	local contentLayout = Instance.new("UIListLayout")
	contentLayout.FillDirection = Enum.FillDirection.Vertical
	contentLayout.SortOrder = Enum.SortOrder.LayoutOrder
	contentLayout.Padding = UDim.new(0, 0)
	contentLayout.Parent = content

	self.Hotkeys = holder
	self.HotkeysHeader = head
	self.HotkeysSeparator = nil
	self.HotkeysContent = content
	self.HotkeysCardBuilder = makeCard
	self.HotkeysFader = newFader(holder)
	self:_makeDraggable(head, holder)
end

function Window:_placeOverlays()
	local size = self.Screen.AbsoluteSize
	if size.X <= 0 then
		return
	end
	if not self.Moved[self.Holder] then
		self.PanelRestPosition = Offset(floor(size.X / 2), floor(size.Y / 2))
		if not self.VisibilityTransition then
			self.Holder.Position = self.PanelRestPosition
		end
	end
	if self.Watermark and not self.Moved[self.Watermark] then
		self.OverlayRest[self.Watermark] = Offset(size.X - 8, 8)
		if not self.OverlayAnimating[self.Watermark] then
			self.Watermark.Position = self.OverlayRest[self.Watermark]
		end
	end
	if self.Hotkeys and not self.Moved[self.Hotkeys] then
		self.OverlayRest[self.Hotkeys] = Offset(8, floor((size.Y - self.Hotkeys.AbsoluteSize.Y) / 2))
		if not self.OverlayAnimating[self.Hotkeys] and not self.HotkeyLayoutAnimating then
			self.Hotkeys.Position = self.OverlayRest[self.Hotkeys]
		end
	end
end

function Window:Destroy()
	for _, connection in self.Connections do
		connection:Disconnect()
	end
	table.clear(Jobs)
	table.clear(HoverSet)
	for _, entry in Active do
		entry.Dead = true
	end
	table.clear(Active)
	table.clear(Tracks)
	if FrameConnection then
		FrameConnection:Disconnect()
		FrameConnection = nil
	end
	if Focus == self then
		Focus = nil
	end
	if ScreenRef == self.Screen then
		ScreenRef = nil
	end
	self.Screen:Destroy()
end

local ixa = {
	Themes = Themes,
	Metrics = Metrics,
	Fonts = Fonts,
	ResolveImage = resolveImage,
	ImageIds = ImageIds,
	Thumbs = Thumbs,
}

local LastWindow

function ixa.new(options)
	options = options or {}
	local globalEnv = typeof(getgenv) == "function" and getgenv() or nil
	local previous = LastWindow or (globalEnv and globalEnv.__ixaWindow)
	if previous then
		pcall(previous.Destroy, previous)
	end
	for key, value in Themes.Default do
		Current[key] = value
	end
	if options.Font then
		FontFamily = Fonts[options.Font] or options.Font
	end
	local minSize = options.MinSize or Vec2(Metrics.MinWindowW, Metrics.MinWindowH)
	minSize = Vec2(minSize.X - minSize.X % 2, minSize.Y - minSize.Y % 2)
	local startSize = options.Size or Vec2(Metrics.WindowW, Metrics.WindowH)
	if TouchOnly then
		local camera = workspace.CurrentCamera
		local view = camera and camera.ViewportSize or Vector2.new(1280, 720)
		startSize = Vec2(math.min(startSize.X, view.X - 64), math.min(startSize.Y, view.Y - 28))
		minSize = Vec2(math.min(minSize.X, startSize.X), math.min(minSize.Y, startSize.Y))
		minSize = Vec2(minSize.X - minSize.X % 2, minSize.Y - minSize.Y % 2)
	end
	local startW, startH = evenClamp(startSize.X, minSize.X, math.huge), evenClamp(startSize.Y, minSize.Y, math.huge)
	local win = setmetatable({
		Width = startW,
		Height = startH,
		MinSize = minSize,
		ColumnW = (startW - Metrics.ContentX - Metrics.Pad * 3) / 2,
		ResizeJobs = {},
		ResizeHandles = {},
		Title = options.Title or "ixa script",
		Tabs = {},
		Sections = {},
		Columns = {},
		Index = {},
		Binds = {},
		FnBinds = {},
		PadCount = 0,
		Colors = {},
		Flags = {},
		HotkeyEntries = {},
		HotkeyOrder = {},
		NotifyStack = {},
		Connections = {},
		Jobs = {},
		Moved = {},
		FlagOwners = {},
		SidebarY = Metrics.FirstCategory,
		SidebarHasTabs = false,
		SidebarAfterCategory = false,
		VisibilityGeneration = 0,
		OverlayRest = {},
		OverlayTarget = {},
		OverlayAnimating = {},
		OverlayEnabled = {},
		Visible = true,
		ThemeName = "Default",
		MenuKey = options.MenuKey or Enum.KeyCode.RightShift,
		LastPopupTime = 0,
		DropdownClosedAt = 0,
	}, Window)
	ConfigCore.attach(win)
	ensureLoop()
	LastWindow, Focus = win, win
	if globalEnv then
		globalEnv.__ixaWindow = win
	end

	local screen = new("ScreenGui", {
		Name = "IxaScript",
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		DisplayOrder = 100,
	})
	guiParent(screen)
	win.Screen = screen
	ScreenRef = screen

	local holder = new("Frame", {
		Name = "Window",
		AnchorPoint = Vec2(0.5, 0.5),
		Size = Offset(win.Width, win.Height),
		ZIndex = 10,
	}, screen)
	win.Holder = holder
	win.Scale = new("UIScale", { Scale = 1, Parent = holder })
	local root = new(
		"Frame",
		{ Bg = "Background", Active = true, Size = Dim2(1, 0, 1, 0), Radius = Metrics.WindowRadius, Border = "Outline" },
		holder
	)
	addShadow(root, "Large")
	win.Root = root
	win.ModalButton = new("TextButton", { Modal = true, Size = Offset(1, 1) }, holder)

	local sidebar = new("Frame", { Size = Dim2(0, Metrics.SidebarW, 1, 0) }, root)
	win.Sidebar = sidebar
	makeIxaMark(sidebar, 20, { Position = Offset(Metrics.Pad * 2, 15) })
	label(
		sidebar,
		{ Text = win.Title, TextSize = 16, Weight = Enum.FontWeight.Bold, X = 51, Y = 11, RowH = 28, W = 85 }
	)
	win.TabList = new("ScrollingFrame", {
		Name = "TabList",
		Position = Offset(0, Metrics.SidebarTop),
		Size = Dim2(1, 0, 1, -(Metrics.SidebarTop + Metrics.SidebarReserve)),
		CanvasSize = Offset(0, 0),
		ScrollBarThickness = 0,
		ScrollingEnabled = not UserInputService.MouseEnabled,
		ClipsDescendants = true,
		ElasticBehavior = Enum.ElasticBehavior.Never,
	}, sidebar)
	win.SidebarTarget = 0
	win.Indicator = new("Frame", {
		Bg = "Inline",
		Size = Offset(Metrics.TabW - 2, Metrics.TabH - 2),
		Radius = Metrics.PillRadius,
		Border = "Outline",
		Visible = false,
	}, win.TabList)
	do
		local function edge(position, rotation)
			local frame = new("Frame", {
				Bg = "Background",
				BackgroundTransparency = 1,
				Position = position,
				Size = Offset(Metrics.SidebarW - 1, 14),
				ZIndex = 4,
			}, sidebar)
			new("UIGradient", { Rotation = rotation, Transparency = NumberSequence.new(1, 0) }, frame)
			return frame
		end
		local fadeTop = edge(Offset(0, Metrics.SidebarTop), 270)
		local fadeBottom = edge(Dim2(0, 0, 1, -(Metrics.SidebarReserve + 14)), 90)
		local showTop, showBottom
		win.SidebarFade = function()
			local y = win.TabList.CanvasPosition.Y
			local maxScroll = math.max(0, win.TabList.CanvasSize.Y.Offset - win:_sidebarViewH())
			local top, bottom = y > 1, y < maxScroll - 1
			if top ~= showTop then
				showTop = top
				animate(fadeTop, "BackgroundTransparency", top and 0 or 1, "Fast")
			end
			if bottom ~= showBottom then
				showBottom = bottom
				animate(fadeBottom, "BackgroundTransparency", bottom and 0 or 1, "Fast")
			end
		end
	end
	local searchButton = new("TextButton", {
		Position = Dim2(0, Metrics.Pad + 1, 1, -(Metrics.Pad + Metrics.SearchH) + 1),
		Size = Offset(Metrics.TabW - 2, Metrics.SearchH - 2),
		Radius = Metrics.PillRadius,
		Border = "Outline",
		BackgroundTransparency = 0,
	}, sidebar)
	interactive(searchButton, "Inline")
	win.SearchButton = searchButton
	makeIcon(searchButton, "search", 14, "InactiveText", "Inline", { Position = Offset(6, 6) })
	win.SearchLabel =
		label(searchButton, { Fg = "InactiveText", Text = "Search...", X = 30, RowH = Metrics.SearchH - 2, Right = 6 })
	searchButton.MouseButton1Click:Connect(function()
		win:OpenSearch()
	end)

	new("Frame", { Bg = "Outline", Position = Offset(Metrics.SidebarW, 0), Size = Dim2(0, 1, 1, 0) }, root)
	win.ContentBack = new("Frame", {
		Name = "ContentBack",
		Bg = "Tab",
		Position = Offset(Metrics.ContentX, 0),
		Size = Dim2(1, -Metrics.ContentX, 1, 0),
		Radius = Metrics.WindowRadius,
		ZIndex = -2,
	}, root)
	local content =
		new("Frame", { Position = Offset(Metrics.ContentX, 0), Size = Dim2(1, -Metrics.ContentX, 1, 0) }, root)
	win.Content = content
	win:_updateSeasonalDecorations(win.ThemeName)
	new("Frame", { Name = "CornerPatch", Bg = "Tab", Size = Dim2(0, 12, 1, 0) }, win.ContentBack)
	win.Pages = new("Frame", {
		Name = "Pages",
		Position = Offset(0, Metrics.Pad),
		Size = Dim2(1, 0, 1, -(Metrics.Pad + Metrics.FooterH)),
		ClipsDescendants = true,
	}, content)
	win.Veil = new("Frame", { Bg = "Tab", BackgroundTransparency = 1, Size = Dim2(1, 0, 1, 0), ZIndex = 5 }, win.Pages)

	do
		local footer = new("Frame", {
			Name = "BetaNotice",
			Position = Dim2(0, 0, 1, -Metrics.FooterH),
			Size = Dim2(1, 0, 0, Metrics.FooterH),
			ZIndex = 6,
		}, content)
		local text = label(footer, {
			Fg = "InactiveText",
			TextSize = 10,
			RowH = Metrics.FooterH,
			ZIndex = 7,
			Text = "Beta version · This script is in beta testing. Bugs and issues will be fixed.",
			Truncate = Enum.TextTruncate.AtEnd,
		})
		text.TextXAlignment = Enum.TextXAlignment.Center
		win.BetaNotice = footer
	end

	win.DragLayer = new("Frame", { Name = "Drag", Size = Dim2(1, 0, 1, 0), ZIndex = 30 }, screen)
	win.Popups = new("Frame", { Name = "Popups", Size = Dim2(1, 0, 1, 0), ZIndex = 40 }, screen)
	win.Dropdowns = new("Frame", { Name = "Dropdowns", Size = Dim2(1, 0, 1, 0), ZIndex = 45 }, screen)
	win.Notifications = new(
		"Frame",
		{ Name = "Notifications", Position = Offset(TouchOnly and 48 or 16, 16), Size = Offset(400, 600), ZIndex = 50 },
		screen
	)
	win.TooltipItems = {}
	do
		local frame = new("Frame", {
			Bg = "Background",
			Visible = false,
			ZIndex = 60,
			AutomaticSize = Enum.AutomaticSize.XY,
			Size = Offset(0, 0),
			Radius = Metrics.PillRadius,
			Border = "Outline",
		}, screen)
		new("UIPadding", {
			PaddingLeft = UDim.new(0, 8),
			PaddingRight = UDim.new(0, 8),
			PaddingTop = UDim.new(0, 5),
			PaddingBottom = UDim.new(0, 5),
		}, frame)
		local text = new("TextLabel", {
			Fg = "Text",
			TextSize = 12,
			TextWrapped = true,
			AutomaticSize = Enum.AutomaticSize.XY,
			Size = Offset(0, 0),
			ZIndex = 61,
		}, frame)
		new("UISizeConstraint", { MaxSize = Vec2(244, math.huge) }, text)
		win.Tooltip = { Frame = frame, Text = text, Item = nil, Time = 0, Shown = false }
	end

	win:_buildWatermark(options)
	win:_buildHotkeys()
	win.OverlayEnabled[win.Hotkeys] = false
	win:_buildKeybindMenu()
	win:_buildPicker()
	win:_buildSearch()
	win:_buildSeasonalDecorations()
	if options.Resizable ~= false then
		win:_buildResize()
	end
	win:_placeOverlays()
	win:_updateResponsiveScale()
	win.WatermarkLayout()
	table.insert(
		win.Connections,
		screen:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
			win:_placeOverlays()
			win:_updateResponsiveScale()
		end)
	)

	win:_makeDraggable(root, holder, function(point)
		return not win:_overControl(point)
	end)

	table.insert(
		win.Connections,
		UserInputService.InputBegan:Connect(function(input, processed)
			if isClick(input) then
				local point = mousePos()
				local dropdown = win.OpenDropdown
				local overDropdown = dropdown and inside(dropdown.Panel, point)
				if dropdown and not overDropdown then
					if inside(dropdown.Input, point) then
						win.DropdownClosedBy, win.DropdownClosedAt = dropdown.Input, os.clock()
					end
					dropdown:Toggle(false)
				end
				if win.ActivePopup and not overDropdown and not inside(win.ActivePopup.Frame, point, 6) then
					win:ClosePopup()
				end
				local optionSection = win.ActiveLegacyOptionSection
				if optionSection and not optionSection.__optionClosing then
					local overOption = inside(optionSection.Root, point, 4)
						or (optionSection.__optionDots and inside(optionSection.__optionDots, point))
						or overDropdown
						or (win.ActivePopup and inside(win.ActivePopup.Frame, point, 6))
					if not overOption then
						optionSection:Close()
					end
				end
			end
			local listening = win.Listening
			if listening then
				local isKey = input.UserInputType == Enum.UserInputType.Keyboard
				local isMouse = input.UserInputType == Enum.UserInputType.MouseButton2
					or input.UserInputType == Enum.UserInputType.MouseButton3
				if isKey or isMouse then
					win.Listening = nil
					listening.Listening = false
					if isKey and input.KeyCode == Enum.KeyCode.Escape then
						listening.Key = nil
					else
						listening.Key = isKey and input.KeyCode or input.UserInputType
					end
					listening.Refresh()
				elseif isClick(input) then
					win.Listening = nil
					listening.Listening = false
					listening.Refresh()
				end
				return
			end
			if win.Capturing or processed then
				return
			end
			if input.KeyCode == win.MenuKey then
				win:Toggle()
			end
			for _, object in win.FnBinds do
				object:_pressed(input)
			end
			for _, object in win.Binds do
				if
					object.Key
					and (object.Key == input.KeyCode or object.Key == input.UserInputType)
					and object.OnPress
				then
					object.OnPress()
				end
			end
		end)
	)

	table.insert(
		win.Connections,
		UserInputService.InputEnded:Connect(function(input)
			for _, object in win.FnBinds do
				object:_released(input)
			end
			for _, object in win.Binds do
				if
					object.Key
					and (object.Key == input.KeyCode or object.Key == input.UserInputType)
					and object.OnRelease
				then
					object.OnRelease()
				end
			end
		end)
	)

	table.insert(
		win.Connections,
		UserInputService.InputChanged:Connect(function(input)
			if
				input.UserInputType ~= Enum.UserInputType.MouseWheel
				or not win.Visible
				or win.Search.Open
				or not win.CurrentTab
			then
				return
			end
			local point = mousePos()
			local dropdown = win.OpenDropdown
			if dropdown then
				if inside(dropdown.Panel, point) then
					return
				end
				dropdown:Toggle(false)
			end
			if inside(win.TabList, point) then
				win:_scrollSidebarTo((win.SidebarTarget or 0) - input.Position.Z * 40, true)
				return
			end
			for _, column in win.CurrentTab.Columns do
				if inside(column.Scroll, point) then
					column:ScrollTo(column.Target - input.Position.Z * 60)
				end
			end
		end)
	)

	local clock, colorClock, watermarkClock = 0, 0, 0
	local function perFrame(dt)
		clock += dt
		colorClock += dt
		watermarkClock += dt
		win.WatermarkFrames = (win.WatermarkFrames or 0) + 1
		if win.WatermarkClockUpdate and watermarkClock >= 1 then
			watermarkClock %= 1
			win.WatermarkClockUpdate()
		end
		if not win.Visible and not win.VisibilityTransition then

			if colorClock >= 1 / 30 then
				colorClock = 0
				for _, color in win.Colors do
					if color.Animation == "Rainbow" then
						local _, s, v = color.Value:ToHSV()
						color:Set(Color3.fromHSV((clock * 0.25) % 1, math.max(s, 0.5), math.max(v, 0.6)))
					elseif color.Animation == "Pulse" then
						local h, s = color.Value:ToHSV()
						color:Set(Color3.fromHSV(h, s, 0.65 + math.sin(clock * 4) * 0.35))
					end
				end
			end
			return
		end
		win:_stepSeasonalDecorations(dt)
		if win.SidebarFade then
			win.SidebarFade()
		end
		win:_updateTooltip(dt)
		if win.OpenDropdown then
			win.OpenDropdown.Follow()
		end
		if win.CurrentTab then
			for _, column in win.CurrentTab.Columns do
				local y = column.Scroll.CanvasPosition.Y
				local showTop, showBottom = y > 1, y < column.ContentH - column.Scroll.AbsoluteSize.Y - 1
				if showTop ~= column.ShowTop then
					column.ShowTop = showTop
					animate(column.FadeTop, "BackgroundTransparency", showTop and 0 or 1, "Fast")
				end
				if showBottom ~= column.ShowBottom then
					column.ShowBottom = showBottom
					animate(column.FadeBottom, "BackgroundTransparency", showBottom and 0 or 1, "Fast")
				end
			end
		end
		if win.Search.Dirty then
			win.Search.Dirty = false
			win.Search.Sync()
		end
		if colorClock >= 1 / 30 then
			colorClock = 0
			for _, color in win.Colors do
				if color.Animation == "Rainbow" then
					local _, s, v = color.Value:ToHSV()
					color:Set(Color3.fromHSV((clock * 0.25) % 1, math.max(s, 0.5), math.max(v, 0.6)))
				elseif color.Animation == "Pulse" then
					local h, s = color.Value:ToHSV()
					color:Set(Color3.fromHSV(h, s, 0.65 + math.sin(clock * 4) * 0.35))
				end
			end
		end
	end
	Jobs[perFrame] = true
	table.insert(win.Jobs, perFrame)

	holder.Visible, win.Visible = false, false
	win.Watermark.Visible, win.Hotkeys.Visible = false, false
	task.defer(function()
		if win.Screen.Parent == nil then
			return
		end
		win:_ensureSettings()
		win:SetVisible(true)
		win:SetOverlayVisible(win.Watermark, true)
	end)

	return win
end

local function legacyPick(options, lower, upper, fallback)
	local value = options[lower]
	if value == nil then
		value = options[upper]
	end
	if value == nil then
		value = fallback
	end
	return value
end

local function legacyControl(control)
	if not control then
		return nil
	end
	local getter = control.Get
	local setter = control.Set
	if not getter then
		getter = function(self)
			return self.Value
		end
	end
	control.get = function(self)
		return getter(self)
	end
	control.set = function(self, value, silent)
		if setter then
			return setter(self, value, silent)
		end
		return nil
	end
	control.GetValue = control.get
	control.SetValue = control.set
	return control
end

local function legacySide(position)
	if position == "right" or position == 2 then
		return 2
	end
	return 1
end

ixa.notify = function(_, options)
	options = options or {}
	if type(options) == "string" then
		options = { text = options }
	end
	local win = LastWindow
	if not win then
		return false
	end
	return win:Notify({
		Text = options.text or options.Text or options.content or options.title or options.Title or "",
		Type = options.type or options.Type or "info",
		Icon = options.icon or options.Icon,
	})
end

local legacyHookStore = type(getgenv) == "function" and getgenv().__ixaLegacyHooks or nil
if type(legacyHookStore) ~= "table" then
	legacyHookStore = {}
end
if type(getgenv) == "function" then
	getgenv().__ixaLegacyHooks = legacyHookStore
end
local legacyHooks = {}
function ixa:hook(key, valueType, serialize, deserialize)
	if type(key) ~= "string" or type(serialize) ~= "function" or type(deserialize) ~= "function" then
		return false
	end
	legacyHooks[key] = { Type = valueType, Save = serialize, Load = deserialize }
	local saved = legacyHookStore[key]
	if saved ~= nil then
		pcall(deserialize, saved)
	end
	return true
end
function ixa:unhook(key)
	local hook = legacyHooks[key]
	if not hook then
		return false
	end
	local ok, value = pcall(hook.Save)
	if ok and value ~= nil then
		legacyHookStore[key] = value
	end
	legacyHooks[key] = nil
	return true
end

ixa.window = function(options)
	options = options or {}
	local win = ixa.new({ Title = options.name or options.Name or "ixa script", MenuKey = options.bind })
	win.Menus = {}
	win.__win = win
	function win:tab(options)
		options = options or {}
		local tab = self:Tab({
			Name = options.name or options.Name or "TAB",
			Icon = options.icon or options.Icon,
			Description = options.tip or options.Tip,
		})
		tab.Name = options.name or options.Name or tab.Name
		tab.page = tab.Page
		tab.Window = self
		function tab:section(options)
			options = options or {}
			local section = self:Section({
				Name = options.name or options.Name or "SECTION",
				Icon = options.icon or options.Icon,
				Side = legacySide(options.side or options.Position),
				Description = options.description or options.Description,
			})
			section.__tab = self
			section.__legacyOptions = {}
			function section:toggle(args)
				args = args or {}
				local callback = args.callback or args.Callback
				local control = self:Toggle({
					Name = legacyPick(args, "name", "Name", "toggle"),
					Default = legacyPick(args, "default", "Default", false),
					Flag = args.flag or args.Flag,
					Callback = callback,
					KeybindName = args.KeybindName,
					Tooltip = args.tooltip or args.Tooltip,
				})
				legacyControl(control)
				if args.Option or args.options then
					local optionSection = self.__tab:section({
						Name = (args.name or args.Name or "toggle") .. " setting",
						side = args.Position or "left",
					})
					optionSection.Root.Visible = false
					local optionScale = Instance.new("UIScale")
					optionScale.Name = "OptionPopupScale"
					optionScale.Parent = optionSection.Root
					optionSection.__optionScale = optionScale
					local win = self.__tab.Window
					local dots = Instance.new("TextButton")
					dots.Name = "AddOption"
					dots.BackgroundTransparency = 1
					dots.Size = TouchOnly and UDim2.fromOffset(30, 26) or UDim2.fromOffset(23, 22)
					dots.AnchorPoint = Vector2.new(1, 0.5)
					dots.Position = UDim2.new(1, TouchOnly and -33 or -35, 0.5, 0)
					dots.Text = "⋯"
					dots.TextSize = 20
					dots.FontFace = Font.new(INTER, Enum.FontWeight.Bold)
					dots.TextStrokeTransparency = 0.2
					dots.TextStrokeColor3 = Current.InactiveText
					dots.TextColor3 = Current.InactiveText
					dots.AutoButtonColor = false
					dots.ZIndex = control.Item.Frame.ZIndex + 2
					dots.Parent = control.Item.Frame
					control.Item.DotsW = dots.Size.X.Offset
					layoutSlots(control.Item)
					optionSection.__optionDots = dots
					local function closeOption(sectionToClose, animated)
						if not sectionToClose then
							return
						end
						if animated and sectionToClose.Root.Visible and sectionToClose.Root.Parent ~= sectionToClose.Column.Scroll then
							if sectionToClose.__optionClosing then
								return
							end
							sectionToClose.__optionClosing = true
							if win.ActiveLegacyOptionSection == sectionToClose then
								win.ActiveLegacyOptionSection = nil
							end
							if sectionToClose.__optionDots and sectionToClose.__optionDots.Parent then
								sectionToClose.__optionDots.TextColor3 = Current.InactiveText
							end
							local targetPosition = sectionToClose.__optionTargetPosition or sectionToClose.Root.Position
							if sectionToClose.__optionScale then
								animate(sectionToClose.__optionScale, "Scale", 0.94 * (sectionToClose.__optionBase or 1), "Fast")
							end
							animate(sectionToClose.Root, "Position", targetPosition + Offset(0, 7), "Fast", {
								Done = function()
									if sectionToClose.__optionClosing then
										sectionToClose.__optionClosing = false
										closeOption(sectionToClose, false)
									end
								end,
							})
							return
						end
						sectionToClose.__optionClosing = false
						snap(sectionToClose.Root, "Position", sectionToClose.Root.Position)
						if sectionToClose.__optionScale then
							snap(sectionToClose.__optionScale, "Scale", sectionToClose.__optionBase or 1)
						end
						if win.ActiveLegacyOptionSection == sectionToClose then
							win.ActiveLegacyOptionSection = nil
						end
						sectionToClose.Root.Visible = false
						if sectionToClose.Root.Parent ~= sectionToClose.Column.Scroll then
							sectionToClose.Root.Parent = sectionToClose.Column.Scroll
							sectionToClose.Root.Size = Dim2(1, 0, 0, sectionToClose.TotalH)
							sectionToClose.Column:Layout(false)
						end
						for object, originalZ in sectionToClose.__optionZIndexes or {} do
							if object.Parent then
								object.ZIndex = originalZ
							end
						end
						sectionToClose.__optionZIndexes = nil
						if sectionToClose.__optionDots and sectionToClose.__optionDots.Parent then
							sectionToClose.__optionDots.TextColor3 = Current.InactiveText
						end
					end
					function optionSection:Close()
						closeOption(self, true)
					end
					dots.MouseButton1Click:Connect(function()
						if win.ActiveLegacyOptionSection == optionSection then
							closeOption(optionSection, true)
							win.ActiveLegacyOptionSection = nil
						else
							if optionSection.__optionClosing then
								closeOption(optionSection, false)
							end
							closeOption(win.ActiveLegacyOptionSection, true)
							optionSection.Column:Layout(true)
							optionSection.Root.Parent = win.Popups

							local width = win.ColumnW
							optionSection.Root.Size = Offset(width, optionSection.TotalH)
							local zIndexes = { [optionSection.Root] = optionSection.Root.ZIndex }
							optionSection.Root.ZIndex += 40
							for _, object in optionSection.Root:GetDescendants() do
								if object:IsA("GuiObject") then
									zIndexes[object] = object.ZIndex
									object.ZIndex += 40
								end
							end
							optionSection.__optionZIndexes = zIndexes
							local screenSize = win.Screen.AbsoluteSize
							local fit = math.min(1, (screenSize.X - 16) / width, (screenSize.Y - 16) / optionSection.TotalH)
							optionSection.__optionBase = fit
							local shownW, shownH = width * fit, optionSection.TotalH * fit
							local point, size = dots.AbsolutePosition, dots.AbsoluteSize
							local x, y
							if TouchOnly then
								x = floor((screenSize.X - shownW) / 2)
								y = floor((screenSize.Y - shownH) / 2)
							else
								x = math.clamp(point.X + size.X + Metrics.Gap, 8, math.max(8, screenSize.X - shownW - 8))
								y = math.clamp(point.Y + size.Y / 2 - shownH / 2, 8, math.max(8, screenSize.Y - shownH - 8))
							end
							local targetPosition = Offset(x, y)
							optionSection.__optionTargetPosition = targetPosition
							optionSection.__optionClosing = false
							optionSection.__optionScale.Scale = 0.94 * fit
							optionSection.Root.Position = targetPosition + Offset(0, 7)
							optionSection.Root.Visible = true
							animate(optionSection.Root, "Position", targetPosition, "Smooth")
							animate(optionSection.__optionScale, "Scale", fit, "Settle")
							win.ActiveLegacyOptionSection = optionSection
						end
						dots.TextColor3 = (win.ActiveLegacyOptionSection == optionSection)
							and Current.Gradient
							or Current.InactiveText
					end)
					control.options = optionSection
				end
				return control
			end
			function section:slider(args)
				args = args or {}
				local control = self:Slider({
					Name = legacyPick(args, "name", "Name", "slider"),
					Min = args.min or args.Min or 0,
					Max = args.max or args.Max or 100,
					Default = legacyPick(args, "default", "Default", args.min or args.Min or 0),
					Decimals = args.decimals or args.Round or args.Rounding or 0,
					Suffix = args.suffix or args.Type or "",
					Flag = args.flag or args.Flag,
					Callback = args.callback or args.Callback,
				})
				return legacyControl(control)
			end
			function section:combo(args)
				args = args or {}
				local control = self:Dropdown({
					Name = legacyPick(args, "name", "Name", "dropdown"),
					Options = args.list or args.Values or {},
					Default = legacyPick(args, "default", "Default", nil),
					Multi = args.multi or args.Multi or false,
					Flag = args.flag or args.Flag,
					Callback = args.callback or args.Callback,
				})
				function control:setlist(values)
					self:SetOptions(values)
				end
				function control:SetValues(values)
					self:SetOptions(values)
				end
				return legacyControl(control)
			end
			function section:color(args)
				args = args or {}
				local control = self:Colorpicker({
					Name = args.name or args.Name or "color",
					Default = args.default or args.Default,
					Flag = args.flag or args.Flag,
					Callback = args.callback or args.Callback,
				})
				return legacyControl(control)
			end
			function section:keybind(args)
				args = args or {}
				local control = self:Keybind({
					Name = args.name or args.Name or "keybind",
					Default = args.default or args.Default,
					Flag = args.flag or args.Flag,
					Callback = args.callback or args.Callback,
				})
				return legacyControl(control)
			end
			function section:button(args)
				args = args or {}
				return self:Button({
					Name = args.name or args.Name or "Button",
					Callback = args.callback or args.Callback,
				})
			end
			function section:label(args)
				args = args or {}
				local control = self:Label({
					Name = args.name or args.Name or args.Text or "",
					Tooltip = args.tooltip or args.Tooltip,
				})
				return legacyControl(control)
			end
			function section:input(args)
				args = args or {}
				local control = self:Textbox({
					Name = args.name or args.Name or "",
					Placeholder = args.hint or args.Placeholder or "",
					Default = args.default or args.Default or "",
					Flag = args.flag or args.Flag,
					Callback = args.callback or args.Callback,
				})
				control.refuse = function() end
				return legacyControl(control)
			end
			function section:player(args)
				args = args or {}
				local gallery = self:Gallery({
					Name = args.name or args.Name or "player",
					Empty = args.empty or args.Empty,
					Search = true,
					Tools = true,
				})
				return {
					load = function(_, items)
						if gallery.SetData then
							gallery:SetData(items)
						end
					end,
					status = function() end,
					modes = function() end,
					scrub = function() end,
					row = gallery.Item and gallery.Item.Frame,
				}
			end
			function section:gallery(args)
				args = args or {}
				return self:Gallery({
					Name = args.name or args.Name or "LIST",
					Icon = args.icon or args.Icon,
					Height = args.height or args.Height,
					Multi = args.multi or args.Multi,
					Search = args.search ~= false,
					Tools = args.tools ~= false,
					Empty = args.empty or args.Empty,
					Callback = args.callback or args.Callback,
				})
			end
			function section:clone(args)
				return self.__tab:clone({
					name = args and (args.name or args.Name),
					side = legacySide(args and (args.side or args.Position)),
					height = args and (args.height or args.Height),
					fov = args and (args.fov or args.Fov),
					zoom = args and args.Zoom,
				})
			end
			function section:Divider()
				return Section.Divider(self)
			end
			function section:AddToggle(args)
				return self:toggle(args)
			end
			function section:AddSlider(args)
				return self:slider(args)
			end
			function section:AddDropdown(args)
				return self:combo(args)
			end
			function section:AddColorPicker(args)
				return self:color(args)
			end
			function section:AddKeybind(args)
				return self:keybind(args)
			end
			function section:AddButton(args)
				return self:button(args)
			end
			function section:AddLabel(args)
				return self:label(args)
			end
			function section:AddInput(args)
				return self:input(args)
			end
			function section:AddPlayer(args)
				return self:player(args)
			end
			function section:AddGallery(args)
				return self:gallery(args)
			end
			function section:AddClone(args)
				return self:clone(args)
			end
			return section
		end
		function tab:sub(options)
			options = options or {}
			return self.Window:tab({
				name = options.name or options.Name or "SUB",
				icon = options.icon or options.Icon,
				tip = options.tip or options.Tip,
			})
		end
		function tab:setopen(value)
			if value == false then
				return self.Window:SelectTab(self)
			end
			return self.Window:SelectTab(self)
		end
		function tab:gallery(args)
			args = args or {}
			local section = self:section({
				Name = args.name or args.Name or "LIST",
				Icon = args.icon or args.Icon,
				Position = args.side or args.Position,
			})
			local gallery = section:gallery(args)
			gallery.setdata = function(object, value)
				return object:SetData(value)
			end
			gallery.setdefault = function(object, value)
				return object:SetDefault(value)
			end
			gallery.set = function(object, value, silent)
				return object:Set(value, silent)
			end
			gallery.get = function(object)
				return object:Get()
			end
			gallery.refresh = function(object)
				return object:Refresh()
			end
			gallery.clear = function(object)
				return object:Clear()
			end
			gallery.all = function(object)
				return object:All()
			end
			gallery.search = function(object, value)
				return object:Search(value)
			end
			return gallery
		end
		function tab:color(args)
			args = args or {}
			local section = self:section({ Name = args.name or "Colors", Position = args.side or "left" })
			return section:color(args)
		end
		function tab:configs(args)
			return self.Window:BuildSettings(self)
		end
		table.insert(self.Menus, tab)
		return tab
	end
	function win:toggle()
		return self:Toggle()
	end
	function win:settheme(name)
		return self:SetTheme(name, true)
	end
	function win:setbind(key)
		self.MenuKey = key
	end
	function win:popup(message)
		return self:Notify({ Text = tostring(message), Type = "info" })
	end
	function win:ask(message)
		return self:Notify({ Text = tostring(message), Type = "warning" })
	end
	function win:unload()
		return self:Destroy()
	end
	return win
end

return ixa
