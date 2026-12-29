Registry.registerGlobal("UISkinLib", {}, true)

local lib = {}
UISkinLib = lib

function lib:init()
    UISkin = libRequire("uiskinlib", "scripts/globals/UISkin") ---@type UISkin
    UIImageSkin = libRequire("uiskinlib", "scripts/globals/UIImageSkin") ---@type UIImageSkin
end

function lib:onRegistered()
    self.skins = {} ---@type table<string, UISkin>

    local scripts_path = Kristal.getLibConfig("uiskinlib", "scripts_path")
    for _, path, skin in Registry.iterScripts(scripts_path) do
        assert(skin ~= nil, "\"" .. scripts_path .. "/" .. path .. ".lua\" does not return value")
        local id = type(skin) == "table" and skin.id or path
        self.skins[id] = skin
    end
end

---@return UISkin
function lib.createUISkin(id, box, ...)
    if lib.skins[id] then
        return lib.skins[id](box, ...)
    end
    local old = UIImageSkin.id
    UIImageSkin.id = id
    local skin = UIImageSkin(box, id, ...)
    UIImageSkin.id = old
    return skin
end

return lib
