local ReplicatedStorage = game:GetService("ReplicatedStorage")
local React = require(ReplicatedStorage.Packages.React)

local Menu = require(script.Parent.Components.Menu)
local e = React.createElement

local function RootUI()
	return e(Menu, {
		Text = "Hello, World!",
		Color = Color3.fromRGB(255, 0, 0),
	})
end

return RootUI
