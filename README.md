## Toggle

```lua
local esp = sec:Toggle({
	Name = "ESP",
	Default = false,
	Callback = function(on) print(on) end,
	Keybind = Enum.KeyCode.X,          -- чип клавиши справа
	KeybindMode = "Toggle",            -- "Toggle" | "Hold"
	KeybindName = "ESP",               -- имя в списке хоткеев
	Color = Color3.fromRGB(255, 0, 0), -- цветовой свотч справа
	ColorAlpha = 0,
	ColorCallback = function(color, alpha) end,
})

esp:Set(true)         -- с колбэком
esp:Set(true, true)   -- без колбэка
print(esp.Value, esp.Keybind, esp.Color)
```

- клик по чипу клавиши: режим ожидания (`...`), жми клавишу или M2/M3, Escape очищает бинд
- ПКМ по чипу: меню On Toggle / On Hold
- `Default = true` включает тогл, но колбэк при создании не вызывается
- `Set` с тем же значением ничего не делает

## Label

```lua
local l = sec:Label({ Name = "Status: idle" })
l:Set("Status: running")

-- с инлайн-контролами
sec:Label({ Name = "Hint", Keybind = Enum.KeyCode.F, Color = Color3.new(1, 1, 1) })
```

Просто текст. `Keybind`/`Color` добавляют чип и свотч справа. Колбэков у них нет, вешай на `l.Keybind.OnPress` / `l.Keybind.OnRelease`.

## Divider

```lua
sec:Divider()
```

Тонкая линия между группами элементов. Опций нет.

## Keybind

```lua
local kb = sec:Keybind({
	Name = "Panic",
	Default = Enum.KeyCode.Delete,     -- или Enum.UserInputType.MouseButton3
	Mode = "Toggle",
	Callback = function() print("pressed") end,
})

kb.OnRelease = function() print("released") end
kb:Set(Enum.KeyCode.K)
print(kb.Key, kb.Mode)
```

- `Callback` срабатывает на нажатие, на отпускание вешай `kb.OnRelease`
- нажатия, уже обработанные игрой (чат, текстбокс), игнорируются
- ПКМ по чипу меняет режим

## Colorpicker

```lua
local cp = sec:Colorpicker({
	Name = "Box Color",
	Default = Color3.fromRGB(184, 139, 255),
	Alpha = 0,
	Callback = function(color, alpha) end,
})

cp:Set(Color3.new(1, 0, 0), 0.2)       -- цвет, альфа
cp:Set(Color3.new(1, 0, 0), nil, true) -- без колбэка
print(cp.Value, cp.Alpha)

cp.Animation = "Rainbow"  -- "None" | "Rainbow" | "Pulse"
```

Клик по свотчу открывает пикер. Rainbow крутит оттенок, Pulse пульсирует яркость. В обоих случаях колбэк вызывается ~30 раз в секунду.

## Slider

```lua
local fov = sec:Slider({
	Name = "FOV",
	Min = 0, Max = 360, Default = 90,
	Decimals = 0,      -- шаг = 10^-Decimals
	Suffix = "°",
	Callback = function(v) print(v) end,
})

fov:Set(120)                -- с анимацией и колбэком
fov:Set(120, true)          -- без колбэка
fov:Set(120, false, false)  -- без анимации
```

- тянуть за трек или кликнуть в нужную точку
- клик по чипу значения справа: ввод числа руками
- значение клампится в `Min..Max` и округляется по `Decimals`
- колбэк только если значение реально изменилось

## RangeSlider

```lua
local r = sec:RangeSlider({
	Name = "Distance",
	Min = 0, Max = 1000, Default = { 100, 500 },
	Decimals = 0, Suffix = "m",
	Callback = function(range) print(range[1], range[2]) end,
})

r:Set({ 50, 800 })
print(r.Value[1], r.Value[2])
```

Два бегунка, берётся ближайший к месту клика. Два чипа (мин и макс), оба редактируются вводом. Нижняя граница не может уйти выше верхней.

## Dropdown

```lua
-- одиночный выбор
local part = sec:Dropdown({
	Name = "Target Part",
	Options = { "Head", "Torso", "Random" },
	Default = "Head",
	MaxRows = 6,
	Empty = "No options",
	Callback = function(option) print(option) end,
})
part:Set("Torso")

-- мультивыбор
local parts = sec:Dropdown({
	Name = "Parts",
	Multi = true,
	Options = { "Head", "Torso", "Arms", "Legs" },
	Default = { "Head" },
	Callback = function(set)           -- { Head = true, Arms = true }
		if set.Head then print("head on") end
	end,
})
parts:Set({ "Head", "Arms" })          -- принимает список строк
parts:SetOptions({ "A", "B", "C" })
parts:Toggle(false)                    -- закрыть программно
```

- в Multi `Value` и аргумент колбэка это таблица `{ [опция] = true }`, а `:Set` принимает обычный список
- в одиночном режиме панель закрывается после выбора, в Multi остаётся открытой
- панель сама открывается вверх, если снизу нет места

## Button

```lua
sec:Button({
	Name = "Unload",
	Callback = function() print("clicked") end,
})
```

Колбэк без аргументов.

## Textbox

```lua
local tb = sec:Textbox({
	Name = "Target",
	Placeholder = "player name",
	Default = "",
	Callback = function(text) print(text) end,
})

tb:Set("Bob")
tb:Set("Bob", true)            -- без колбэка
print(tb.Value, tb.Instance.Text)
```

Колбэк срабатывает при потере фокуса (Enter или клик мимо), не на каждый символ. Для живого чтения используй `tb.Instance`, это настоящий `TextBox`.

## Listbox

```lua
local lb = sec:Listbox({
	Name = "Targets",
	Height = 177,
	Empty = "Nothing here yet",
	Options = { "Alice", "Bob" },
	Callback = function(selected) print(selected) end,
})

lb:SetOptions({ "Carol", "Dave" })
lb:Set("Dave")
print(lb.Value)
```

Список с прокруткой и одиночным выбором. В поиск не индексируется.

## общее для всех элементов

```lua
sec:Slider({ Name = "FOV", Min = 0, Max = 360, Flag = "aim_fov", NoSave = false })
```

- `Flag`: свой ключ в `win.Flags`, по умолчанию `"Tab/Section/Name"`
- `NoSave = true`: элемент не попадает в конфиги
- `.Value` читается у всех значимых элементов
- у `Keybind`, `Toggle` с биндом и `Colorpicker` ключи во флагах: `Flag`, `Flag/Key`, `Flag/Color`
