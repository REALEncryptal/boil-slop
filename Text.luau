--!strict
-- Slop Text: a scale-to-fit FredokaOne label with a dark outline on the glyphs.
--
-- The outline *is* this skin's version of gem's drop-shadow, so it's drawn by
-- default; pass `shadow = false` for a bare label. `shadowColor` recolors the
-- outline and `strokeThickness` resizes it. `foregroundOffset` is gem-specific
-- (it offsets a second shadow layer) and is ignored here.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local React = require(ReplicatedStorage.Packages.React)
local Boil = require(ReplicatedStorage.Shared.Boil)
local parts = require(script.Parent.parts)
local theme = require(script.Parent.theme)

return function(props: Boil.TextProps)
	local showStroke = props.shadow ~= false

	local children: { [string]: any } = {
		SizeCap = parts.textSizeCap(props.textSize),
	}

	if showStroke then
		children.TextStroke = React.createElement("UIStroke", {
			Color = props.shadowColor or Color3.fromRGB(0, 0, 0),
			Thickness = props.strokeThickness or theme.textStrokeThickness,
			BorderStrokePosition = Enum.BorderStrokePosition.Inner,
			ZIndex = 2,
		})
	end

	return React.createElement("TextLabel", {
		Size = props.size or UDim2.fromScale(1, 1),
		Position = props.position,
		AnchorPoint = props.anchorPoint,
		BackgroundTransparency = 1,
		Text = props.text,
		TextColor3 = props.color or theme.textColor,
		TextScaled = true,
		TextWrapped = true,
		FontFace = theme.font(props.weight),
		TextXAlignment = props.xAlignment or Enum.TextXAlignment.Center,
		TextYAlignment = props.yAlignment or Enum.TextYAlignment.Center,
		AutomaticSize = props.automaticSize,
		LayoutOrder = props.layoutOrder,
		ZIndex = props.zIndex,
	}, children)
end
