local Players = game:GetService("Players") :: Players
local ReplicatedStorage = game:GetService("ReplicatedStorage") :: ReplicatedStorage

local fluid = require("@src")

local dark = fluid.style_sheet("Dark", ReplicatedStorage):tokens({
	Primary = Color3.fromRGB(208, 188, 255),
	PrimaryHover = Color3.fromRGB(193, 172, 241),
	PrimaryPressed = Color3.fromRGB(178, 156, 228),
	OnPrimary = Color3.fromRGB(56, 30, 114),
	Surface = Color3.fromRGB(20, 18, 24),
	SurfaceVariant = Color3.fromRGB(73, 69, 79),
	OnSurface = Color3.fromRGB(230, 225, 229),
	OnSurfaceVariant = Color3.fromRGB(202, 196, 208),
	Outline = Color3.fromRGB(147, 143, 153),
	Error = Color3.fromRGB(242, 184, 181),
	Success = Color3.fromRGB(150, 220, 150),
})

local light = fluid.style_sheet("Light", ReplicatedStorage):tokens({
	Primary = Color3.fromRGB(103, 80, 164),
	PrimaryHover = Color3.fromRGB(118, 98, 173),
	PrimaryPressed = Color3.fromRGB(88, 66, 150),
	OnPrimary = Color3.fromRGB(255, 255, 255),
	Surface = Color3.fromRGB(255, 251, 254),
	SurfaceVariant = Color3.fromRGB(231, 224, 236),
	OnSurface = Color3.fromRGB(28, 27, 31),
	OnSurfaceVariant = Color3.fromRGB(73, 69, 79),
	Outline = Color3.fromRGB(121, 116, 126),
	Error = Color3.fromRGB(179, 38, 30),
	Success = Color3.fromRGB(40, 140, 60),
})

local high_contrast = fluid.style_sheet("HighContrast", ReplicatedStorage):derive(dark):tokens({
	Outline = Color3.new(1, 1, 1),
	OnSurface = Color3.new(1, 1, 1),
	StrokeWidth = 2,
})

local typography = fluid.style_sheet("Typography", ReplicatedStorage)
	:tokens({
		Body = Font.fromEnum(Enum.Font.Gotham),
		Heading = Font.fromEnum(Enum.Font.GothamBold),
		Mono = Font.fromEnum(Enum.Font.Code),
		BodySize = 14,
		LabelSize = 12,
		TitleSize = 20,
		DisplaySize = 32,
	})
	:rule("TextLabel")({
		FontFace = "$Body",
		TextSize = "$BodySize",
		BackgroundTransparency = 1,
		TextXAlignment = Enum.TextXAlignment.Left,
	})
	:rule("TextLabel.title")({
		FontFace = "$Heading",
		TextSize = "$TitleSize",
	})
	:rule("TextLabel.display")({
		FontFace = "$Heading",
		TextSize = "$DisplaySize",
	})
	:rule("TextLabel.caption, TextLabel.label")({
		TextSize = "$LabelSize",
		TextTransparency = 0.3,
	})
	:rule("TextBox, TextLabel.code")({
		FontFace = "$Mono",
	})

local base = fluid.style_sheet("Main", ReplicatedStorage)
	:derive(dark)
	:derive(typography)
	:tokens({
		Radius = UDim.new(0, 8),
		RadiusLarge = UDim.new(0, 16),
		RadiusFull = UDim.new(1, 0),
		Spacing = UDim.new(0, 8),
		SpacingLarge = UDim.new(0, 16),
		Fade = TweenInfo.new(0.15),
		Slide = TweenInfo.new(0.25, Enum.EasingStyle.Quint),
	})
	:query("Wide")({
		MinSize = Vector2.new(800, 0),
	})
	:query("Narrow")({
		MaxSize = Vector2.new(500, 10000),
	})
	:query("Tall")({
		AspectRatioRange = NumberRange.new(0, 0.75),
	})

-- pseudo-instances are made from the base sheet, as the sheet can't refer to itself while it's being defined
local sheet = base
	:rule("Frame.surface")({
		BackgroundColor3 = "$Surface",
		BorderSizePixel = 0,
		base:pseudo("UICorner")({
			CornerRadius = "$RadiusLarge",
		}),
		base:pseudo("UIPadding")({
			PaddingLeft = "$SpacingLarge",
			PaddingRight = "$SpacingLarge",
			PaddingTop = "$SpacingLarge",
			PaddingBottom = "$SpacingLarge",
		}),
		base:pseudo("UIStroke")({
			Color = "$Outline",
			Thickness = 1,
			base:pseudo("UIGradient")({
				Rotation = 90,
				Transparency = NumberSequence.new(0, 0.5),
			}),
		}),
		_queries = {
			Narrow = {
				BackgroundTransparency = 0,
			},
		},
	})
	:rule("Frame.surface > Frame.row")({
		BackgroundTransparency = 1,
		AutomaticSize = Enum.AutomaticSize.Y,
		Size = UDim2.fromScale(1, 0),
		base:pseudo("UIListLayout")({
			FillDirection = Enum.FillDirection.Horizontal,
			Padding = "$Spacing",
			VerticalAlignment = Enum.VerticalAlignment.Center,
		}),
	})
	:rule("Frame.surface > Frame.column")({
		BackgroundTransparency = 1,
		AutomaticSize = Enum.AutomaticSize.Y,
		Size = UDim2.fromScale(1, 0),
		base:pseudo("UIListLayout")({
			FillDirection = Enum.FillDirection.Vertical,
			Padding = "$Spacing",
		}),
	})
	:rule("TextButton.primary")({
		BackgroundColor3 = "$Primary",
		TextColor3 = "$OnPrimary",
		AutoButtonColor = false,
		Size = UDim2.fromOffset(140, 40),
		_transitions = {
			_default = TweenInfo.new(0.1),
			BackgroundColor3 = "$Fade",
		},
		_queries = {
			Wide = { TextSize = 20 },
			PreferredInputTouch = { TextSize = 24, Size = UDim2.fromOffset(180, 56) },
			ViewportDisplaySizeSmall = { Size = UDim2.new(1, 0, 0, 48) },
		},
		base:pseudo("UICorner")({
			CornerRadius = "$Radius",
		}),
	})
	:rule("TextButton.primary:Hover")({
		BackgroundColor3 = "$PrimaryHover",
		_priority = 1,
	})
	:rule("TextButton.primary:Press")({
		BackgroundColor3 = "$PrimaryPressed",
		_priority = 2,
	})
	:rule("TextButton.secondary")({
		BackgroundColor3 = "$SurfaceVariant",
		TextColor3 = "$OnSurfaceVariant",
		AutoButtonColor = false,
		Size = UDim2.fromOffset(140, 40),
		base:pseudo("UICorner")({
			CornerRadius = "$Radius",
		}),
		base:pseudo("UIStroke")({
			Color = "$Outline",
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		}),
	})
	:rule("TextButton.secondary:Hover, TextButton.secondary:Press")({
		BackgroundTransparency = 0.2,
	})
	:rule("TextButton.danger")({
		BackgroundColor3 = "$Error",
		TextColor3 = "$OnPrimary",
	})
	:rule("ImageButton.icon")({
		BackgroundTransparency = 1,
		ImageColor3 = "$OnSurfaceVariant",
		Size = UDim2.fromOffset(32, 32),
		_transitions = {
			ImageColor3 = "$Fade",
		},
	})
	:rule("ImageButton.icon:Hover")({
		ImageColor3 = "$OnSurface",
	})
	:rule("TextBox.input")({
		BackgroundColor3 = "$SurfaceVariant",
		TextColor3 = "$OnSurface",
		PlaceholderColor3 = "$OnSurfaceVariant",
		ClearTextOnFocus = false,
		Size = UDim2.new(1, 0, 0, 36),
		base:pseudo("UICorner")({
			CornerRadius = "$Radius",
		}),
		base:pseudo("UIPadding")({
			PaddingLeft = "$Spacing",
			PaddingRight = "$Spacing",
		}),
	})
	:rule("ScrollingFrame.list")({
		BackgroundTransparency = 1,
		ScrollBarThickness = 4,
		ScrollBarImageColor3 = "$Outline",
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		CanvasSize = UDim2.new(),
		base:pseudo("UIListLayout")({
			Padding = "$Spacing",
			SortOrder = Enum.SortOrder.LayoutOrder,
		}),
	})
	:rule("ScrollingFrame.grid")({
		BackgroundTransparency = 1,
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		base:pseudo("UIGridLayout")({
			CellSize = UDim2.fromOffset(160, 220),
			CellPadding = UDim2.fromOffset(8, 8),
			base:pseudo("UIAspectRatioConstraint")({
				AspectRatio = 0.75,
			}),
		}),
		_queries = {
			Narrow = {
				ScrollBarThickness = 0,
			},
		},
	})
	:rule("ScrollingFrame.grid >> Frame.card")({
		BackgroundColor3 = "$SurfaceVariant",
		base:pseudo("UICorner")({
			CornerRadius = "$RadiusLarge",
		}),
	})
	:rule("#Header")({
		Size = UDim2.new(1, 0, 0, 64),
		BackgroundColor3 = "$Surface",
	})
	:rule("#Header > TextLabel.title")({
		TextColor3 = "$OnSurface",
	})
	:rule(".chip")({
		BackgroundColor3 = "$SurfaceVariant",
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.fromOffset(0, 28),
		base:pseudo("UICorner")({
			CornerRadius = "$RadiusFull",
		}),
	})
	:rule(".chip:Hover")({
		BackgroundColor3 = "$Outline",
	})
	:rule("@Wide Frame.sidebar")({
		Visible = true,
		Size = UDim2.new(0, 280, 1, 0),
	})
	:rule("@Narrow Frame.sidebar")({
		Visible = false,
	})
	:rule("ImageLabel.avatar")({
		BackgroundColor3 = "$SurfaceVariant",
		Size = UDim2.fromOffset(40, 40),
		base:pseudo("UICorner")({
			CornerRadius = "$RadiusFull",
		}),
		base:pseudo("UIStroke")({
			Color = "$Primary",
			Thickness = 2,
		}),
	})
	:rule("CanvasGroup.modal")({
		BackgroundColor3 = "$Surface",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		_transitions = {
			GroupTransparency = "$Slide",
			Position = "$Slide",
		},
		_queries = {
			ReducedMotionEnabledTrue = {
				_transitions = {
					_default = TweenInfo.new(0),
				},
			},
		},
	})
	:rule("TextLabel.status-success")({
		TextColor3 = "$Success",
	})
	:rule("TextLabel.status-error")({
		TextColor3 = "$Error",
	})

local function chip(text: string)
	return fluid.create("TextButton")({
		Text = text,
		sheet:tags({ "chip" }),
	})
end

local function card(title: string, price: number)
	return fluid.create("Frame")({
		Name = title,
		sheet:tags({ "card" }),

		fluid.create("ImageLabel")({
			Image = "rbxassetid://0",
			Size = UDim2.new(1, 0, 0, 120),
		}),
		fluid.create("TextLabel")({
			Text = title,
			typography:tags({ "title" }),
		}),
		fluid.create("TextLabel")({
			Text = `{price} coins`,
			sheet:tags({ "caption" }),
		}),
		fluid.create("TextButton")({
			Text = "Buy",
			sheet:tags({ "primary" }),
		}),
	})
end

local dark_mode = true

return function()
	return fluid.root(function()
		return fluid.create("ScreenGui")({
			Name = "Styled",
			Parent = Players.LocalPlayer:WaitForChild("PlayerGui"),
			sheet:link(),

			fluid.create("Frame")({
				Name = "Header",
				fluid.create("TextLabel")({
					Text = "Store",
					sheet:tags({ "title" }),
				}),
				fluid.create("ImageLabel")({
					Image = "rbxassetid://0",
					sheet:tags({ "avatar" }),
				}),
			}),

			fluid.create("Frame")({
				sheet:tags({ "surface" }),

				fluid.create("Frame")({
					sheet:tags({ "row" }),
					chip("All"),
					chip("Weapons"),
					chip("Armor"),
					chip("Potions"),
				}),

				fluid.create("ScrollingFrame")({
					sheet:tags({ "grid" }),
					card("Sword", 100),
					card("Shield", 150),
					card("Potion", 25),
				}),

				fluid.create("TextBox")({
					PlaceholderText = "Search",
					sheet:tags({ "input" }),
				}),

				fluid.create("TextButton")({
					Text = "Toggle theme",
					sheet:tags({ "secondary" }),
					Activated = function()
						if dark_mode then
							sheet:underive(dark):derive(light)
						else
							sheet:underive(light):derive(dark)
						end
						dark_mode = not dark_mode
					end,
				}),

				fluid.create("TextButton")({
					Text = "High contrast",
					sheet:tags({ "secondary" }),
					Activated = function()
						sheet:underive(dark):underive(light):derive(high_contrast)
					end,
				}),
			}),
		})
	end)
end
