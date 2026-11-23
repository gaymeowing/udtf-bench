local Players = game:GetService("Players") :: Players

local fluid = require("@src")

type Item = {
	name: string,
	price: number,
	icon: string,
	owned: boolean,
}

local function header(title: string, subtitle: () -> string)
	return fluid.create("Frame")({
		Name = "Header",
		Size = UDim2.new(1, 0, 0, 64),
		BackgroundColor3 = Color3.fromRGB(30, 30, 36),
		BorderSizePixel = 0,

		fluid.create("UIPadding")({
			PaddingLeft = UDim.new(0, 12),
			PaddingRight = UDim.new(0, 12),
			PaddingTop = UDim.new(0, 8),
			PaddingBottom = UDim.new(0, 8),
		}),

		fluid.create("UIListLayout")({
			FillDirection = Enum.FillDirection.Vertical,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 4),
		}),

		fluid.create("TextLabel")({
			Name = "Title",
			Text = title,
			Font = Enum.Font.GothamBold,
			TextSize = 20,
			TextColor3 = Color3.new(1, 1, 1),
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 24),
			TextXAlignment = Enum.TextXAlignment.Left,
			LayoutOrder = 1,
		}),

		fluid.create("TextLabel")({
			Name = "Subtitle",
			Text = subtitle,
			Font = Enum.Font.Gotham,
			TextSize = 14,
			TextColor3 = Color3.fromRGB(180, 180, 190),
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 18),
			TextXAlignment = Enum.TextXAlignment.Left,
			LayoutOrder = 2,
		}),
	})
end

local function button(text: () -> string, on_click: () -> (), primary: boolean)
	local hovered = fluid.source(false)
	local pressed = fluid.source(false)

	local background = fluid.derive(function()
		if pressed() then
			return Color3.fromRGB(70, 70, 90)
		elseif hovered() then
			return Color3.fromRGB(90, 90, 120)
		end
		return if primary then Color3.fromRGB(103, 80, 164) else Color3.fromRGB(50, 50, 60)
	end)

	return fluid.create("TextButton")({
		Name = "Button",
		Text = text,
		Font = Enum.Font.GothamMedium,
		TextSize = 16,
		TextColor3 = Color3.new(1, 1, 1),
		AutoButtonColor = false,
		BackgroundColor3 = background,
		Size = UDim2.new(0, 140, 0, 40),

		Activated = function()
			on_click()
		end,
		MouseEnter = function()
			hovered(true)
		end,
		MouseLeave = function()
			hovered(false)
			pressed(false)
		end,
		MouseButton1Down = function()
			pressed(true)
		end,
		MouseButton1Up = function()
			pressed(false)
		end,

		fluid.create("UICorner")({
			CornerRadius = UDim.new(0, 8),
		}),

		fluid.create("UIStroke")({
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			Color = Color3.fromRGB(255, 255, 255),
			Transparency = 0.8,
			Thickness = 1,

			fluid.create("UIGradient")({
				Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.new(0.6, 0.6, 0.6)),
				Rotation = 90,
			}),
		}),

		fluid.tags({ "button", if primary then "primary" else "secondary" }),
	})
end

local function item_card(item: Item, balance: fluid.Source<number>, owned: fluid.Source<{ [string]: true }>)
	local can_afford = fluid.derive(function()
		return balance() >= item.price
	end)

	return fluid.create("Frame")({
		Name = item.name,
		Size = UDim2.new(0, 160, 0, 220),
		BackgroundColor3 = Color3.fromRGB(40, 40, 48),

		fluid.create("UICorner")({
			CornerRadius = UDim.new(0, 12),
		}),

		fluid.create("UIListLayout")({
			FillDirection = Enum.FillDirection.Vertical,
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			Padding = UDim.new(0, 6),
		}),

		fluid.create("ImageLabel")({
			Name = "Icon",
			Image = item.icon,
			ScaleType = Enum.ScaleType.Fit,
			BackgroundTransparency = 1,
			Size = UDim2.new(1, -16, 0, 120),
		}),

		fluid.create("TextLabel")({
			Name = "ItemName",
			Text = item.name,
			Font = Enum.Font.GothamBold,
			TextSize = 16,
			TextColor3 = Color3.new(1, 1, 1),
			BackgroundTransparency = 1,
			Size = UDim2.new(1, -16, 0, 20),
			TextTruncate = Enum.TextTruncate.AtEnd,
		}),

		fluid.create("TextLabel")({
			Name = "Price",
			Text = function()
				return if owned()[item.name] then "Owned" else `{item.price} coins`
			end,
			TextColor3 = function()
				return if can_afford() then Color3.fromRGB(120, 220, 120) else Color3.fromRGB(220, 120, 120)
			end,
			Font = Enum.Font.Gotham,
			TextSize = 14,
			BackgroundTransparency = 1,
			Size = UDim2.new(1, -16, 0, 18),
		}),

		button(function()
			return if owned()[item.name] then "Equip" else "Buy"
		end, function()
			if not owned()[item.name] and can_afford() then
				balance(balance() - item.price)
				local next_owned = table.clone(owned())
				next_owned[item.name] = true
				owned(next_owned)
			end
		end, true),
	})
end

local function shop(items: fluid.Source<{ Item }>, balance: fluid.Source<number>)
	local owned = fluid.source({} :: { [string]: true })
	local search = fluid.source("")

	local filtered = fluid.derive(function()
		local query = string.lower(search())
		local result = {}
		for _, item in items() do
			if query == "" or string.find(string.lower(item.name), query, 1, true) then
				table.insert(result, item)
			end
		end
		return result
	end)

	local input = fluid.create("TextBox")({
		Name = "Search",
		PlaceholderText = "Search items",
		Text = "",
		ClearTextOnFocus = false,
		Font = Enum.Font.Gotham,
		TextSize = 14,
		TextColor3 = Color3.new(1, 1, 1),
		PlaceholderColor3 = Color3.fromRGB(140, 140, 150),
		BackgroundColor3 = Color3.fromRGB(25, 25, 30),
		Size = UDim2.new(1, 0, 0, 32),

		fluid.changed("Text", function(text)
			search(text)
		end),

		fluid.create("UICorner")({
			CornerRadius = UDim.new(0, 6),
		}),
	})

	return fluid.create("ScrollingFrame")({
		Name = "Shop",
		Size = UDim2.new(1, 0, 1, -64),
		Position = UDim2.new(0, 0, 0, 64),
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollBarThickness = 6,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		BackgroundTransparency = 1,

		input,

		fluid.create("UIGridLayout")({
			CellSize = UDim2.new(0, 160, 0, 220),
			CellPadding = UDim2.new(0, 8, 0, 8),
			SortOrder = Enum.SortOrder.Name,
		}),

		-- for_values returns () -> { Frame }, which fluid's child type doesn't accept because table indexers are invariant
		fluid.for_values(filtered, function(item)
			return item_card(item, balance, owned)
		end) :: any,
	})
end

local function settings_panel()
	local volume = fluid.source(0.5)
	local muted = fluid.source(false)
	local show_fps = fluid.source(true)

	local function toggle(label: string, value: fluid.Source<boolean>)
		return fluid.create("Frame")({
			Name = label,
			Size = UDim2.new(1, 0, 0, 36),
			BackgroundTransparency = 1,

			fluid.create("TextLabel")({
				Text = label,
				Font = Enum.Font.Gotham,
				TextSize = 14,
				TextColor3 = Color3.new(1, 1, 1),
				BackgroundTransparency = 1,
				Size = UDim2.new(1, -60, 1, 0),
				TextXAlignment = Enum.TextXAlignment.Left,
			}),

			fluid.create("TextButton")({
				Text = "",
				Size = UDim2.new(0, 48, 0, 24),
				Position = UDim2.new(1, -48, 0.5, -12),
				BackgroundColor3 = function()
					return if value() then Color3.fromRGB(103, 80, 164) else Color3.fromRGB(60, 60, 70)
				end,

				Activated = function()
					value(not value())
				end,

				fluid.create("UICorner")({
					CornerRadius = UDim.new(1, 0),
				}),

				fluid.create("Frame")({
					Size = UDim2.new(0, 20, 0, 20),
					Position = function()
						return if value() then UDim2.new(1, -22, 0.5, -10) else UDim2.new(0, 2, 0.5, -10)
					end,
					BackgroundColor3 = Color3.new(1, 1, 1),

					fluid.create("UICorner")({
						CornerRadius = UDim.new(1, 0),
					}),
				}),
			}),
		})
	end

	return fluid.create("CanvasGroup")({
		Name = "Settings",
		Size = UDim2.new(0, 320, 0, 260),
		Position = UDim2.fromScale(0.5, 0.5),
		AnchorPoint = Vector2.new(0.5, 0.5),
		GroupTransparency = 0,
		BackgroundColor3 = Color3.fromRGB(30, 30, 36),

		fluid.create("UICorner")({
			CornerRadius = UDim.new(0, 12),
		}),

		fluid.create("UIPadding")({
			PaddingLeft = UDim.new(0, 16),
			PaddingRight = UDim.new(0, 16),
			PaddingTop = UDim.new(0, 16),
			PaddingBottom = UDim.new(0, 16),
		}),

		fluid.create("UIListLayout")({
			Padding = UDim.new(0, 8),
		}),

		toggle("Muted", muted),
		toggle("Show FPS", show_fps),

		fluid.create("TextLabel")({
			Text = function()
				return `Volume: {math.floor(volume() * 100)}%`
			end,
			Font = Enum.Font.Gotham,
			TextSize = 14,
			TextColor3 = Color3.new(1, 1, 1),
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 20),
		}),

		fluid.create("Sound")({
			Name = "Click",
			SoundId = "rbxassetid://0",
			Volume = function()
				return if muted() then 0 else volume()
			end,
			PlaybackSpeed = 1,
		}),
	})
end

local function hud(balance: fluid.Source<number>)
	local health = fluid.source(100)

	return fluid.create("Frame")({
		Name = "Hud",
		Size = UDim2.new(1, 0, 0, 48),
		Position = UDim2.new(0, 0, 1, -48),
		BackgroundTransparency = 1,

		fluid.create("UIListLayout")({
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, 12),
		}),

		fluid.create("Frame")({
			Name = "HealthBar",
			Size = UDim2.new(0, 200, 0, 16),
			BackgroundColor3 = Color3.fromRGB(40, 20, 20),

			fluid.create("Frame")({
				Name = "Fill",
				Size = function()
					return UDim2.new(health() / 100, 0, 1, 0)
				end,
				BackgroundColor3 = Color3.fromRGB(220, 60, 60),
			}),

			fluid.create("UICorner")({
				CornerRadius = UDim.new(0, 4),
			}),
		}),

		fluid.create("TextLabel")({
			Name = "Balance",
			Text = function()
				return `{balance()} coins`
			end,
			Font = Enum.Font.GothamBold,
			TextSize = 16,
			TextColor3 = Color3.fromRGB(255, 215, 0),
			BackgroundTransparency = 1,
			AutomaticSize = Enum.AutomaticSize.X,
			Size = UDim2.new(0, 0, 1, 0),
		}),

		fluid.create("ImageButton")({
			Name = "Settings",
			Image = "rbxassetid://0",
			Size = UDim2.new(0, 32, 0, 32),
			BackgroundTransparency = 1,
			Activated = function()
				health(math.max(health() - 10, 0))
			end,
		}),
	})
end

local function billboard(part: BasePart, name: string)
	return fluid.create("BillboardGui")({
		Name = "Nameplate",
		Adornee = part,
		Size = UDim2.new(0, 200, 0, 50),
		StudsOffset = Vector3.new(0, 3, 0),
		AlwaysOnTop = true,
		MaxDistance = 100,

		fluid.create("TextLabel")({
			Text = name,
			Font = Enum.Font.GothamBold,
			TextScaled = true,
			TextColor3 = Color3.new(1, 1, 1),
			TextStrokeTransparency = 0.5,
			BackgroundTransparency = 1,
			Size = UDim2.fromScale(1, 1),
		}),

		fluid.create("ProximityPrompt")({
			ActionText = "Talk",
			ObjectText = name,
			HoldDuration = 0.5,
			MaxActivationDistance = 12,
			KeyboardKeyCode = Enum.KeyCode.E,
		}),
	})
end

return function()
	local items = fluid.source({
		{ name = "Sword", price = 100, icon = "rbxassetid://1", owned = false },
		{ name = "Shield", price = 150, icon = "rbxassetid://2", owned = false },
		{ name = "Potion", price = 25, icon = "rbxassetid://3", owned = false },
	} :: { Item })
	local balance = fluid.source(500)

	local part = fluid.create("Part")({
		Name = "NPC",
		Anchored = true,
		CanCollide = false,
		Size = Vector3.new(2, 5, 2),
		Color = Color3.fromRGB(120, 120, 255),
		Material = Enum.Material.SmoothPlastic,
	})

	return fluid.root(function()
		return fluid.create("ScreenGui")({
			Name = "App",
			ResetOnSpawn = false,
			IgnoreGuiInset = true,
			ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
			Parent = Players.LocalPlayer:WaitForChild("PlayerGui"),

			header("Shop", function()
				return `Balance: {balance()}`
			end),
			shop(items, balance),
			settings_panel(),
			hud(balance),
			billboard(part, "Merchant"),
		})
	end)
end
