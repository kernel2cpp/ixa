# ixa UI

Тёмная UI-библиотека для Roblox с анимациями, вкладками, конфигами, поиском по элементам, галереей картинок и превью персонажа.

## Содержание

- [Подключение](#подключение)
- [Быстрый старт](#быстрый-старт)
- [Окно](#окно)
- [Категории, вкладки и секции](#категории-вкладки-и-секции)
- [Общие параметры элементов](#общие-параметры-элементов)
- [Элементы](#элементы)
  - [Toggle](#toggle)
  - [Label](#label)
  - [Divider](#divider)
  - [Keybind](#keybind)
  - [Colorpicker](#colorpicker)
  - [Slider](#slider)
  - [RangeSlider](#rangeslider)
  - [Progress](#progress)
  - [Dropdown](#dropdown)
  - [Button](#button)
  - [Textbox](#textbox)
  - [Listbox](#listbox)
  - [Gallery](#gallery)
  - [Превью персонажа (Tab:clone)](#превью-персонажа-tabclone)
- [Картинки и иконки](#картинки-и-иконки)
- [Уведомления](#уведомления)
- [Флаги и конфиги](#флаги-и-конфиги)
- [Вкладка настроек](#вкладка-настроек)
- [Оформление текста](#оформление-текста)
- [Полный пример](#полный-пример)

## Подключение

```lua
local ixa = loadstring(game:HttpGet("https://raw.githubusercontent.com/kernel2cpp/ixa/refs/heads/main/UI.luau"))()
```

Библиотека возвращает таблицу `ixa`. При повторном запуске скрипта старое окно удаляется автоматически.

## Быстрый старт

```lua
local ixa = loadstring(game:HttpGet("https://raw.githubusercontent.com/kernel2cpp/ixa/refs/heads/main/UI.luau"))()

local window = ixa.new({ Title = "my script" })

window:Category("Main")
local tab = window:Tab({ Name = "Combat", Icon = "target" })

local section = tab:Section({ Name = "Aim", Icon = "crosshair", Side = 1 })

section:Toggle({
	Name = "Enabled",
	Default = false,
	Callback = function(value)
		print("enabled", value)
	end,
})

section:Slider({
	Name = "Smoothness",
	Min = 0,
	Max = 100,
	Default = 35,
	Suffix = "%",
	Callback = function(value)
		print("smoothness", value)
	end,
})

section:Button({
	Name = "Say hello",
	Icon = "send",
	Callback = function()
		window:Notify({ Text = "Hello!", Type = "success" })
	end,
})
```

Меню открывается и закрывается клавишей `RightShift` (меняется параметром `MenuKey`).

## Окно

### `ixa.new(options)`

Создаёт окно и возвращает объект окна.

| Параметр | Тип | По умолчанию | Описание |
| --- | --- | --- | --- |
| `Title` | `string` | `"ixa script"` | Заголовок в левом верхнем углу |
| `Size` | `Vector2` | `586 x 466` | Стартовый размер окна |
| `MinSize` | `Vector2` | `520 x 380` | Минимальный размер при ресайзе |
| `MenuKey` | `Enum.KeyCode` | `RightShift` | Клавиша показа и скрытия меню |
| `Font` | `string` | `"Inter"` | Шрифт (см. [Оформление текста](#оформление-текста)) |

```lua
local window = ixa.new({
	Title = "my script",
	Size = Vector2.new(760, 470),
	MenuKey = Enum.KeyCode.Insert,
})
```

Окно можно двигать за верхнюю часть и менять ему размер за правый нижний угол.

### Методы окна

| Метод | Описание |
| --- | --- |
| `window:Category(name)` | Добавляет заголовок категории в боковую панель |
| `window:Tab(options)` | Создаёт вкладку и возвращает её |
| `window:SelectTab(tab, instant)` | Переключает на вкладку |
| `window:Notify(options)` | Показывает уведомление |
| `window:SetVisible(visible)` | Показывает или скрывает окно |
| `window:Toggle()` | Переключает видимость окна |
| `window:SetSize(width, height)` | Меняет размер окна |
| `window:OpenSearch()` / `window:CloseSearch()` | Открывает и закрывает поиск по элементам |
| `window:SetCasing(name)` | Регистр текста |
| `window:SetFont(name)` | Шрифт |
| `window:SetTextWeight(name)` | Толщина текста |
| `window:SaveConfig(name)` | Сохраняет конфиг |
| `window:LoadConfig(name)` | Загружает конфиг, возвращает `true`, если он найден |
| `window:DeleteConfig(name)` | Удаляет конфиг |
| `window:ListConfigs()` | Список имён конфигов |
| `window:ExportConfig()` | Возвращает конфиг в виде JSON-строки |
| `window:ImportConfig(json)` | Применяет конфиг из JSON-строки |
| `window:BuildSettings(tab)` | Заполняет вкладку готовыми настройками |
| `window:Destroy()` | Полностью удаляет окно |

Поиск открывается кнопкой `Search...` в нижней части боковой панели и ищет элементы по названию.

## Категории, вкладки и секции

### Категория

```lua
window:Category("Main")
```

Просто подпись в боковой панели. Вкладки, созданные после неё, идут под этой подписью.

### Вкладка

```lua
local tab = window:Tab({
	Name = "Combat",
	Icon = "target",
	OnSelect = function(tab, previous)
		print("opened", tab.Name)
	end,
})
```

| Параметр | Описание |
| --- | --- |
| `Name` | Название вкладки |
| `Icon` | Иконка (см. [Картинки и иконки](#картинки-и-иконки)) |
| `OnSelect` | Функция, которая вызывается при открытии вкладки |

### Секция

Секция это карточка, в которую добавляются элементы. У вкладки две колонки.

```lua
local section = tab:Section({
	Name = "Aim",
	Icon = "crosshair",
	Side = 1,
	Description = "Aim assist settings",
})
```

| Параметр | Описание |
| --- | --- |
| `Name` | Заголовок секции |
| `Icon` | Иконка рядом с заголовком |
| `Side` | Колонка: `1` слева, `2` справа |
| `Description` | Необязательная подпись под заголовком |

Секции можно перетаскивать за заголовок.

## Общие параметры элементов

Эти параметры работают почти у всех элементов (Toggle, Label, Slider, RangeSlider, Progress, Dropdown, Button, Textbox, Listbox, Gallery, Keybind, Colorpicker).

| Параметр | Описание |
| --- | --- |
| `Icon` | Иконка слева от названия (у Button внутри кнопки) |
| `Tooltip` | Подсказка при наведении |
| `Disabled` | `true`, чтобы создать элемент неактивным |
| `Hidden` | `true`, чтобы создать элемент скрытым |
| `DependsOn` | Другой элемент, от значения которого зависит этот |
| `DependsCheck` | Функция `function(value) return ... end`, решает, разрешён ли элемент. По умолчанию значение должно быть `true` |
| `DependsHide` | `true`, чтобы при невыполнении условия элемент скрывался, а не блокировался |
| `Flag` | Свой ключ для сохранения в конфиг |
| `NoSave` | `true`, чтобы элемент не попадал в конфиги |

Общие методы:

| Метод | Описание |
| --- | --- |
| `element:SetEnabled(bool)` | Включает или блокирует элемент |
| `element:SetVisible(bool, instant)` | Показывает или скрывает элемент |
| `element:SetTooltip(text)` | Меняет подсказку |
| `element:SetIcon(source)` | Меняет иконку |
| `element:DependsOn(source, check, hide)` | Привязывает элемент к другому |

Пример зависимости:

```lua
local master = section:Toggle({ Name = "Master", Default = false })

section:Slider({
	Name = "Strength",
	Min = 0,
	Max = 10,
	DependsOn = master,
})

section:Button({
	Name = "Advanced",
	DependsOn = master,
	DependsHide = true,
})
```

## Элементы

### Toggle

Переключатель.

```lua
local toggle = section:Toggle({
	Name = "Aimbot",
	Icon = "crosshair",
	Default = false,
	Keybind = Enum.KeyCode.E,
	KeybindMode = "Hold",
	Color = Color3.fromRGB(255, 80, 80),
	Callback = function(value)
		print(value)
	end,
})
```

| Параметр | Описание |
| --- | --- |
| `Name` | Название |
| `Default` | Начальное значение, `false` по умолчанию |
| `Callback` | `function(value)` |
| `Keybind` | Клавиша (`Enum.KeyCode` или `Enum.UserInputType`), чтобы показать рядом кнопку бинда |
| `KeybindMode` | `"Toggle"` (по умолчанию) или `"Hold"` |
| `KeybindName` | Имя в списке хоткеев |
| `Color` | Начальный цвет, чтобы показать рядом цветовой свотч |
| `ColorAlpha` | Начальная прозрачность цвета |
| `ColorCallback` | `function(color, alpha)` |

Методы и поля: `toggle:Set(value, silent)`, `toggle.Value`, `toggle.Keybind`, `toggle.Color`. Параметр `silent = true` меняет значение без вызова `Callback`.

Режим бинда можно переключить правым кликом по кнопке бинда. Включённые тогглы с биндами отображаются в списке хоткеев.

### Label

Текстовая строка. К ней тоже можно прикрепить бинд и цвет.

```lua
local info = section:Label({ Name = "Status: idle" })
info:Set("Status: running")
```

Параметры: `Name` (или `Text`), `Keybind`, `KeybindMode`, `Color`, `ColorAlpha`, `ColorCallback`. Метод: `label:Set(text)`.

### Divider

Разделитель между элементами.

```lua
section:Divider()
```

### Keybind

Отдельная кнопка бинда.

```lua
local bind = section:Keybind({
	Name = "Fly",
	Default = Enum.KeyCode.F,
	Mode = "Toggle",
	Callback = function()
		print("pressed")
	end,
})
```

| Параметр | Описание |
| --- | --- |
| `Name` | Название |
| `Default` | Клавиша по умолчанию |
| `Mode` | `"Toggle"` или `"Hold"` |
| `Callback` | Вызывается при нажатии |

Метод `bind:Set(key)`, поля `bind.Key` и `bind.Mode`. Нажми на кнопку и затем на клавишу, чтобы назначить бинд. Правый клик открывает меню режима.

### Colorpicker

```lua
local color = section:Colorpicker({
	Name = "ESP color",
	Default = Color3.fromRGB(184, 139, 255),
	Alpha = 0,
	Callback = function(value, alpha)
		print(value, alpha)
	end,
})

color:Set(Color3.fromRGB(255, 0, 0), 0, true)
```

Параметры: `Name`, `Default` (`Color3`), `Alpha` (0..1), `Callback`. Метод `color:Set(color, alpha, silent)`, поля `color.Value` и `color.Alpha`.

### Slider

```lua
local slider = section:Slider({
	Name = "FOV",
	Min = 30,
	Max = 120,
	Default = 70,
	Decimals = 0,
	Suffix = "°",
	Callback = function(value)
		print(value)
	end,
})
```

| Параметр | Описание |
| --- | --- |
| `Name` | Название |
| `Min`, `Max` | Границы, по умолчанию `0` и `100` |
| `Default` | Начальное значение |
| `Decimals` | Знаков после запятой |
| `Suffix` | Текст после числа |
| `Callback` | `function(value)` |

Метод `slider:Set(value, silent, animated)`, поле `slider.Value`. Нажатие на число рядом с названием позволяет ввести значение вручную.

### RangeSlider

Слайдер с двумя ручками.

```lua
local range = section:RangeSlider({
	Name = "Distance",
	Min = 0,
	Max = 500,
	Default = { 50, 300 },
	Suffix = "m",
	Callback = function(value)
		print(value[1], value[2])
	end,
})
```

Параметры те же, что у Slider, но `Default` это таблица `{ от, до }`. `Callback` получает такую же таблицу. Метод `range:Set(value, silent, animated)`.

### Progress

Полоса прогресса только для отображения, без ввода.

```lua
local progress = section:Progress({
	Name = "Loading",
	Min = 0,
	Max = 100,
	Default = 0,
	Percent = true,
})

progress:Set(65)
```

| Параметр | Описание |
| --- | --- |
| `Min`, `Max`, `Default` | Диапазон и начальное значение |
| `Decimals`, `Suffix` | Формат числа |
| `Percent` | `true`, чтобы показывать проценты вместо значения |

Методы: `progress:Set(value, animated)`, `progress:Get()`.

### Dropdown

Выпадающий список с одиночным или множественным выбором.

```lua
local single = section:Dropdown({
	Name = "Target part",
	Options = { "Head", "Torso", "Legs" },
	Default = "Head",
	Callback = function(value)
		print(value)
	end,
})

local multi = section:Dropdown({
	Name = "Hitboxes",
	Options = { "Head", "Torso", "Arms", "Legs" },
	Multi = true,
	Default = { "Head" },
	Callback = function(selected)
		for option, enabled in selected do
			print(option, enabled)
		end
	end,
})
```

| Параметр | Описание |
| --- | --- |
| `Name` | Название |
| `Options` | Список строк |
| `Multi` | `true` для множественного выбора |
| `Default` | Строка, а при `Multi` список строк |
| `Empty` | Текст, когда опций нет |
| `MaxRows` | Сколько строк показывать без прокрутки, по умолчанию 10 |
| `Callback` | При одиночном выборе получает строку, при `Multi` таблицу вида `{ ["Head"] = true }` |

Методы: `dropdown:Set(value, silent)` (при `Multi` принимает список), `dropdown:SetOptions(list)`, `dropdown:Toggle(open)`.

### Button

```lua
local button = section:Button({
	Name = "Teleport",
	Icon = "map-pin",
	Callback = function()
		print("clicked")
	end,
})
```

Параметры: `Name`, `Icon`, `Callback`. Поле `button.Instance` даёт доступ к самой кнопке.

### Textbox

```lua
local box = section:Textbox({
	Name = "Player name",
	Placeholder = "Enter a name",
	Default = "",
	Callback = function(text)
		print(text)
	end,
})

box:Set("Roblox", true)
```

`Callback` вызывается, когда поле теряет фокус. Метод `box:Set(text, silent)`, поле `box.Value`, `box.Instance` это настоящий `TextBox`.

### Listbox

Список с выбором одной строки.

```lua
local list = section:Listbox({
	Height = 150,
	Options = { "First", "Second", "Third" },
	Empty = "Nothing here yet",
	Callback = function(value)
		print(value)
	end,
})

list:SetOptions({ "A", "B" })
list:Set("B")
```

Параметры: `Options`, `Height` (по умолчанию 177), `Empty`, `Callback`. Методы: `list:Set(value, silent)`, `list:SetOptions(list)`, поле `list.Value`.

### Gallery

Сетка карточек с картинками и подписями, поиском и выбором. Подходит для выбора карт, аватаров, предметов.

```lua
local gallery = section:Gallery({
	Name = "Maps",
	Height = 300,
	Cell = 76,
	Multi = true,
	List = {
		{ Name = "Bank 2", Image = 123456789 },
		{ Name = "Barn", Image = 987654321 },
		{ Name = "Beach Resort", Display = "Beach Resort", Image = "maps/beach.png" },
		"Plain entry",
	},
	Callback = function(selected)
		print(table.concat(selected, ", "))
	end,
})
```

**Параметры**

| Параметр | По умолчанию | Описание |
| --- | --- | --- |
| `Name` | `"Gallery"` | Заголовок и название для поиска по меню |
| `List` | `{}` | Список записей (см. ниже) |
| `Height` | `200` | Высота сетки, от 90 до 560 |
| `Cell` | `76` | Желаемая ширина карточки, от 44 до 220. Реальная ширина подгоняется под ширину секции |
| `Gap` | `6` | Расстояние между карточками |
| `Multi` | `false` | Множественный выбор |
| `Default` | нет | Что выбрано в начале: строка, а при `Multi` список или строка через запятую |
| `Search` | `true` | Показывать поле поиска |
| `Tools` | `true` | Показывать панель кнопок (очистить, выбрать всё, обновить) |
| `Reset` | `false` | При одиночном выборе повторный клик по выбранной карточке снимает выбор |
| `Thumb` | `"Asset"` | Тип превью по `Id` (см. ниже) |
| `Blank` | `"image"` | Иконка-заглушка, если у записи нет картинки |
| `Empty` | `"Nothing here yet"` | Текст, когда ничего не найдено |
| `Placeholder` | `"Search"` | Подсказка в поле поиска |
| `Buttons` | нет | Свои кнопки в панели: `{ { Icon = "...", Tip = "...", Callback = function(gallery) end } }` |
| `Action` | нет | Маленькая кнопка в углу каждой карточки: `{ Icon = "...", Callback = function(name, gallery, x, y, head) end }` |
| `Context` | нет | `function(name, gallery, x, y, head)`, вызывается правым кликом или долгим нажатием на карточку |
| `Save` | `true` | `false`, чтобы не сохранять выбор в конфиг |
| `Callback` | нет | При одиночном выборе получает строку (или `nil`), при `Multi` список имён |

**Поля записи**

Запись это либо строка, либо таблица:

| Поле | Описание |
| --- | --- |
| `Name` | Идентификатор. Его получает `Callback` |
| `Display` или `Label` | Подпись под картинкой, если она должна отличаться от `Name` |
| `Image` (или `Icon`) | Источник картинки (см. [Картинки и иконки](#картинки-и-иконки)) |
| `Id` | Числовой ID, из которого строится превью по правилу `Thumb` |

**Типы `Thumb`:** `Asset`, `BundleThumbnail`, `AvatarHeadShot`, `Avatar`, `AvatarBust`, `GameIcon`, `GamePass`, `BadgeIcon`, `Outfit`, `Group`.

```lua
section:Gallery({
	Name = "Players",
	Thumb = "AvatarHeadShot",
	List = {
		{ Name = "Roblox", Id = 1 },
		{ Name = "Builderman", Id = 156 },
	},
})
```

**Методы**

| Метод | Описание |
| --- | --- |
| `gallery:Get()` | Текущий выбор: строка или список |
| `gallery:Set(value, silent)` | Задать выбор |
| `gallery:SetDefault(value)` | Задать выбор без вызова `Callback` |
| `gallery:SetData(list)` | Заменить список записей |
| `gallery:Clear()` | Снять выбор |
| `gallery:All()` | Выбрать всё, что видно (при `Multi`) |
| `gallery:Refresh()` | Перерисовать с учётом поиска |
| `gallery:Values()` | Список всех имён |
| `gallery:Search(text)` | Вписать текст в поиск |

Ширина секции зависит от ширины окна. Чтобы карточки шли в три колонки, сделай окно шире, например `Size = Vector2.new(760, 470)`.

### Превью персонажа (Tab:clone)

Показывает 3D-модель твоего персонажа с вращением мышью.

```lua
local preview = tab:clone({
	Name = "My character",
	Side = 1,
	Height = 270,
	spin = 24,
})
```

| Параметр | По умолчанию | Описание |
| --- | --- | --- |
| `Name` | `"Clone"` | Заголовок секции |
| `Side` | `1` | Колонка, `1` или `2` |
| `Height` | `208` | Высота, от 90 до 560 |
| `Icon` | `"user"` | Иконка секции |
| `fov` | `45` | Угол обзора камеры, от 10 до 100 |
| `yaw`, `pitch` | `18`, `-6` | Начальный поворот |
| `zoom` | `1` | Приближение, от 0.35 до 4 |
| `spin` | `24` | Скорость авто-вращения в градусах в секунду, `0` отключает |
| `sens` | `0.5` | Чувствительность вращения мышью |
| `rotate` | `true` | `false` отключает вращение мышью |
| `reset` | `true` | `false` скрывает кнопку `R` для сброса |
| `callback` | нет | `function(model, preview)`, вызывается, когда модель готова |

Возвращает объект превью с методами: `preview:set(yaw, pitch)`, `preview:get()`, `preview:setzoom(zoom)`, `preview:setspin(spin)`, `preview:setfov(value)`, `preview:reset()`, `preview:refresh()` (перезагрузить модель), `preview:redraw()`, `preview:destroy()`.

## Картинки и иконки

Везде, где принимается иконка или картинка (`Icon`, `Image` у записей Gallery, `Icon` у Notify), можно передать:

| Что передать | Пример |
| --- | --- |
| Число | `123456789` |
| Строка из цифр | `"123456789"` |
| Ссылка Roblox | `"rbxassetid://123456789"` |
| Миниатюра | `"rbxthumb://type=AvatarHeadShot&id=1&w=150&h=150"` |
| Имя встроенной иконки | `"crosshair"` |
| Путь к локальному файлу | `"ixa/logo.png"` |

Важно:

- Нужен именно ID изображения (Image), а не ID декали из Toolbox. Декаль часто не отображается.
- Локальные файлы работают, только если у твоего экзекутора есть `isfile` и `getcustomasset`. Путь указывается относительно папки workspace.
- Обычные ссылки `https://...` Roblox сам не грузит, поэтому напрямую они не отображаются.
- Миниатюры `rbxthumb://` не окрашиваются в цвет темы, остальные иконки окрашиваются.

Функция разбора доступна снаружи: `ixa.ResolveImage(source)`. Также доступны таблицы `ixa.ImageIds` (имя иконки в ID) и `ixa.Thumbs` (типы миниатюр).

<details>
<summary>Встроенные векторные иконки</summary>

`target`, `bullet`, `smile`, `globe`, `bomb`, `file`, `gear`, `robot`, `wrench`, `cube`, `search`, `user`, `key`, `grip`, `check`, `layout`, `reset`, `logo`

</details>

<details>
<summary>Иконки Lucide (по ID)</summary>

`activity`, `banknote`, `bell`, `book`, `bot`, `box`, `boxes`, `brain`, `bug`, `car`, `car-front`, `check`, `chevron-down`, `chevron-right`, `chevron-up`, `circle-dot`, `clipboard-paste`, `clock`, `code`, `copy`, `pipette`, `cog`, `coins`, `compass`, `crosshair`, `crown`, `database`, `dices`, `ellipsis`, `eye`, `eye-off`, `file-text`, `fish`, `flame`, `folder`, `footprints`, `gamepad-2`, `gauge`, `ghost`, `globe`, `hand`, `heart`, `home`, `image`, `info`, `key`, `keyboard`, `layers`, `link`, `list`, `list-music`, `lock`, `log-out`, `map`, `map-pin`, `minus`, `monitor`, `move`, `mouse-pointer`, `music`, `package`, `palette`, `pause`, `person-standing`, `pickaxe`, `play`, `plus`, `power`, `radar`, `radio`, `refresh-cw`, `repeat`, `repeat-1`, `rocket`, `save`, `scan-eye`, `search`, `send`, `settings`, `settings-2`, `shield`, `shield-check`, `shirt`, `shopping-cart`, `shuffle`, `skip-back`, `skip-forward`, `skull`, `sliders-horizontal`, `sparkles`, `star`, `swatch-book`, `sword`, `swords`, `target`, `terminal`, `toggle-right`, `trash-2`, `user`, `users`, `users-round`, `video`, `volume-2`, `wand-sparkles`, `wifi`, `wrench`, `x`, `zap`

</details>

Если имя есть и среди векторных, и среди Lucide, используется векторная иконка.

## Уведомления

```lua
window:Notify({
	Text = "Config loaded",
	Type = "success",
	Icon = "check",
	Duration = 4,
})

window:Notify("Short form")
```

| Параметр | По умолчанию | Описание |
| --- | --- | --- |
| `Text` | нет | Текст уведомления |
| `Type` | `"success"` | `"success"`, `"info"`, `"warning"` или `"error"`, влияет на цвет иконки |
| `Icon` | зависит от типа | Любой источник иконки, в том числе картинка |
| `Duration` | `3` | Сколько секунд показывать |

Одновременно видно до шести уведомлений.

## Флаги и конфиги

Каждый элемент, который хранит значение (Toggle, Slider, RangeSlider, Dropdown, Textbox, Keybind, Colorpicker, Gallery), автоматически получает флаг вида `Вкладка/Секция/Название`. Чтобы задать свой, используй параметр `Flag`. Чтобы исключить элемент из конфигов, поставь `NoSave = true`.

```lua
section:Toggle({ Name = "Enabled", Flag = "aim_enabled" })

local object = window.Flags["aim_enabled"]
print(object.Value)
```

Работа с конфигами:

```lua
window:SaveConfig("legit")
window:LoadConfig("legit")
window:DeleteConfig("legit")
print(window:ListConfigs())

local json = window:ExportConfig()
window:ImportConfig(json)
```

Конфиги сохраняются в папку `ixa/` рабочей директории экзекутора в виде `.json`. Если у экзекутора нет `writefile`, конфиги живут только в памяти до перезапуска.

## Вкладка настроек

Готовая вкладка с управлением конфигами, автозагрузкой и настройками меню:

```lua
local settings = window:Tab({ Name = "Settings", Icon = "gear" })
window:BuildSettings(settings)
```

В ней есть:

- **Profiles**: список конфигов, создание, загрузка, удаление, перезапись
- **Share**: экспорт и импорт конфига через буфер обмена
- **Autoload**: автоматическая загрузка выбранного конфига при запуске
- **Menu**: регистр текста, клавиша меню, водяной знак, список хоткеев, шрифт и толщина текста

## Оформление текста

```lua
window:SetCasing("Upper Case")
window:SetFont("Roboto")
window:SetTextWeight("Bold")
```

| Метод | Значения |
| --- | --- |
| `SetCasing` | `"Normal"`, `"Lower Case"`, `"Upper Case"`, `"Bold Case"` |
| `SetFont` | `"Inter"`, `"Builder Sans"`, `"Roboto"`, `"Montserrat"`, `"Source Sans Pro"`, `"Ubuntu"`, `"Nunito"`, `"Arimo"` |
| `SetTextWeight` | `"Regular"`, `"Medium"`, `"SemiBold"`, `"Bold"` |

## Полный пример

```lua
local ixa = loadstring(game:HttpGet("https://raw.githubusercontent.com/kernel2cpp/ixa/refs/heads/main/UI.luau"))()

local window = ixa.new({ Title = "ixa demo", Size = Vector2.new(760, 470) })

window:Category("Main")
local main = window:Tab({ Name = "Main", Icon = "target" })

local aim = main:Section({ Name = "Aim", Icon = "crosshair", Side = 1 })

local enabled = aim:Toggle({
	Name = "Enabled",
	Icon = "power",
	Keybind = Enum.KeyCode.E,
	KeybindMode = "Toggle",
	Color = Color3.fromRGB(184, 139, 255),
})

aim:Slider({
	Name = "FOV",
	Min = 30,
	Max = 120,
	Default = 70,
	Suffix = "°",
	DependsOn = enabled,
})

aim:Dropdown({
	Name = "Hitboxes",
	Options = { "Head", "Torso", "Arms", "Legs" },
	Multi = true,
	Default = { "Head" },
	DependsOn = enabled,
})

aim:Button({
	Name = "Notify",
	Icon = "bell",
	Callback = function()
		window:Notify({ Text = "It works", Type = "info" })
	end,
})

main:clone({ Name = "My character", Side = 2, Height = 240 })

window:Category("Visuals")
local maps = window:Tab({ Name = "Maps", Icon = "map" })
local mapSection = maps:Section({ Name = "Maps", Icon = "map", Side = 1 })

mapSection:Gallery({
	Name = "Maps",
	Height = 280,
	Multi = true,
	Thumb = "AvatarHeadShot",
	List = {
		{ Name = "Bank", Id = 1 },
		{ Name = "Barn", Id = 156 },
		{ Name = "Beach", Id = 261 },
	},
	Callback = function(selected)
		print(table.concat(selected, ", "))
	end,
})

window:Category("Misc")
local settings = window:Tab({ Name = "Settings", Icon = "gear" })
window:BuildSettings(settings)
```
