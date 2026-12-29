---@class UIImageSkin : UISkin
---@field use_accurate_frame_speed boolean # Whether to replicate the way Deltarune animates its boxes (the more of them on screen, the faster they all animate). Defaults to true.
local UIImageSkin, super = Class("UISkin", "UIImageSkin")

function UIImageSkin:init(box, texture_path, ...)
    super.init(self, box, ...)

    local path = "ui/box/" .. (texture_path or self.id) .. "/"
    self.left         = Assets.getFramesOrTexture(path .. "left")
    self.right        = Assets.getFramesOrTexture(path .. "right")
    self.top          = Assets.getFramesOrTexture(path .. "top")
    self.bottom       = Assets.getFramesOrTexture(path .. "bottom")
    self.top_left     = Assets.getFramesOrTexture(path .. "top_left") or Assets.getFramesOrTexture(path .. "corner")
    self.top_right    = Assets.getFramesOrTexture(path .. "top_right")
    self.bottom_left  = Assets.getFramesOrTexture(path .. "bottom_left")
    self.bottom_right = Assets.getFramesOrTexture(path .. "bottom_right")
    self.fill         = Assets.getFramesOrTexture(path .. "fill")

    self.speed              = 10
    self.frame              = 0

    self.left_frame         = 1
    self.right_frame        = 1
    self.top_frame          = 1
    self.bottom_frame       = 1
    self.top_left_frame     = 1
    self.top_right_frame    = 1
    self.bottom_left_frame  = 1
    self.bottom_right_frame = 1
    self.fill_frame         = 1

    self.use_accurate_frame_speed = true
end

function UIImageSkin:getPaddingLeft()
    return self.left[self.left_frame]:getWidth() * 2
end

function UIImageSkin:getPaddingTop()
    return self.top[self.top_frame]:getHeight() * 2
end

function UIImageSkin:getPaddingRight()
    return ((self.right and self.right[self.right_frame]) or self.left[self.left_frame]):getWidth() * 2
end

function UIImageSkin:getPaddingBottom()
    return ((self.bottom and self.bottom[self.bottom_frame]) or self.top[self.top_frame]):getHeight() * 2
end

function UIImageSkin:getPadding()
    return self:getPaddingLeft(), self:getPaddingTop()
end

function UIImageSkin:update()
    super.update(self)

    if self:shouldAnimate() then
        if self.box.parent and self.use_accurate_frame_speed then
            self.box.parent.uibox_frame = (self.box.parent.uibox_frame or 0) + DTMULT
            self.frame = self.box.parent.uibox_frame
        else
            self.frame = self.frame + DTMULT
        end
    else
        self.frame = 0
    end

    self.left_frame         = math.floor(((self.frame / self.speed) % (self.left and #self.left or 1)) + 1)
    self.right_frame        = math.floor(((self.frame / self.speed) % ((self.right and #self.right) or (self.left and #self.left) or 1)) + 1)
    self.top_frame          = math.floor(((self.frame / self.speed) % (self.top and #self.top or 1)) + 1)
    self.bottom_frame       = math.floor(((self.frame / self.speed) % ((self.bottom and #self.bottom) or (self.top and #self.top) or 1)) + 1)
    self.top_left_frame     = math.floor(((self.frame / self.speed) % (self.top_left and #self.top_left or 1)) + 1)
    self.top_right_frame    = math.floor(((self.frame / self.speed) % ((self.top_right and #self.top_right) or (self.top_left and #self.top_left) or 1)) + 1)
    self.bottom_left_frame  = math.floor(((self.frame / self.speed) % ((self.bottom_left and #self.bottom_left) or (self.top_left and #self.top_left) or 1)) + 1)
    self.bottom_right_frame = math.floor(((self.frame / self.speed) % ((self.bottom_right and #self.bottom_right) or (self.top_left and #self.top_left) or 1)) + 1)
    self.fill_frame         = math.floor(((self.frame / self.speed) % (self.fill and #self.fill or 1)) + 1)
end

function UIImageSkin:drawLeft()
    Draw.draw(self.left[self.left_frame], -self:getPaddingLeft(), 0, 0, 2, self.height)
end

function UIImageSkin:drawRight()
    if self.right then
        Draw.draw(self.right[self.right_frame], self.width + self:getPaddingLeft() - self:getPaddingRight(), 0, 0, 2, self.height)
        return
    end

    Draw.draw(self.left[self.left_frame], self.width + self:getPaddingLeft(), 0, 0, -2, self.height)
end

function UIImageSkin:drawTop()
    Draw.draw(self.top[self.top_frame], 0, -self:getPaddingTop(), 0, self.width, 2)
end

function UIImageSkin:drawBottom()
    if self.bottom then
        Draw.draw(self.bottom[self.bottom_frame], 0, self.height + self:getPaddingTop() - self:getPaddingBottom(), 0, self.width, 2)
        return
    end

    Draw.draw(self.top[self.top_frame], 0, self.height + self:getPaddingTop(), 0, self.width, -2)
end

function UIImageSkin:drawTopLeft()
    Draw.draw(self.top_left[self.top_left_frame], -self:getPaddingLeft(), -self:getPaddingTop(), 0, 2, 2)
end

function UIImageSkin:drawTopRight()
    if self.top_right then
        Draw.draw(self.top_right[self.top_left_frame], self.width + self:getPaddingLeft() - self:getPaddingRight(), -self:getPaddingTop(), 0, 2, 2)
        return
    end

    Draw.draw(self.top_left[self.top_left_frame], self.width + self:getPaddingLeft(), -self:getPaddingTop(), 0, -2, 2)
end

function UIImageSkin:drawBottomLeft()
    if self.bottom_left then
        Draw.draw(self.bottom_left[self.bottom_left_frame], -self:getPaddingLeft(),
            self.height + self:getPaddingTop() - self:getPaddingBottom(), 0, 2, 2)
        return
    end

    Draw.draw(self.top_left[self.top_left_frame], -self:getPaddingLeft(), self.height + self:getPaddingTop(), 0, 2, -2)
end

function UIImageSkin:drawBottomRight()
    if self.bottom_right then
        Draw.draw(self.bottom_right[self.bottom_right_frame], self.width + self:getPaddingLeft() - self:getPaddingRight(), self.height + self:getPaddingTop() - self:getPaddingBottom(), 0, 2, 2)
        return
    end

    Draw.draw(self.top_left[self.top_left_frame], self.width + self:getPaddingLeft(), self.height + self:getPaddingTop(),
        0, -2, -2)
end

function UIImageSkin:drawFill()
    if self.fill then
        Draw.draw(self.fill[self.fill_frame], 0, 0, 0, self.width + self:getPaddingLeft() - self:getPaddingRight(), self.height)
        return
    end

    Draw.setColor(0, 0, 0, 1)
    love.graphics.rectangle("fill", 0, 0, self.width, self.height)
end

function UIImageSkin:draw()
    super.draw(self)
end

return UIImageSkin
