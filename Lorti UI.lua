-- // Lorti UI
-- // Lorti - Adaptado para Vanilla 1.12.1 desde WotLK

-- Forzar compatibilidad con _G en Vanilla 1.12.1 si otros módulos lo requieren
local _G = getfenv(0)

-----------------------------
-- INIT
-----------------------------

LortiUI_Cfg = {}
local cfg = LortiUI_Cfg

-----------------------------
-- MODIFICACIONES DE INTERFAZ
-----------------------------

-- Ocultar elementos nativos de Vanilla en el Minimapa
if MinimapBorderTop then MinimapBorderTop:Hide() end
if MinimapZoomIn then MinimapZoomIn:Hide() end
if MinimapZoomOut then MinimapZoomOut:Hide() end
if MiniMapWorldMapButton then MiniMapWorldMapButton:Hide() end
if GameTimeFrame then 
    GameTimeFrame:Hide()
    GameTimeFrame:UnregisterAllEvents()
end

-- Soporte para zoom con la ruedita del mouse
Minimap:EnableMouseWheel(true)
Minimap:SetScript("OnMouseWheel", function()
    local c = Minimap:GetZoom()
    if(arg1 > 0 and c < 5) then
        Minimap:SetZoom(c + 1)
    elseif(arg1 < 0 and c > 0) then
        Minimap:SetZoom(c - 1)
    end
end)

Minimap:SetScript("OnMouseUp", function()
    if arg1 == "RightButton" then
        if GameTimeFrame then GameTimeFrame:Click() end
    elseif arg1 == "MiddleButton" then
        -- Corregido: Se removió el _G innecesario
        if MiniMapTrackingDropDown then ToggleDropDownMenu(1, nil, MiniMapTrackingDropDown, this) end
    else
        -- Corregido: Se removió el _G innecesario
        Minimap_OnClick(this)
    end
end)

-- Pintar marcos de Unidad y de Interfaz (Vanilla safe)
local ef = CreateFrame("Frame")
ef:RegisterEvent("ADDON_LOADED")
ef:SetScript("OnEvent", function()
    for i, v in pairs({
        PlayerFrameTexture,
        TargetFrameTexture,
        PetFrameTexture,
        PartyMemberFrame1Texture,
        PartyMemberFrame2Texture,
        PartyMemberFrame3Texture,
        PartyMemberFrame4Texture,
        PartyMemberFrame1PetFrameTexture,
        PartyMemberFrame2PetFrameTexture,
        PartyMemberFrame3PetFrameTexture,
        PartyMemberFrame4PetFrameTexture,
        TargetFrameToTTexture,
        MinimapBorder,
        MiniMapMailBorder,
        MiniMapBattlefieldBorder,
        CastingBarFrameBorder,
    }) do
        if v then v:SetVertexColor(.05, .05, .05) end
    end    
    ef:UnregisterEvent("ADDON_LOADED")
end)

-- Pintar barras de acción primarias
for i, v in pairs({
    BonusActionBarTexture0,
    BonusActionBarTexture1,
    MainMenuBarTexture0,
    MainMenuBarTexture1,
    MainMenuBarTexture2,
    MainMenuBarTexture3,
    MainMenuMaxLevelBar0,
    MainMenuMaxLevelBar1,
    MainMenuMaxLevelBar2,
    MainMenuMaxLevelBar3,
    MainMenuXPBarTexture0,
    MainMenuXPBarTexture1,
    MainMenuXPBarTexture2,
    MainMenuXPBarTexture3,
    ReputationWatchBarTexture0,
    ReputationWatchBarTexture1,
    ReputationWatchBarTexture2,
    ReputationWatchBarTexture3,
}) do
    if v then v:SetVertexColor(.2, .2, .2) end
end 

-- Pintar los grifos/leones de los extremos
for i, v in pairs({
    MainMenuBarLeftEndCap,
    MainMenuBarRightEndCap,  
}) do
    if v then v:SetVertexColor(.35, .35, .35) end
end 

-----------------------------
-- CONFIGURACIÓN DE TEXTURAS
-----------------------------

cfg.textures = {
    normal            = "Interface\\AddOns\\Lorti UI\\media\\gloss",
    flash             = "Interface\\AddOns\\Lorti UI\\media\\flash",
    hover             = "Interface\\AddOns\\Lorti UI\\media\\hover",
    pushed            = "Interface\\AddOns\\Lorti UI\\media\\pushed",
    checked           = "Interface\\AddOns\\Lorti UI\\media\\checked",
    equipped          = "Interface\\AddOns\\Lorti UI\\media\\gloss_grey",
    buttonback        = "Interface\\AddOns\\Lorti UI\\media\\button_background",
    buttonbackflat    = "Interface\\AddOns\\Lorti UI\\media\\button_background_flat",
    outer_shadow      = "Interface\\AddOns\\Lorti UI\\media\\outer_shadow",
}

cfg.background = {
    showbg            = true,
    showshadow        = true,
    useflatbackground = false,
    backgroundcolor   = { r = 0.3, g = 0.3, b = 0.3, a = 0.7},
    shadowcolor       = { r = 0, g = 0, b = 0, a = 0.9},
    classcolored      = false,
    inset             = 5, 
}

cfg.color = {
    normal            = { r = 0, g = 0, b = 0, a = 0.9},
    equipped          = { r = 0.3, g = 0.55, b = 0.1},
    classcolored      = false,
}

cfg.hotkeys = {
    show            = true,
    fontsize        = 12,
    pos1             = { a1 = "TOPRIGHT", x = 0, y = 0 }, 
    pos2             = { a1 = "TOPLEFT", x = 0, y = 0 }, 
}

cfg.macroname = {
    show            = false,
    fontsize        = 12,
    pos1             = { a1 = "BOTTOMLEFT", x = 0, y = 0 }, 
    pos2             = { a1 = "BOTTOMRIGHT", x = 0, y = 0 }, 
}

cfg.itemcount = {
    show            = true,
    fontsize        = 12,
    pos1             = { a1 = "BOTTOMRIGHT", x = 0, y = 0 }, 
}

cfg.cooldown = {
    spacing         = 0,
}

cfg.font = "Fonts\\FRIZQT__.TTF"