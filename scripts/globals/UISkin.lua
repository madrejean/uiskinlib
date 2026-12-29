---@class UISkin : Class
---@field width integer
---@field height integer
---@field box UIBox
---@overload fun(box: UIBox) : UISkin
local UISkin, super = Class(nil, "UISkin")

function UISkin:init(box)
    super.init(self)

    self.box = box

    self:updateSize()
end

function UISkin:updateSize()
    self.width = math.floor(self.box.width)
    self.height = math.floor(self.box.height)
end

function UISkin:update() end

---@return number x, number y
function UISkin:getPadding()
    return 0, 0
end

---@return boolean
function UISkin:shouldAnimate()
    return not Kristal.Config["simplifyVFX"]
end

function UISkin:drawLeft() end

function UISkin:drawRight() end

function UISkin:drawTop() end

function UISkin:drawBottom() end

function UISkin:drawTopLeft() end

function UISkin:drawTopRight() end

function UISkin:drawBottomLeft() end

function UISkin:drawBottomRight() end

function UISkin:drawFill() end

function UISkin:draw()
    local r, g, b, a = self.box:getDrawColor()

    self:drawLeft()
    Draw.setColor(r, g, b, a)
    self:drawRight()
    Draw.setColor(r, g, b, a)
    self:drawTop()
    Draw.setColor(r, g, b, a)
    self:drawBottom()
    Draw.setColor(r, g, b, a)
    self:drawTopLeft()
    Draw.setColor(r, g, b, a)
    self:drawTopRight()
    Draw.setColor(r, g, b, a)
    self:drawBottomLeft()
    Draw.setColor(r, g, b, a)
    self:drawBottomRight()
    Draw.setColor(r, g, b, a)
    self:drawFill()
    Draw.setColor(r, g, b, a)
end

return UISkin
