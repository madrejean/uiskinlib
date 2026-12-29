---@class UIBox : UIBox
---@field skin UISkin
---@overload fun(...) : UIBox
local UIBox, super = HookSystem.hookScript(UIBox)

function UIBox:init(x, y, width, height, skin)
    super.super.init(self, x, y, width, height)

    skin = Kristal.callEvent(KRISTAL_EVENT.getUISkin, skin) or skin
    skin = skin or self:getWorldSkin()

    self.skin = UISkinLib.createUISkin(skin, self)
end

function UIBox:getBorder()
    if self.skin then return self.skin:getPadding()
    else return 0, 0 end
end

function UIBox:update()
    self.skin:update()

    super.update(self)
end

function UIBox:draw()
    self.skin:updateSize()
    self.skin:draw()

    super.super.draw(self)
end

function UIBox:getDebugOptions(context)
    context = super.getDebugOptions(self, context)

    if Kristal.DebugSystem then
        context:addMenuItem("Change skin", "Changes the UISkin of this UIBox.", function()
            Kristal.DebugSystem.window = DebugWindow(
                "Enter ID", "Enter the ID of the new UISkin.", "input",
                function(text)
                    self.skin = UISkinLib.createUISkin(text, self) or self.skin
                end
            )

            Kristal.DebugSystem.window:setPosition(Input.getCurrentCursorPosition())
            Kristal.DebugSystem:addChild(Kristal.DebugSystem.window)
        end)
    end

    return context
end

return UIBox
