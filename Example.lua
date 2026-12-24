local Library=loadstring(game:HttpGet("https://raw.githubusercontent.com/obscuravs/Window/refs/heads/main/obscura.lua"))()

local Window=Library:CreateWindow({
    Author="v1.0",
    ToggleKey=Enum.KeyCode.Insert,
    DeferOpen=true,
})

local tag=Window:Tag({Title="Beta"})

local Main=Window:Tab({Title="Principal",Icon="house"})

local Switches=Main:SubTab("Interruptores")
local Basic=Switches:Section({Title="Básicos",Icon="toggle-right"})
Basic:Toggle({Title="Interruptor",Flag="toggle",Callback=function(v)print("toggle",v)end})
Basic:Toggle({Title="Con icono",Icon="star"})
Basic:Toggle({Title="Bloqueado",Locked=true})
local Advanced=Switches:Section({Title="Con extras",Icon="keyboard"})
Advanced:Toggle({Title="Con color",Color=Color3.fromRGB(255,255,255),ColorCallback=function(c)print(c)end})
Advanced:ToggleKeybind({Title="Con tecla",Key="G",Callback=function(v)print(v)end})

local Buttons=Main:SubTab("Botones")
local Actions=Buttons:Section({Title="Acciones",Icon="mouse-pointer-click"})
Actions:Button({Title="Normal",Text="Ejecutar",Callback=function()print("normal")end})
Actions:Button({Title="Principal",Text="Aceptar",Variant="Primary",Callback=function()print("principal")end})
Actions:ButtonKeybind({Title="Con tecla",Key="H",Callback=function()print("H")end})
Actions:Copy({Title="Copiar texto",Text="hola"})

local Values=Main:SubTab("Valores")
local Numbers=Values:Section({Title="Números y texto",Icon="sliders-horizontal"})
Numbers:Slider({Title="Velocidad",Min=16,Max=100,Default=16,Flag="speed",Callback=function(v)print(v)end})
Numbers:Slider({Title="Salto",Min=0,Max=10,Step=0.5,Default=5,Suffix=" m"})
Numbers:Input({Title="Nombre",Placeholder="texto",Callback=function(v)print(v)end})
Numbers:Input({Title="Texto largo",Multiline=true,Height=70})
Numbers:Keybind({Title="Tecla",Value="J",Callback=function()print("J")end})

local Selectors=Main:SubTab("Listas")
local Lists=Selectors:Section({Title="Selección",Icon="list"})
local list=Lists:Dropdown({Title="Una opción",Values={"Uno","Dos","Tres"},Value="Uno",Callback=function(v)print(v)end})
Lists:Dropdown({Title="Varias",Values={"A","B","C"},Multi=true,AllowNone=true})
Lists:Button({Title="Cambiar la lista",Text="Cambiar",Callback=function()list:Refresh({"Cuatro","Cinco"})end})
Lists:Colorpicker({Title="Color",Default=Color3.fromRGB(200,200,205),Callback=function(c)print(c)end})

local Side=Window:Section({Title="Contenido",Opened=true})

local Media=Side:Tab({Title="Medios",Icon="music"})

local Info=Media:SubTab("Información")
local Status=Info:Section({Title="Estado",Icon="info"})
Status:Label({Title="Estado",Value="Activo"})
Status:Discord({Title="Servidor",Link="https://discord.gg/TUCODIGO"})

local Pictures=Media:SubTab("Imágenes")
local Images=Pictures:Section({Title="Imágenes",Icon="image"})
Images:Image({Title="Imagen",Image="image",AspectRatio=16/9})
Images:Gallery({Title="Galería",Items={{Image="star",Title="Uno"},{Image="heart",Title="Dos"}},Callback=function(i)print(i)end})

local Music=Media:SubTab("Música")
local Player=Music:Section({Title="Reproductor",Icon="disc-3"})
local player=Player:MusicPlayer({Title="Canción",Artist="Artista",Duration=180,
    OnPlay=function()print("play")end,OnPause=function()print("pausa")end,
    OnSeek=function(s)print(s)end,OnVolume=function(v)print(v)end})
local Queue=Music:Section({Title="Cola",Icon="list-music"})
Queue:TrackList({Title="Lista",Tracks={{Title="Uno",Artist="A"},{Title="Dos",Artist="B"}},Callback=function(_,track)
    player:SetTrack({Title=track.Title,Artist=track.Artist,Duration=180})
    player:SetPlaying(true)
end})

local Data=Side:Tab({Title="Datos",Icon="table"})

local Tables=Data:SubTab("Tabla")
local Rows=Tables:Section({Title="Elementos",Icon="rows-3"})
local rows=Rows:Table({Rows={"Primero","Segundo"},Actions={{Text="Quitar",Callback=function(i,_,tbl)tbl:Remove(i)end}}})
Rows:Button({Title="Agregar fila",Text="Agregar",Callback=function()rows:Add("Nuevo")end})

local Codes=Data:SubTab("Código")
local Snippet=Codes:Section({Title="Script",Icon="code"})
Snippet:Code({Title="Ejemplo",Code='print("hola")'})

local Groups=Data:SubTab("Grupos")
local Folding=Groups:Section({Title="Plegables",Icon="folder"})
local first=Folding:Group({Title="Grupo abierto"})
first:Toggle({Title="Dentro del primero"})
local second=Folding:Group({Title="Grupo cerrado",Opened=false})
second:Slider({Title="Dentro del segundo",Min=0,Max=100})

local Interface=Side:Tab({Title="Interfaz",Icon="app-window"})

local Alerts=Interface:SubTab("Avisos")
local Notices=Alerts:Section({Title="Avisos y diálogos",Icon="bell"})
for _,kind in ipairs({"success","warning","error"})do
    Notices:Button({Title="Aviso "..kind,Text="Mostrar",Callback=function()
        Window:Notify({Title=kind,Content="Aviso de prueba",Type=kind})
    end})
end
Notices:Button({Title="Diálogo",Text="Abrir",Callback=function()
    Window:Dialog({Title="Confirmar",Content="¿Continuar?",Buttons={{Title="No"},{Title="Sí",Callback=function()print("sí")end}}})
end})
Notices:Button({Title="Cambiar etiqueta",Text="Cambiar",Callback=function()tag:SetTitle("Estable")end})

local Pics=Interface:SubTab("Fondos")
local Screen=Pics:Section({Title="Ventana",Icon="image",BackgroundIcon="image"})
Screen:Input({Title="Fondo",Placeholder="ID o URL",Callback=function(v)Window:SetBackground(v)end})
Screen:Slider({Title="Transparencia del fondo",Min=0,Max=95,Default=50,Suffix="%",Callback=function(v)Window:SetImageTransparency(v/100)end})
Screen:Input({Title="Icono de fondo",Placeholder="ID, URL o icono",Callback=function(v)Window:SetBackgroundIcon(v)end})
local Float=Pics:Section({Title="Botón flotante",Icon="circle"})
Float:Input({Title="Fondo",Placeholder="ID o URL",Callback=function(v)Window:SetFloatBackground(v)end})
Float:Input({Title="Icono",Placeholder="ID, URL o icono",Callback=function(v)Window:SetFloatImage(v)end})
local Card=Pics:Section({Title="Panel"})
Card:Input({Title="Fondo del panel",Placeholder="ID o URL",Callback=function(v)Card:SetBackground(v)end})
Card:Input({Title="Icono del panel",Placeholder="ID, URL o icono",Callback=function(v)Card:SetIcon(v)end})

Window:FinishInitialization(Main)
