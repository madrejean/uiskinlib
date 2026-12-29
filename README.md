# UISkinLib

# <img width="4640" height="928" alt="" src="https://github.com/user-attachments/assets/664bf5d9-3796-408e-87e5-4c3cf01a4e48" />

A library for [Kristal](https://github.com/KristalTeam/Kristal/) that adds a new **UISkin** class, offering more control over how **UIBox** is drawn.
<br>
**UISkin** is more minimalistic, intended to be used for more customized drawing, but the library also adds a **UIImageSkin** class that draws itself the same way as **UIBox** is drawn in base Kristal.
## Getting Started

The **UISkin**s should be put in the `scripts/uiskins` folder. The path can also be configured in lib.json.

### Example skin `dark.lua`
```lua
local skin, super = Class(UIImageSkin, "dark")

function skin:init(box)
    super.init(self, box, "dark")
end

return skin
```
Yep, it's that simple. In fact, the library creates this automatically when a **UIBox** is trying to use a skin that doesn't have its own script. In this case, we create a skin that uses the textures from `assets/sprites/ui/box/dark` and looks the same as usual. Let's do some custom drawing though.
```lua
function skin:draw()
    local canvas = Draw.pushCanvas()
    super.draw(self)
    Draw.popCanvas()

    local r = MathUtils.rangeMap(math.sin(Kristal.getTime()), -1, 1, 0.0, 1)
    local g = MathUtils.rangeMap(math.sin(Kristal.getTime() + 1), -1, 1, 0.0, 1)
    local b = MathUtils.rangeMap(math.sin(Kristal.getTime() + 2), -1, 1, 0.0, 1)

    Draw.setColor(r, g, b, 1)

    Draw.drawCanvas(canvas)
end
```
Adding this function to our skin will make the box change its color over time.
<br><br>
The library also adds support for nine-patch boxes, meaning that you can add textures for all sides of the box (left, right, top, bottom, upper left, upper right, bottom left, bottom right and fill) and it will draw the box with them. You see that cool image in the very beginning of this readme? It uses that feature.
<br>
### Example skin `light.lua`
```lua
local skin, super = Class(UISkin, "light")

function skin:init(box)
    super.init(self, box)

    self.outline_color = { 1, 1, 1, 1 }
end

function skin:getPadding()
    return 24, 24
end

function skin:draw()
    Draw.setColor(self.outline_color)
    love.graphics.rectangle("fill", -24, -24, self.width + 24 * 2, self.height + 24 * 2)

    Draw.setColor(0, 0, 0, 1)
    love.graphics.rectangle("fill", -18, -18, self.width + 18 * 2, self.height + 18 * 2)
end

return skin
```
This draws a Light World box, but with just two rectangles, no textures involved. Cool, right?
