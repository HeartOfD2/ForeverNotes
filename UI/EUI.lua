-- Shared file: the source is BeautifulSkins (Core/EUI.lua); change it there and sync, never here.
-- EllesmereUI adapter: the ONLY place besides Integration/EUIPages.lua that touches EllesmereUI. EllesmereUI is optional
-- (## OptionalDeps: it loads before this file when it is enabled). Without it this file does nothing; with it, it answers
-- ns.Env with EllesmereUI's accent, font, language and panel colour and reports live changes. Every access is guarded:
-- the calls used here are public but undocumented (V-N4), so each one may be missing in a newer EllesmereUI.
local _, ns = ...
local Env = ns.Env

local function EUI()
    return type(EllesmereUI) == "table" and EllesmereUI or nil
end

if not EUI() then return end

local liveAccent -- accent as passed by the accent callback (it can arrive before GetAccentColor changes)
local skinApi    -- facade from RegisterSkin, only when EllesmereUI's skin child is active

local signals = { accent = 0, looks = 0, skinRan = false } -- read by the status command when something looks wrong
ns.EUISignals = signals

function Env.HasEUI()
    return EUI() ~= nil
end

function Env.Accent()
    local E = EUI()
    if not E then return nil end
    if liveAccent then return liveAccent[1], liveAccent[2], liveAccent[3] end
    if type(E.GetAccentColor) == "function" then
        local ok, r, g, b = pcall(E.GetAccentColor)
        if ok and type(r) == "number" and type(g) == "number" and type(b) == "number" then return r, g, b end
    end
    return nil
end

function Env.FontPath()
    local E = EUI()
    local path, flag
    if E and type(E.GetFontPath) == "function" then
        local ok, p = pcall(E.GetFontPath)
        if ok and type(p) == "string" and p ~= "" then path = p end
    end
    if E and type(E.GetFontOutlineFlag) == "function" then
        local ok, f = pcall(E.GetFontOutlineFlag)
        if ok and type(f) == "string" then flag = f end
    end
    if not path and skinApi and type(skinApi.GetFont) == "function" then
        local ok, p, f = pcall(skinApi.GetFont)
        if ok and type(p) == "string" and p ~= "" then path, flag = p, f end
    end
    return path, flag
end

function Env.Locale()
    local E = EUI()
    local locale = E and E.LOCALE
    if type(locale) == "string" and locale ~= "" then return locale end
    return nil
end

function Env.PanelColor()
    if skinApi and type(skinApi.GetPanelColor) == "function" then
        local ok, r, g, b = pcall(skinApi.GetPanelColor)
        if ok and type(r) == "number" and type(g) == "number" and type(b) == "number" then return r, g, b end
    end
    return nil
end

function Env.Poll()
    liveAccent = nil
end

-- Centre of a frame as an offset from the screen's centre, in UIParent units (the form EllesmereUI stores).
local function CentreOf(frame)
    local l, r, t, b = frame:GetLeft(), frame:GetRight(), frame:GetTop(), frame:GetBottom()
    if not (l and r and t and b and ns.CanAccess(l) and ns.CanAccess(r) and ns.CanAccess(t) and ns.CanAccess(b)) then return nil end
    local ratio = frame:GetEffectiveScale() / UIParent:GetEffectiveScale()
    return (l + r) / 2 * ratio - UIParent:GetWidth() / 2, (t + b) / 2 * ratio - UIParent:GetHeight() / 2
end

-- Unlock Mode (EllesmereUI.lua, MakeUnlockElement). ownsPosition and noInitHook: EllesmereUI moves the frame only while the
-- user drags it and never places it by itself; loadPos answers where the frame is right now. Every closed door (no anchors,
-- no size links, no spec layouts) keeps EllesmereUI from becoming a second owner of a frame of another addon.
function Env.AddMovers(group, movers, session)
    local E = EUI()
    if not (E and type(E.RegisterUnlockElements) == "function" and type(E.MakeUnlockElement) == "function") then return false end
    local elements = {}
    for i, mover in ipairs(movers) do
        local ok, element = pcall(E.MakeUnlockElement, {
            key = mover.key, label = mover.label, group = group, order = 950 + i,
            getFrame = function() return mover.frame() end,
            getSize = function()
                local frame = mover.frame()
                local w, h = frame and frame:GetWidth() or 0, frame and frame:GetHeight() or 0
                return math.max(w, 100), math.max(h, 30)
            end,
            isHidden = function() return mover.frame() == nil or mover.hidden() end,
            savePos = function(_, point, _, x, y)
                if point == "CENTER" and type(x) == "number" and type(y) == "number" then mover.place(x, y) end
            end,
            loadPos = function()
                local frame = mover.frame()
                if not frame then return nil end
                local x, y = CentreOf(frame)
                return x and { point = "CENTER", relPoint = "CENTER", x = x, y = y } or nil
            end,
            clearPos = function() end,
            ownsPosition = true, noInitHook = true, noResize = true, noSpecLayout = true,
            noAnchorTarget = true, noAnchorTo = true, noSizeMatchTarget = true,
        })
        if ok and type(element) == "table" then elements[#elements + 1] = element end
    end
    if not pcall(E.RegisterUnlockElements, E, elements) then return false end
    if session and type(E.RegisterUnlockModeListener) == "function" then
        pcall(E.RegisterUnlockModeListener, E, ns.name .. group, function(active, action)
            session(active == true, action == "save")
        end)
    end
    return true
end

ns.OnReady(function()
    local E = EUI()
    if not E then return end
    if type(E.RegAccent) == "function" then
        pcall(E.RegAccent, { type = "callback", fn = function(r, g, b)
            signals.accent = signals.accent + 1
            if type(r) == "number" and type(g) == "number" and type(b) == "number" then liveAccent = { r, g, b } end
            Env.Changed()
        end })
    end
    -- Documented skin API; it runs only with the Blizzard skin child. Used as a signal and for the panel colour.
    if type(E.RegisterSkin) == "function" then
        pcall(E.RegisterSkin, ns.name, function(S)
            signals.skinRan = true
            if type(S) ~= "table" then return end
            skinApi = S
            if type(S.OnLooksChanged) == "function" then
                S.OnLooksChanged(function()
                    signals.looks = signals.looks + 1
                    liveAccent = nil
                    Env.Changed()
                end)
            end
            Env.Changed()
        end)
    end
end)
