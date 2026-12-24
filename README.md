# Obscura

Librería de interfaz para Roblox en Luau. Ejemplo completo en `Example.lua`.

## Carga

```lua
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/obscuravs/Window/refs/heads/main/obscura.lua"))()
local Window = Library:CreateWindow({})
local Tab = Window:Tab({ Title = "Principal", Icon = "house" })
local Panel = Tab:Section({ Title = "Controles" })
Panel:Toggle({ Title = "Activar", Callback = function(value) print(value) end })
```

El executor necesita `loadstring` y `game:HttpGet`. Opcionales: `writefile`, `readfile`, `isfile`, `listfiles`, `delfile` (configs, notas, imágenes por URL), `getcustomasset` (logo e imágenes por URL; sin ella el logo sale como texto), `setclipboard` (copiar), `gethui`, `identifyexecutor`.

Solo puede haber una ventana. Crear otra destruye la interfaz anterior.

## CreateWindow

| Opción | Tipo | Por defecto | Efecto |
|---|---|---|---|
| Title | string | logo | Si se omite junto con Icon, arriba sale el logo |
| Author | string | Version o "v1.0" | Texto bajo el título |
| Version | string | | Se usa si no hay Author |
| Icon | string | | Icono del título y del botón flotante |
| Size | UDim2 (offset) | 600x390 | Tamaño base |
| MinSize | Vector2 | 500x320 | Mínimo al redimensionar |
| MaxSize | Vector2 | 720x460 | Máximo al redimensionar |
| Resizable | boolean | true | Muestra el ajustador de la esquina |
| ToggleKey | Enum.KeyCode | Insert | Abre y cierra |
| DeferOpen | boolean | false | No muestra la ventana hasta FinishInitialization |
| Systems | boolean | true | Agrega la sección Sistema Obscura |
| Background | ID, URL o icono | | Fondo de la ventana |
| ImageTransparency | 0 a 1 | 0.5 | Transparencia del fondo |
| BackgroundIcon | ID, URL o icono | | Icono grande de fondo |
| IconTransparency | 0 a 1 | 0.85 | Transparencia del icono de fondo |
| FloatBackground | ID, URL o icono | | Fondo del botón flotante |
| FloatTransparency | 0 a 1 | 0.2 | Transparencia de ese fondo |
| FloatImage | ID, URL o icono | logo | Icono del botón flotante |

## Iconos

Nombre de Lucide (`"house"`), de Solar (`"solar:nombre"`) o un `rbxassetid://`.

## Pestañas

```lua
local Tab = Window:Tab({ Title = "Nombre", Icon = "house", Locked = false, Hidden = false })
```

| Método | Efecto |
|---|---|
| Tab:Section({Title, Icon}) | Crea un panel |
| Tab:SubTab("Nombre") | Crea una subpestaña |
| Tab:Select() | La abre |
| Tab:SetTitle(texto) | Cambia el nombre |
| Tab:Lock() / Tab:Unlock() | Bloquea o desbloquea |
| Tab:IsVisible() | true si es la pestaña abierta |
| Tab:Destroy() | La elimina |

Los elementos se pueden crear en el panel, en la pestaña o en la subpestaña. Sin panel previo se crea uno sin título.

## Subpestañas

```lua
local General = Tab:SubTab("General")
local Panel = General:Section({ Title = "Opciones" })
Panel:Toggle({ Title = "Uno" })

local Otra = Tab:SubTab("Otra")
Otra:Button({ Title = "Dos" })
```

Si la pestaña ya tenía elementos antes del primer SubTab, quedan en una subpestaña llamada "Inicio".

## Secciones del menú lateral

```lua
local Side = Window:Section({ Title = "Grupo", Opened = true })
local Tab = Side:Tab({ Title = "Dentro" })
Window:Divider()
```

Métodos de Side: `Tab`, `Open`, `Close`, `Toggle`, `IsOpen`, `SetTitle`, `Destroy`.

## Section según dónde se llame

| Llamada | Resultado |
|---|---|
| Tab:Section o SubTab:Section | Panel nuevo |
| Panel:Section("Texto") | Encabezado dentro del panel |

## Opciones comunes

| Opción | Efecto |
|---|---|
| Title | Texto del elemento |
| Desc | Descripción |
| Icon | Icono a la izquierda |
| Flag | Clave para guardar el valor. Por defecto "Panel/Título" |
| Locked | Inicia bloqueado |

Code, Image, Gallery, Discord, MusicPlayer y Note no usan Icon. Image, Gallery, Discord y MusicPlayer tampoco usan Desc. Dos elementos con el mismo Flag se pisan al guardar.

Métodos comunes del objeto devuelto (no en Divider, Space ni Table): `SetTitle`, `SetDesc`, `SetVisible(bool)`, `Lock`, `Unlock`, `Highlight`, `Destroy`.

## Elementos

### Toggle
`Default` o `Value`, `Callback(bool)`, `Color`, `ColorCallback(Color3)`, `Key`.
Métodos: `Set(bool, silent)`, `Get()`.
Si inicia en true, Callback se ejecuta al crearlo.

### ToggleKeybind
Toggle con tecla. `Key` por defecto "G".

### Button
`Text` (por defecto "Run"), `Callback()`, `Key`, `Variant = "Primary"`, `Color`.

### ButtonKeybind
Button con tecla. `Key` por defecto "H".

### Copy
`Text` (string o función), `Notify = false` para no avisar, `Callback(ok)`.

### Code
`Code` o `Text`, `OnCopy()`. Método: `SetCode(texto)`.

### Slider
`Min`, `Max`, `Step`, `Default` o `Value`, `Suffix`, `Callback(n)` mientras cambia, `Released(n)` al soltar.
Métodos: `Set(n, silent)`, `Get()`, `SetMin(n)`, `SetMax(n)`.

### Input
`Default` o `Value`, `Placeholder`, `Numeric`, `Multiline` o `Type = "Textarea"`, `Height`, `Callback(texto)` al perder el foco.
Métodos: `Set(texto, silent)`, `Get()`.

### Keybind
`Value` o `Default`, `Callback(key)` al presionar la tecla, `OnChange(key)` al cambiarla, `CanChange = false`.
Métodos: `Set(key)`, `Get()`. Escape al asignar deja "Ninguna".

### Dropdown
`Values` (strings o tablas con Title), `Value` o `Default`, `Multi`, `AllowNone`, `Searchable` (automático con más de 8), `Placeholder`, `Callback(valor)`. Con Multi el valor es una tabla.
Métodos: `Set` / `Select(valor, silent)`, `Get()`, `Refresh(lista, mantener)`, `Open()`, `Close()`, `Toggle()`, `IsOpen()`.

### Colorpicker (o ColorPicker)
`Default`, `Value` o `Color`, `Callback(Color3)`.
Métodos: `Set` / `Update(Color3, silent)`, `Get()`.

### Paragraph
`Color`, `Align` ("Left", "Center", "Right"), `Buttons = {{Title, Callback}}`.

### Label
`Value`, `Color`. Métodos: `Set(v)`, `Get()`, `SetColor(Color3)`.

### Note
Acepta un string o `{Title, Text, Color}`. Método: `SetText(texto)`.

### Hero
Título grande. `Title`, `Desc`.

### Divider
`Panel:Divider()`

### Space
`Panel:Space(alto)`, 8 por defecto.

### Image
`Image` (ID, rbxassetid, URL o icono), `AspectRatio` (16/9), `Radius`.

### Gallery
`Items = {{Image, Title}}`, `Selected`, `TileSize` (80), `Radius`, `SelectedColor`, `Callback(indice, item)`.
Métodos: `Select(indice, silent)`, `Get()`.

### Discord
Acepta un string o `{Title, Link}` (`Url` es equivalente). Métodos: `SetLink(link)`, `GetLink()`.

### Group
Bloque plegable. `Title`, `Opened` (true). El objeto devuelto acepta elementos.

### MusicPlayer
Solo controla la interfaz. El audio lo pone tu script.
Opciones: `Title`, `Artist`, `Cover`, `Duration`, `Playing`, `Volume` (0 a 1), `Shuffle`, `Repeat` (nil, "all", "one"), `ShowVolume`.
Eventos: `OnPlay`, `OnPause`, `OnPrev`, `OnNext`, `OnShuffle(bool)`, `OnRepeat(modo)`, `OnSeek(segundos)`, `OnVolume(n)`.
Métodos: `SetPlaying(bool)`, `SetTrack({Title, Artist, Duration, Cover})`, `SetProgress(posicion, duracion)`, `SetVolume(n)`, `GetVolume()`, `SetShuffle(bool)`, `SetRepeat(modo)`, `IsPlaying()`.

### TrackList
`Tracks = {{Title, Artist}}`, `Current`, `MaxHeight` (232), `Callback(indice, track)`.
Métodos: `SetCurrent(indice, sonando)`, `SetPlaying(bool)`, `GetCurrent()`, `Refresh(lista)`.

### Table
`Rows` (strings), `Actions = {{Text, Callback(indice, nombre, tabla)}}` (Text puede ser función que recibe si la fila está seleccionada), `Callback(indice, nombre)`.
Métodos: `Select(i)`, `Selected()`, `Add(nombre, i)`, `Set(i, nombre)`, `Remove(i)`.

## Window

### Ventana

| Método | Efecto |
|---|---|
| Open() / Restore() | Abre |
| Close() / Minimize() | Minimiza al botón flotante |
| Toggle() | Alterna |
| ToggleMaximize() / ToggleFullscreen() | Maximiza o restaura |
| SetSize(UDim2) | Tamaño, dentro de MinSize y MaxSize |
| SetScale(porcentaje) | Escala |
| SetUIScale(factor) | Escala en factor, 1 = 100 |
| Center() | Centra |
| IsResizable(bool) | Activa o quita el ajustador |
| Destroy() | Elimina todo |
| SetTitle(texto) / SetAuthor(texto) | Textos de arriba |
| SetKey(key) / SetToggleKey(key) | Tecla del menú |
| SetBackgroundTransparency(n) | Transparencia de la ventana, 0 a 1 |

### Eventos

`OnOpen(fn)`, `OnClose(fn)`, `OnDestroy(fn)`.

### Selección

`SelectTab(tab o indice)`, `Select(indice, subindice)`. Los índices siguen el orden de creación; las pestañas de sistema van al final.

`FinishInitialization(tab)`: con DeferOpen, muestra la ventana ya construida.

### Avisos

```lua
local aviso = Window:Notify({ Title = "", Content = "", Type = "success", Duration = 4 })
```

`Type`: success, warning, error. Además: `Color`, `Icon`, `Image`, `Transparency`, `Callback` al tocarlo. `Duration = 0` no se cierra solo. Devuelve `{Close}`, o nada si los avisos están desactivados. `SetNotifications(bool)` los activa o desactiva.

### Diálogo

```lua
Window:Dialog({ Title = "", Content = "", Buttons = { { Title = "OK", Callback = function() end } } })
```

### Etiquetas y botones de la barra

`Tag({Title, Color})` devuelve un objeto con `SetTitle`, `SetColor`, `Set`, `Destroy`.

`CreateTopbarButton(nil, "icono", fn)`: agrega un botón arriba. El primer argumento se ignora.

`OpenInvite(link)`: abre la tarjeta de invitación de Discord.

### Pestañas ocultas

`SettingsTab()` crea y devuelve una pestaña oculta. `ThemesTab()` devuelve la misma. Abrir con `Window:SelectTab(...)`.

```lua
Window:CreateTopbarButton(nil, "settings", function() Window:SelectTab(Window:SettingsTab()) end)
```

### Imágenes y fondos

| Método | Efecto |
|---|---|
| SetBackground(src, transparencia) | Fondo de la ventana |
| SetImageTransparency(n) | Transparencia del fondo |
| SetBackgroundIcon(src, transparencia) | Icono grande de fondo |
| SetIconTransparency(n) | Transparencia de ese icono |
| SetFloatBackground(src, transparencia) | Fondo del botón flotante |
| SetFloatTransparency(n) | Transparencia de ese fondo |
| SetFloatImage(src) | Icono del botón flotante. Vacío vuelve al logo |

`src` es un ID numérico, `rbxassetid://`, URL directa a una imagen o nombre de icono. `""` quita la imagen. Las URL necesitan `writefile` y `getcustomasset`.

Paneles:

```lua
local Panel = Tab:Section({ Title = "Panel", Background = "ID", BackgroundTransparency = 0.6, BackgroundIcon = "star", IconTransparency = 0.8 })
Panel:SetBackground("ID", 0.6)
Panel:SetIcon("star", 0.8)
```

Avisos: `Window:Notify({ Title = "", Content = "", Background = "ID", ImageTransparency = 0.5 })`.

Las imágenes de la ventana y del botón se guardan con las configs.

### Configuraciones

`SaveConfig(nombre)` y `LoadConfig(nombre)` guardan y cargan los Flags en `Obscura_nombre.json`. `LockAll()` y `UnlockAll()` bloquean o desbloquean todos los elementos.

### Propiedades

`Flags`, `Tabs`, `Current`, `ThemeName`, `Maximized`, `Destroyed`.

### Sin efecto

`SetWatermark`, `SetFPS`, `SetClock`, `ToggleTransparency`, `SetTheme`, `SetAccent`, `SetRainbow`, `OnThemeChanged` y el elemento `Palette` existen por compatibilidad y no hacen nada.

## Library

| Miembro | Uso |
|---|---|
| CreateWindow(config) | Crea la ventana |
| Notify(opciones) | Aviso en la última ventana |
| LoadImageId(src, fn) | Convierte src en imagen y llama a fn(id) |
| Theme | Colores actuales |
| Themes / ThemeOrder | Solo Obscura |
| Fonts | Bold, Body, Medium |

## Sistema Obscura

Sección incluida al final del menú. Se quita con `Systems = false`.

| Pestaña | Subpestañas |
|---|---|
| Inicio | Resumen, Rendimiento, Sesión |
| Utilidades | Notas, Reloj, Avisos |
| Ajustes | Ventana, Apariencia, Configs |

"Cargar al iniciar" aplica la config 1 segundo después de crear la ventana. Los elementos creados más tarde no la reciben.

Los Flags que empiezan por `Obscura/Gestor/` no se guardan.
