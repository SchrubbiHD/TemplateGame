local ReplicatedStorage = game:GetService("ReplicatedStorage")
local React = require(ReplicatedStorage.Packages.React)

local e = React.createElement

type MenuProps = {
	Text: string,
	Color: Color3,
}

local function Menu(props: MenuProps)
	local MainFrame = e("Frame", {
		Size = UDim2.fromScale(0.5, 0.5),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		BackgroundColor3 = props.Color,
	}, {
		CornerContraint = e("UICorner", {
			CornerRadius = UDim.new(0, 10),
		}),
	}, {
		Title = e("TextLabel", {
			Text = props.Text,
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			TextColor3 = Color3.fromRGB(255, 255, 255),
			TextScaled = true,
		}),
	})

	return MainFrame
end

return Menu
