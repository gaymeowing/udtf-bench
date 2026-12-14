--!strict
-- utility type functions that mutate their argument in place, as user code tends to write them, applied to documented
-- props of 30 components, a documented settings tree of 12 sections, and a documented save schema of 300 fields
-- migrated through 40 versions

--- Called when the Button is activated by the user, with where the activation came from.
local function onButtonActivated(source: string): ()
end

--- Called with the new value when the value of the Button changes, and returns whether the change was accepted.
local function onButtonChanged(value: number): boolean
    return value >= 0
end

--- Called when the Slider is activated by the user, with where the activation came from.
local function onSliderActivated(source: string): ()
end

--- Called with the new value when the value of the Slider changes, and returns whether the change was accepted.
local function onSliderChanged(value: number): boolean
    return value >= 0
end

--- Called when the Toggle is activated by the user, with where the activation came from.
local function onToggleActivated(source: string): ()
end

--- Called with the new value when the value of the Toggle changes, and returns whether the change was accepted.
local function onToggleChanged(value: number): boolean
    return value >= 0
end

--- Called when the Dropdown is activated by the user, with where the activation came from.
local function onDropdownActivated(source: string): ()
end

--- Called with the new value when the value of the Dropdown changes, and returns whether the change was accepted.
local function onDropdownChanged(value: number): boolean
    return value >= 0
end

--- Called when the TextInput is activated by the user, with where the activation came from.
local function onTextInputActivated(source: string): ()
end

--- Called with the new value when the value of the TextInput changes, and returns whether the change was accepted.
local function onTextInputChanged(value: number): boolean
    return value >= 0
end

--- Called when the Modal is activated by the user, with where the activation came from.
local function onModalActivated(source: string): ()
end

--- Called with the new value when the value of the Modal changes, and returns whether the change was accepted.
local function onModalChanged(value: number): boolean
    return value >= 0
end

--- Called when the Tooltip is activated by the user, with where the activation came from.
local function onTooltipActivated(source: string): ()
end

--- Called with the new value when the value of the Tooltip changes, and returns whether the change was accepted.
local function onTooltipChanged(value: number): boolean
    return value >= 0
end

--- Called when the Tabs is activated by the user, with where the activation came from.
local function onTabsActivated(source: string): ()
end

--- Called with the new value when the value of the Tabs changes, and returns whether the change was accepted.
local function onTabsChanged(value: number): boolean
    return value >= 0
end

--- Called when the List is activated by the user, with where the activation came from.
local function onListActivated(source: string): ()
end

--- Called with the new value when the value of the List changes, and returns whether the change was accepted.
local function onListChanged(value: number): boolean
    return value >= 0
end

--- Called when the Card is activated by the user, with where the activation came from.
local function onCardActivated(source: string): ()
end

--- Called with the new value when the value of the Card changes, and returns whether the change was accepted.
local function onCardChanged(value: number): boolean
    return value >= 0
end

--- Called when the Avatar is activated by the user, with where the activation came from.
local function onAvatarActivated(source: string): ()
end

--- Called with the new value when the value of the Avatar changes, and returns whether the change was accepted.
local function onAvatarChanged(value: number): boolean
    return value >= 0
end

--- Called when the Badge is activated by the user, with where the activation came from.
local function onBadgeActivated(source: string): ()
end

--- Called with the new value when the value of the Badge changes, and returns whether the change was accepted.
local function onBadgeChanged(value: number): boolean
    return value >= 0
end

--- Called when the Checkbox is activated by the user, with where the activation came from.
local function onCheckboxActivated(source: string): ()
end

--- Called with the new value when the value of the Checkbox changes, and returns whether the change was accepted.
local function onCheckboxChanged(value: number): boolean
    return value >= 0
end

--- Called when the Radio is activated by the user, with where the activation came from.
local function onRadioActivated(source: string): ()
end

--- Called with the new value when the value of the Radio changes, and returns whether the change was accepted.
local function onRadioChanged(value: number): boolean
    return value >= 0
end

--- Called when the Select is activated by the user, with where the activation came from.
local function onSelectActivated(source: string): ()
end

--- Called with the new value when the value of the Select changes, and returns whether the change was accepted.
local function onSelectChanged(value: number): boolean
    return value >= 0
end

--- Called when the Spinner is activated by the user, with where the activation came from.
local function onSpinnerActivated(source: string): ()
end

--- Called with the new value when the value of the Spinner changes, and returns whether the change was accepted.
local function onSpinnerChanged(value: number): boolean
    return value >= 0
end

--- Called when the Progress is activated by the user, with where the activation came from.
local function onProgressActivated(source: string): ()
end

--- Called with the new value when the value of the Progress changes, and returns whether the change was accepted.
local function onProgressChanged(value: number): boolean
    return value >= 0
end

--- Called when the Dialog is activated by the user, with where the activation came from.
local function onDialogActivated(source: string): ()
end

--- Called with the new value when the value of the Dialog changes, and returns whether the change was accepted.
local function onDialogChanged(value: number): boolean
    return value >= 0
end

--- Called when the Drawer is activated by the user, with where the activation came from.
local function onDrawerActivated(source: string): ()
end

--- Called with the new value when the value of the Drawer changes, and returns whether the change was accepted.
local function onDrawerChanged(value: number): boolean
    return value >= 0
end

--- Called when the Menu is activated by the user, with where the activation came from.
local function onMenuActivated(source: string): ()
end

--- Called with the new value when the value of the Menu changes, and returns whether the change was accepted.
local function onMenuChanged(value: number): boolean
    return value >= 0
end

--- Called when the Popover is activated by the user, with where the activation came from.
local function onPopoverActivated(source: string): ()
end

--- Called with the new value when the value of the Popover changes, and returns whether the change was accepted.
local function onPopoverChanged(value: number): boolean
    return value >= 0
end

--- Called when the Table is activated by the user, with where the activation came from.
local function onTableActivated(source: string): ()
end

--- Called with the new value when the value of the Table changes, and returns whether the change was accepted.
local function onTableChanged(value: number): boolean
    return value >= 0
end

--- Called when the Tree is activated by the user, with where the activation came from.
local function onTreeActivated(source: string): ()
end

--- Called with the new value when the value of the Tree changes, and returns whether the change was accepted.
local function onTreeChanged(value: number): boolean
    return value >= 0
end

--- Called when the Toast is activated by the user, with where the activation came from.
local function onToastActivated(source: string): ()
end

--- Called with the new value when the value of the Toast changes, and returns whether the change was accepted.
local function onToastChanged(value: number): boolean
    return value >= 0
end

--- Called when the Stepper is activated by the user, with where the activation came from.
local function onStepperActivated(source: string): ()
end

--- Called with the new value when the value of the Stepper changes, and returns whether the change was accepted.
local function onStepperChanged(value: number): boolean
    return value >= 0
end

--- Called when the Rating is activated by the user, with where the activation came from.
local function onRatingActivated(source: string): ()
end

--- Called with the new value when the value of the Rating changes, and returns whether the change was accepted.
local function onRatingChanged(value: number): boolean
    return value >= 0
end

--- Called when the Chip is activated by the user, with where the activation came from.
local function onChipActivated(source: string): ()
end

--- Called with the new value when the value of the Chip changes, and returns whether the change was accepted.
local function onChipChanged(value: number): boolean
    return value >= 0
end

--- Called when the Divider is activated by the user, with where the activation came from.
local function onDividerActivated(source: string): ()
end

--- Called with the new value when the value of the Divider changes, and returns whether the change was accepted.
local function onDividerChanged(value: number): boolean
    return value >= 0
end

--- Called when the Accordion is activated by the user, with where the activation came from.
local function onAccordionActivated(source: string): ()
end

--- Called with the new value when the value of the Accordion changes, and returns whether the change was accepted.
local function onAccordionChanged(value: number): boolean
    return value >= 0
end

--- Called when the Carousel is activated by the user, with where the activation came from.
local function onCarouselActivated(source: string): ()
end

--- Called with the new value when the value of the Carousel changes, and returns whether the change was accepted.
local function onCarouselChanged(value: number): boolean
    return value >= 0
end

--- The properties a Button is created with.
type ButtonProps = {
    --- The text shown on the Button.
    text: string,
    --- Whether the Button can be interacted with.
    disabled: boolean?,
    --- How large the Button is drawn.
    size: "small" | "medium" | "large",
    --- The order the Button is laid out in.
    order: number?,
    --- Styling of the Button.
    style: {
        --- The background colour, as a hex string.
        background: string,
        --- The padding around the content, in pixels.
        padding: number,
        --- The corner radius, in pixels.
        radius: number?,
    },
    --- Called when the Button is activated.
    onActivated: typeof(onButtonActivated),
    --- Called when the value of the Button changes.
    onChanged: typeof(onButtonChanged)?,
    --- An identifier for tests to find the Button with.
    testId: string?,
}

--- The properties a Slider is created with.
type SliderProps = {
    --- The text shown on the Slider.
    text: string,
    --- Whether the Slider can be interacted with.
    disabled: boolean?,
    --- How large the Slider is drawn.
    size: "small" | "medium" | "large",
    --- The order the Slider is laid out in.
    order: number?,
    --- Styling of the Slider.
    style: {
        --- The background colour, as a hex string.
        background: string,
        --- The padding around the content, in pixels.
        padding: number,
        --- The corner radius, in pixels.
        radius: number?,
    },
    --- Called when the Slider is activated.
    onActivated: typeof(onSliderActivated),
    --- Called when the value of the Slider changes.
    onChanged: typeof(onSliderChanged)?,
    --- An identifier for tests to find the Slider with.
    testId: string?,
}

--- The properties a Toggle is created with.
type ToggleProps = {
    --- The text shown on the Toggle.
    text: string,
    --- Whether the Toggle can be interacted with.
    disabled: boolean?,
    --- How large the Toggle is drawn.
    size: "small" | "medium" | "large",
    --- The order the Toggle is laid out in.
    order: number?,
    --- Styling of the Toggle.
    style: {
        --- The background colour, as a hex string.
        background: string,
        --- The padding around the content, in pixels.
        padding: number,
        --- The corner radius, in pixels.
        radius: number?,
    },
    --- Called when the Toggle is activated.
    onActivated: typeof(onToggleActivated),
    --- Called when the value of the Toggle changes.
    onChanged: typeof(onToggleChanged)?,
    --- An identifier for tests to find the Toggle with.
    testId: string?,
}

--- The properties a Dropdown is created with.
type DropdownProps = {
    --- The text shown on the Dropdown.
    text: string,
    --- Whether the Dropdown can be interacted with.
    disabled: boolean?,
    --- How large the Dropdown is drawn.
    size: "small" | "medium" | "large",
    --- The order the Dropdown is laid out in.
    order: number?,
    --- Styling of the Dropdown.
    style: {
        --- The background colour, as a hex string.
        background: string,
        --- The padding around the content, in pixels.
        padding: number,
        --- The corner radius, in pixels.
        radius: number?,
    },
    --- Called when the Dropdown is activated.
    onActivated: typeof(onDropdownActivated),
    --- Called when the value of the Dropdown changes.
    onChanged: typeof(onDropdownChanged)?,
    --- An identifier for tests to find the Dropdown with.
    testId: string?,
}

--- The properties a TextInput is created with.
type TextInputProps = {
    --- The text shown on the TextInput.
    text: string,
    --- Whether the TextInput can be interacted with.
    disabled: boolean?,
    --- How large the TextInput is drawn.
    size: "small" | "medium" | "large",
    --- The order the TextInput is laid out in.
    order: number?,
    --- Styling of the TextInput.
    style: {
        --- The background colour, as a hex string.
        background: string,
        --- The padding around the content, in pixels.
        padding: number,
        --- The corner radius, in pixels.
        radius: number?,
    },
    --- Called when the TextInput is activated.
    onActivated: typeof(onTextInputActivated),
    --- Called when the value of the TextInput changes.
    onChanged: typeof(onTextInputChanged)?,
    --- An identifier for tests to find the TextInput with.
    testId: string?,
}

--- The properties a Modal is created with.
type ModalProps = {
    --- The text shown on the Modal.
    text: string,
    --- Whether the Modal can be interacted with.
    disabled: boolean?,
    --- How large the Modal is drawn.
    size: "small" | "medium" | "large",
    --- The order the Modal is laid out in.
    order: number?,
    --- Styling of the Modal.
    style: {
        --- The background colour, as a hex string.
        background: string,
        --- The padding around the content, in pixels.
        padding: number,
        --- The corner radius, in pixels.
        radius: number?,
    },
    --- Called when the Modal is activated.
    onActivated: typeof(onModalActivated),
    --- Called when the value of the Modal changes.
    onChanged: typeof(onModalChanged)?,
    --- An identifier for tests to find the Modal with.
    testId: string?,
}

--- The properties a Tooltip is created with.
type TooltipProps = {
    --- The text shown on the Tooltip.
    text: string,
    --- Whether the Tooltip can be interacted with.
    disabled: boolean?,
    --- How large the Tooltip is drawn.
    size: "small" | "medium" | "large",
    --- The order the Tooltip is laid out in.
    order: number?,
    --- Styling of the Tooltip.
    style: {
        --- The background colour, as a hex string.
        background: string,
        --- The padding around the content, in pixels.
        padding: number,
        --- The corner radius, in pixels.
        radius: number?,
    },
    --- Called when the Tooltip is activated.
    onActivated: typeof(onTooltipActivated),
    --- Called when the value of the Tooltip changes.
    onChanged: typeof(onTooltipChanged)?,
    --- An identifier for tests to find the Tooltip with.
    testId: string?,
}

--- The properties a Tabs is created with.
type TabsProps = {
    --- The text shown on the Tabs.
    text: string,
    --- Whether the Tabs can be interacted with.
    disabled: boolean?,
    --- How large the Tabs is drawn.
    size: "small" | "medium" | "large",
    --- The order the Tabs is laid out in.
    order: number?,
    --- Styling of the Tabs.
    style: {
        --- The background colour, as a hex string.
        background: string,
        --- The padding around the content, in pixels.
        padding: number,
        --- The corner radius, in pixels.
        radius: number?,
    },
    --- Called when the Tabs is activated.
    onActivated: typeof(onTabsActivated),
    --- Called when the value of the Tabs changes.
    onChanged: typeof(onTabsChanged)?,
    --- An identifier for tests to find the Tabs with.
    testId: string?,
}

--- The properties a List is created with.
type ListProps = {
    --- The text shown on the List.
    text: string,
    --- Whether the List can be interacted with.
    disabled: boolean?,
    --- How large the List is drawn.
    size: "small" | "medium" | "large",
    --- The order the List is laid out in.
    order: number?,
    --- Styling of the List.
    style: {
        --- The background colour, as a hex string.
        background: string,
        --- The padding around the content, in pixels.
        padding: number,
        --- The corner radius, in pixels.
        radius: number?,
    },
    --- Called when the List is activated.
    onActivated: typeof(onListActivated),
    --- Called when the value of the List changes.
    onChanged: typeof(onListChanged)?,
    --- An identifier for tests to find the List with.
    testId: string?,
}

--- The properties a Card is created with.
type CardProps = {
    --- The text shown on the Card.
    text: string,
    --- Whether the Card can be interacted with.
    disabled: boolean?,
    --- How large the Card is drawn.
    size: "small" | "medium" | "large",
    --- The order the Card is laid out in.
    order: number?,
    --- Styling of the Card.
    style: {
        --- The background colour, as a hex string.
        background: string,
        --- The padding around the content, in pixels.
        padding: number,
        --- The corner radius, in pixels.
        radius: number?,
    },
    --- Called when the Card is activated.
    onActivated: typeof(onCardActivated),
    --- Called when the value of the Card changes.
    onChanged: typeof(onCardChanged)?,
    --- An identifier for tests to find the Card with.
    testId: string?,
}

--- The properties a Avatar is created with.
type AvatarProps = {
    --- The text shown on the Avatar.
    text: string,
    --- Whether the Avatar can be interacted with.
    disabled: boolean?,
    --- How large the Avatar is drawn.
    size: "small" | "medium" | "large",
    --- The order the Avatar is laid out in.
    order: number?,
    --- Styling of the Avatar.
    style: {
        --- The background colour, as a hex string.
        background: string,
        --- The padding around the content, in pixels.
        padding: number,
        --- The corner radius, in pixels.
        radius: number?,
    },
    --- Called when the Avatar is activated.
    onActivated: typeof(onAvatarActivated),
    --- Called when the value of the Avatar changes.
    onChanged: typeof(onAvatarChanged)?,
    --- An identifier for tests to find the Avatar with.
    testId: string?,
}

--- The properties a Badge is created with.
type BadgeProps = {
    --- The text shown on the Badge.
    text: string,
    --- Whether the Badge can be interacted with.
    disabled: boolean?,
    --- How large the Badge is drawn.
    size: "small" | "medium" | "large",
    --- The order the Badge is laid out in.
    order: number?,
    --- Styling of the Badge.
    style: {
        --- The background colour, as a hex string.
        background: string,
        --- The padding around the content, in pixels.
        padding: number,
        --- The corner radius, in pixels.
        radius: number?,
    },
    --- Called when the Badge is activated.
    onActivated: typeof(onBadgeActivated),
    --- Called when the value of the Badge changes.
    onChanged: typeof(onBadgeChanged)?,
    --- An identifier for tests to find the Badge with.
    testId: string?,
}

--- The properties a Checkbox is created with.
type CheckboxProps = {
    --- The text shown on the Checkbox.
    text: string,
    --- Whether the Checkbox can be interacted with.
    disabled: boolean?,
    --- How large the Checkbox is drawn.
    size: "small" | "medium" | "large",
    --- The order the Checkbox is laid out in.
    order: number?,
    --- Styling of the Checkbox.
    style: {
        --- The background colour, as a hex string.
        background: string,
        --- The padding around the content, in pixels.
        padding: number,
        --- The corner radius, in pixels.
        radius: number?,
    },
    --- Called when the Checkbox is activated.
    onActivated: typeof(onCheckboxActivated),
    --- Called when the value of the Checkbox changes.
    onChanged: typeof(onCheckboxChanged)?,
    --- An identifier for tests to find the Checkbox with.
    testId: string?,
}

--- The properties a Radio is created with.
type RadioProps = {
    --- The text shown on the Radio.
    text: string,
    --- Whether the Radio can be interacted with.
    disabled: boolean?,
    --- How large the Radio is drawn.
    size: "small" | "medium" | "large",
    --- The order the Radio is laid out in.
    order: number?,
    --- Styling of the Radio.
    style: {
        --- The background colour, as a hex string.
        background: string,
        --- The padding around the content, in pixels.
        padding: number,
        --- The corner radius, in pixels.
        radius: number?,
    },
    --- Called when the Radio is activated.
    onActivated: typeof(onRadioActivated),
    --- Called when the value of the Radio changes.
    onChanged: typeof(onRadioChanged)?,
    --- An identifier for tests to find the Radio with.
    testId: string?,
}

--- The properties a Select is created with.
type SelectProps = {
    --- The text shown on the Select.
    text: string,
    --- Whether the Select can be interacted with.
    disabled: boolean?,
    --- How large the Select is drawn.
    size: "small" | "medium" | "large",
    --- The order the Select is laid out in.
    order: number?,
    --- Styling of the Select.
    style: {
        --- The background colour, as a hex string.
        background: string,
        --- The padding around the content, in pixels.
        padding: number,
        --- The corner radius, in pixels.
        radius: number?,
    },
    --- Called when the Select is activated.
    onActivated: typeof(onSelectActivated),
    --- Called when the value of the Select changes.
    onChanged: typeof(onSelectChanged)?,
    --- An identifier for tests to find the Select with.
    testId: string?,
}

--- The properties a Spinner is created with.
type SpinnerProps = {
    --- The text shown on the Spinner.
    text: string,
    --- Whether the Spinner can be interacted with.
    disabled: boolean?,
    --- How large the Spinner is drawn.
    size: "small" | "medium" | "large",
    --- The order the Spinner is laid out in.
    order: number?,
    --- Styling of the Spinner.
    style: {
        --- The background colour, as a hex string.
        background: string,
        --- The padding around the content, in pixels.
        padding: number,
        --- The corner radius, in pixels.
        radius: number?,
    },
    --- Called when the Spinner is activated.
    onActivated: typeof(onSpinnerActivated),
    --- Called when the value of the Spinner changes.
    onChanged: typeof(onSpinnerChanged)?,
    --- An identifier for tests to find the Spinner with.
    testId: string?,
}

--- The properties a Progress is created with.
type ProgressProps = {
    --- The text shown on the Progress.
    text: string,
    --- Whether the Progress can be interacted with.
    disabled: boolean?,
    --- How large the Progress is drawn.
    size: "small" | "medium" | "large",
    --- The order the Progress is laid out in.
    order: number?,
    --- Styling of the Progress.
    style: {
        --- The background colour, as a hex string.
        background: string,
        --- The padding around the content, in pixels.
        padding: number,
        --- The corner radius, in pixels.
        radius: number?,
    },
    --- Called when the Progress is activated.
    onActivated: typeof(onProgressActivated),
    --- Called when the value of the Progress changes.
    onChanged: typeof(onProgressChanged)?,
    --- An identifier for tests to find the Progress with.
    testId: string?,
}

--- The properties a Dialog is created with.
type DialogProps = {
    --- The text shown on the Dialog.
    text: string,
    --- Whether the Dialog can be interacted with.
    disabled: boolean?,
    --- How large the Dialog is drawn.
    size: "small" | "medium" | "large",
    --- The order the Dialog is laid out in.
    order: number?,
    --- Styling of the Dialog.
    style: {
        --- The background colour, as a hex string.
        background: string,
        --- The padding around the content, in pixels.
        padding: number,
        --- The corner radius, in pixels.
        radius: number?,
    },
    --- Called when the Dialog is activated.
    onActivated: typeof(onDialogActivated),
    --- Called when the value of the Dialog changes.
    onChanged: typeof(onDialogChanged)?,
    --- An identifier for tests to find the Dialog with.
    testId: string?,
}

--- The properties a Drawer is created with.
type DrawerProps = {
    --- The text shown on the Drawer.
    text: string,
    --- Whether the Drawer can be interacted with.
    disabled: boolean?,
    --- How large the Drawer is drawn.
    size: "small" | "medium" | "large",
    --- The order the Drawer is laid out in.
    order: number?,
    --- Styling of the Drawer.
    style: {
        --- The background colour, as a hex string.
        background: string,
        --- The padding around the content, in pixels.
        padding: number,
        --- The corner radius, in pixels.
        radius: number?,
    },
    --- Called when the Drawer is activated.
    onActivated: typeof(onDrawerActivated),
    --- Called when the value of the Drawer changes.
    onChanged: typeof(onDrawerChanged)?,
    --- An identifier for tests to find the Drawer with.
    testId: string?,
}

--- The properties a Menu is created with.
type MenuProps = {
    --- The text shown on the Menu.
    text: string,
    --- Whether the Menu can be interacted with.
    disabled: boolean?,
    --- How large the Menu is drawn.
    size: "small" | "medium" | "large",
    --- The order the Menu is laid out in.
    order: number?,
    --- Styling of the Menu.
    style: {
        --- The background colour, as a hex string.
        background: string,
        --- The padding around the content, in pixels.
        padding: number,
        --- The corner radius, in pixels.
        radius: number?,
    },
    --- Called when the Menu is activated.
    onActivated: typeof(onMenuActivated),
    --- Called when the value of the Menu changes.
    onChanged: typeof(onMenuChanged)?,
    --- An identifier for tests to find the Menu with.
    testId: string?,
}

--- The properties a Popover is created with.
type PopoverProps = {
    --- The text shown on the Popover.
    text: string,
    --- Whether the Popover can be interacted with.
    disabled: boolean?,
    --- How large the Popover is drawn.
    size: "small" | "medium" | "large",
    --- The order the Popover is laid out in.
    order: number?,
    --- Styling of the Popover.
    style: {
        --- The background colour, as a hex string.
        background: string,
        --- The padding around the content, in pixels.
        padding: number,
        --- The corner radius, in pixels.
        radius: number?,
    },
    --- Called when the Popover is activated.
    onActivated: typeof(onPopoverActivated),
    --- Called when the value of the Popover changes.
    onChanged: typeof(onPopoverChanged)?,
    --- An identifier for tests to find the Popover with.
    testId: string?,
}

--- The properties a Table is created with.
type TableProps = {
    --- The text shown on the Table.
    text: string,
    --- Whether the Table can be interacted with.
    disabled: boolean?,
    --- How large the Table is drawn.
    size: "small" | "medium" | "large",
    --- The order the Table is laid out in.
    order: number?,
    --- Styling of the Table.
    style: {
        --- The background colour, as a hex string.
        background: string,
        --- The padding around the content, in pixels.
        padding: number,
        --- The corner radius, in pixels.
        radius: number?,
    },
    --- Called when the Table is activated.
    onActivated: typeof(onTableActivated),
    --- Called when the value of the Table changes.
    onChanged: typeof(onTableChanged)?,
    --- An identifier for tests to find the Table with.
    testId: string?,
}

--- The properties a Tree is created with.
type TreeProps = {
    --- The text shown on the Tree.
    text: string,
    --- Whether the Tree can be interacted with.
    disabled: boolean?,
    --- How large the Tree is drawn.
    size: "small" | "medium" | "large",
    --- The order the Tree is laid out in.
    order: number?,
    --- Styling of the Tree.
    style: {
        --- The background colour, as a hex string.
        background: string,
        --- The padding around the content, in pixels.
        padding: number,
        --- The corner radius, in pixels.
        radius: number?,
    },
    --- Called when the Tree is activated.
    onActivated: typeof(onTreeActivated),
    --- Called when the value of the Tree changes.
    onChanged: typeof(onTreeChanged)?,
    --- An identifier for tests to find the Tree with.
    testId: string?,
}

--- The properties a Toast is created with.
type ToastProps = {
    --- The text shown on the Toast.
    text: string,
    --- Whether the Toast can be interacted with.
    disabled: boolean?,
    --- How large the Toast is drawn.
    size: "small" | "medium" | "large",
    --- The order the Toast is laid out in.
    order: number?,
    --- Styling of the Toast.
    style: {
        --- The background colour, as a hex string.
        background: string,
        --- The padding around the content, in pixels.
        padding: number,
        --- The corner radius, in pixels.
        radius: number?,
    },
    --- Called when the Toast is activated.
    onActivated: typeof(onToastActivated),
    --- Called when the value of the Toast changes.
    onChanged: typeof(onToastChanged)?,
    --- An identifier for tests to find the Toast with.
    testId: string?,
}

--- The properties a Stepper is created with.
type StepperProps = {
    --- The text shown on the Stepper.
    text: string,
    --- Whether the Stepper can be interacted with.
    disabled: boolean?,
    --- How large the Stepper is drawn.
    size: "small" | "medium" | "large",
    --- The order the Stepper is laid out in.
    order: number?,
    --- Styling of the Stepper.
    style: {
        --- The background colour, as a hex string.
        background: string,
        --- The padding around the content, in pixels.
        padding: number,
        --- The corner radius, in pixels.
        radius: number?,
    },
    --- Called when the Stepper is activated.
    onActivated: typeof(onStepperActivated),
    --- Called when the value of the Stepper changes.
    onChanged: typeof(onStepperChanged)?,
    --- An identifier for tests to find the Stepper with.
    testId: string?,
}

--- The properties a Rating is created with.
type RatingProps = {
    --- The text shown on the Rating.
    text: string,
    --- Whether the Rating can be interacted with.
    disabled: boolean?,
    --- How large the Rating is drawn.
    size: "small" | "medium" | "large",
    --- The order the Rating is laid out in.
    order: number?,
    --- Styling of the Rating.
    style: {
        --- The background colour, as a hex string.
        background: string,
        --- The padding around the content, in pixels.
        padding: number,
        --- The corner radius, in pixels.
        radius: number?,
    },
    --- Called when the Rating is activated.
    onActivated: typeof(onRatingActivated),
    --- Called when the value of the Rating changes.
    onChanged: typeof(onRatingChanged)?,
    --- An identifier for tests to find the Rating with.
    testId: string?,
}

--- The properties a Chip is created with.
type ChipProps = {
    --- The text shown on the Chip.
    text: string,
    --- Whether the Chip can be interacted with.
    disabled: boolean?,
    --- How large the Chip is drawn.
    size: "small" | "medium" | "large",
    --- The order the Chip is laid out in.
    order: number?,
    --- Styling of the Chip.
    style: {
        --- The background colour, as a hex string.
        background: string,
        --- The padding around the content, in pixels.
        padding: number,
        --- The corner radius, in pixels.
        radius: number?,
    },
    --- Called when the Chip is activated.
    onActivated: typeof(onChipActivated),
    --- Called when the value of the Chip changes.
    onChanged: typeof(onChipChanged)?,
    --- An identifier for tests to find the Chip with.
    testId: string?,
}

--- The properties a Divider is created with.
type DividerProps = {
    --- The text shown on the Divider.
    text: string,
    --- Whether the Divider can be interacted with.
    disabled: boolean?,
    --- How large the Divider is drawn.
    size: "small" | "medium" | "large",
    --- The order the Divider is laid out in.
    order: number?,
    --- Styling of the Divider.
    style: {
        --- The background colour, as a hex string.
        background: string,
        --- The padding around the content, in pixels.
        padding: number,
        --- The corner radius, in pixels.
        radius: number?,
    },
    --- Called when the Divider is activated.
    onActivated: typeof(onDividerActivated),
    --- Called when the value of the Divider changes.
    onChanged: typeof(onDividerChanged)?,
    --- An identifier for tests to find the Divider with.
    testId: string?,
}

--- The properties a Accordion is created with.
type AccordionProps = {
    --- The text shown on the Accordion.
    text: string,
    --- Whether the Accordion can be interacted with.
    disabled: boolean?,
    --- How large the Accordion is drawn.
    size: "small" | "medium" | "large",
    --- The order the Accordion is laid out in.
    order: number?,
    --- Styling of the Accordion.
    style: {
        --- The background colour, as a hex string.
        background: string,
        --- The padding around the content, in pixels.
        padding: number,
        --- The corner radius, in pixels.
        radius: number?,
    },
    --- Called when the Accordion is activated.
    onActivated: typeof(onAccordionActivated),
    --- Called when the value of the Accordion changes.
    onChanged: typeof(onAccordionChanged)?,
    --- An identifier for tests to find the Accordion with.
    testId: string?,
}

--- The properties a Carousel is created with.
type CarouselProps = {
    --- The text shown on the Carousel.
    text: string,
    --- Whether the Carousel can be interacted with.
    disabled: boolean?,
    --- How large the Carousel is drawn.
    size: "small" | "medium" | "large",
    --- The order the Carousel is laid out in.
    order: number?,
    --- Styling of the Carousel.
    style: {
        --- The background colour, as a hex string.
        background: string,
        --- The padding around the content, in pixels.
        padding: number,
        --- The corner radius, in pixels.
        radius: number?,
    },
    --- Called when the Carousel is activated.
    onActivated: typeof(onCarouselActivated),
    --- Called when the value of the Carousel changes.
    onChanged: typeof(onCarouselChanged)?,
    --- An identifier for tests to find the Carousel with.
    testId: string?,
}

--- Settings for audio.
type AudioSettings = {
    --- The enabled of the audio settings.
    enabled: boolean,
    --- The level of the audio settings.
    level: number,
    --- The label of the audio settings.
    label: string,
    --- The mode of the audio settings.
    mode: "off" | "low" | "high",
    --- The limit of the audio settings.
    limit: number?,
    --- The tag of the audio settings.
    tag: string?,
    --- The general audio settings.
    general: {
        --- The enabled of the general audio settings.
        enabled: boolean,
        --- The level of the general audio settings.
        level: number,
        --- The label of the general audio settings.
        label: string,
        --- The mode of the general audio settings.
        mode: "off" | "low" | "high",
        --- The limit of the general audio settings.
        limit: number?,
        --- The tag of the general audio settings.
        tag: string?,
    },
    --- The advanced audio settings.
    advanced: {
        --- The enabled of the advanced audio settings.
        enabled: boolean,
        --- The level of the advanced audio settings.
        level: number,
        --- The label of the advanced audio settings.
        label: string,
        --- The mode of the advanced audio settings.
        mode: "off" | "low" | "high",
        --- The limit of the advanced audio settings.
        limit: number?,
        --- The tag of the advanced audio settings.
        tag: string?,
    },
    --- The experimental audio settings.
    experimental: {
        --- The enabled of the experimental audio settings.
        enabled: boolean,
        --- The level of the experimental audio settings.
        level: number,
        --- The label of the experimental audio settings.
        label: string,
        --- The mode of the experimental audio settings.
        mode: "off" | "low" | "high",
        --- The limit of the experimental audio settings.
        limit: number?,
        --- The tag of the experimental audio settings.
        tag: string?,
    },
}

--- Settings for graphics.
type GraphicsSettings = {
    --- The enabled of the graphics settings.
    enabled: boolean,
    --- The level of the graphics settings.
    level: number,
    --- The label of the graphics settings.
    label: string,
    --- The mode of the graphics settings.
    mode: "off" | "low" | "high",
    --- The limit of the graphics settings.
    limit: number?,
    --- The tag of the graphics settings.
    tag: string?,
    --- The general graphics settings.
    general: {
        --- The enabled of the general graphics settings.
        enabled: boolean,
        --- The level of the general graphics settings.
        level: number,
        --- The label of the general graphics settings.
        label: string,
        --- The mode of the general graphics settings.
        mode: "off" | "low" | "high",
        --- The limit of the general graphics settings.
        limit: number?,
        --- The tag of the general graphics settings.
        tag: string?,
    },
    --- The advanced graphics settings.
    advanced: {
        --- The enabled of the advanced graphics settings.
        enabled: boolean,
        --- The level of the advanced graphics settings.
        level: number,
        --- The label of the advanced graphics settings.
        label: string,
        --- The mode of the advanced graphics settings.
        mode: "off" | "low" | "high",
        --- The limit of the advanced graphics settings.
        limit: number?,
        --- The tag of the advanced graphics settings.
        tag: string?,
    },
    --- The experimental graphics settings.
    experimental: {
        --- The enabled of the experimental graphics settings.
        enabled: boolean,
        --- The level of the experimental graphics settings.
        level: number,
        --- The label of the experimental graphics settings.
        label: string,
        --- The mode of the experimental graphics settings.
        mode: "off" | "low" | "high",
        --- The limit of the experimental graphics settings.
        limit: number?,
        --- The tag of the experimental graphics settings.
        tag: string?,
    },
}

--- Settings for controls.
type ControlsSettings = {
    --- The enabled of the controls settings.
    enabled: boolean,
    --- The level of the controls settings.
    level: number,
    --- The label of the controls settings.
    label: string,
    --- The mode of the controls settings.
    mode: "off" | "low" | "high",
    --- The limit of the controls settings.
    limit: number?,
    --- The tag of the controls settings.
    tag: string?,
    --- The general controls settings.
    general: {
        --- The enabled of the general controls settings.
        enabled: boolean,
        --- The level of the general controls settings.
        level: number,
        --- The label of the general controls settings.
        label: string,
        --- The mode of the general controls settings.
        mode: "off" | "low" | "high",
        --- The limit of the general controls settings.
        limit: number?,
        --- The tag of the general controls settings.
        tag: string?,
    },
    --- The advanced controls settings.
    advanced: {
        --- The enabled of the advanced controls settings.
        enabled: boolean,
        --- The level of the advanced controls settings.
        level: number,
        --- The label of the advanced controls settings.
        label: string,
        --- The mode of the advanced controls settings.
        mode: "off" | "low" | "high",
        --- The limit of the advanced controls settings.
        limit: number?,
        --- The tag of the advanced controls settings.
        tag: string?,
    },
    --- The experimental controls settings.
    experimental: {
        --- The enabled of the experimental controls settings.
        enabled: boolean,
        --- The level of the experimental controls settings.
        level: number,
        --- The label of the experimental controls settings.
        label: string,
        --- The mode of the experimental controls settings.
        mode: "off" | "low" | "high",
        --- The limit of the experimental controls settings.
        limit: number?,
        --- The tag of the experimental controls settings.
        tag: string?,
    },
}

--- Settings for network.
type NetworkSettings = {
    --- The enabled of the network settings.
    enabled: boolean,
    --- The level of the network settings.
    level: number,
    --- The label of the network settings.
    label: string,
    --- The mode of the network settings.
    mode: "off" | "low" | "high",
    --- The limit of the network settings.
    limit: number?,
    --- The tag of the network settings.
    tag: string?,
    --- The general network settings.
    general: {
        --- The enabled of the general network settings.
        enabled: boolean,
        --- The level of the general network settings.
        level: number,
        --- The label of the general network settings.
        label: string,
        --- The mode of the general network settings.
        mode: "off" | "low" | "high",
        --- The limit of the general network settings.
        limit: number?,
        --- The tag of the general network settings.
        tag: string?,
    },
    --- The advanced network settings.
    advanced: {
        --- The enabled of the advanced network settings.
        enabled: boolean,
        --- The level of the advanced network settings.
        level: number,
        --- The label of the advanced network settings.
        label: string,
        --- The mode of the advanced network settings.
        mode: "off" | "low" | "high",
        --- The limit of the advanced network settings.
        limit: number?,
        --- The tag of the advanced network settings.
        tag: string?,
    },
    --- The experimental network settings.
    experimental: {
        --- The enabled of the experimental network settings.
        enabled: boolean,
        --- The level of the experimental network settings.
        level: number,
        --- The label of the experimental network settings.
        label: string,
        --- The mode of the experimental network settings.
        mode: "off" | "low" | "high",
        --- The limit of the experimental network settings.
        limit: number?,
        --- The tag of the experimental network settings.
        tag: string?,
    },
}

--- Settings for interface.
type InterfaceSettings = {
    --- The enabled of the interface settings.
    enabled: boolean,
    --- The level of the interface settings.
    level: number,
    --- The label of the interface settings.
    label: string,
    --- The mode of the interface settings.
    mode: "off" | "low" | "high",
    --- The limit of the interface settings.
    limit: number?,
    --- The tag of the interface settings.
    tag: string?,
    --- The general interface settings.
    general: {
        --- The enabled of the general interface settings.
        enabled: boolean,
        --- The level of the general interface settings.
        level: number,
        --- The label of the general interface settings.
        label: string,
        --- The mode of the general interface settings.
        mode: "off" | "low" | "high",
        --- The limit of the general interface settings.
        limit: number?,
        --- The tag of the general interface settings.
        tag: string?,
    },
    --- The advanced interface settings.
    advanced: {
        --- The enabled of the advanced interface settings.
        enabled: boolean,
        --- The level of the advanced interface settings.
        level: number,
        --- The label of the advanced interface settings.
        label: string,
        --- The mode of the advanced interface settings.
        mode: "off" | "low" | "high",
        --- The limit of the advanced interface settings.
        limit: number?,
        --- The tag of the advanced interface settings.
        tag: string?,
    },
    --- The experimental interface settings.
    experimental: {
        --- The enabled of the experimental interface settings.
        enabled: boolean,
        --- The level of the experimental interface settings.
        level: number,
        --- The label of the experimental interface settings.
        label: string,
        --- The mode of the experimental interface settings.
        mode: "off" | "low" | "high",
        --- The limit of the experimental interface settings.
        limit: number?,
        --- The tag of the experimental interface settings.
        tag: string?,
    },
}

--- Settings for accessibility.
type AccessibilitySettings = {
    --- The enabled of the accessibility settings.
    enabled: boolean,
    --- The level of the accessibility settings.
    level: number,
    --- The label of the accessibility settings.
    label: string,
    --- The mode of the accessibility settings.
    mode: "off" | "low" | "high",
    --- The limit of the accessibility settings.
    limit: number?,
    --- The tag of the accessibility settings.
    tag: string?,
    --- The general accessibility settings.
    general: {
        --- The enabled of the general accessibility settings.
        enabled: boolean,
        --- The level of the general accessibility settings.
        level: number,
        --- The label of the general accessibility settings.
        label: string,
        --- The mode of the general accessibility settings.
        mode: "off" | "low" | "high",
        --- The limit of the general accessibility settings.
        limit: number?,
        --- The tag of the general accessibility settings.
        tag: string?,
    },
    --- The advanced accessibility settings.
    advanced: {
        --- The enabled of the advanced accessibility settings.
        enabled: boolean,
        --- The level of the advanced accessibility settings.
        level: number,
        --- The label of the advanced accessibility settings.
        label: string,
        --- The mode of the advanced accessibility settings.
        mode: "off" | "low" | "high",
        --- The limit of the advanced accessibility settings.
        limit: number?,
        --- The tag of the advanced accessibility settings.
        tag: string?,
    },
    --- The experimental accessibility settings.
    experimental: {
        --- The enabled of the experimental accessibility settings.
        enabled: boolean,
        --- The level of the experimental accessibility settings.
        level: number,
        --- The label of the experimental accessibility settings.
        label: string,
        --- The mode of the experimental accessibility settings.
        mode: "off" | "low" | "high",
        --- The limit of the experimental accessibility settings.
        limit: number?,
        --- The tag of the experimental accessibility settings.
        tag: string?,
    },
}

--- Settings for gameplay.
type GameplaySettings = {
    --- The enabled of the gameplay settings.
    enabled: boolean,
    --- The level of the gameplay settings.
    level: number,
    --- The label of the gameplay settings.
    label: string,
    --- The mode of the gameplay settings.
    mode: "off" | "low" | "high",
    --- The limit of the gameplay settings.
    limit: number?,
    --- The tag of the gameplay settings.
    tag: string?,
    --- The general gameplay settings.
    general: {
        --- The enabled of the general gameplay settings.
        enabled: boolean,
        --- The level of the general gameplay settings.
        level: number,
        --- The label of the general gameplay settings.
        label: string,
        --- The mode of the general gameplay settings.
        mode: "off" | "low" | "high",
        --- The limit of the general gameplay settings.
        limit: number?,
        --- The tag of the general gameplay settings.
        tag: string?,
    },
    --- The advanced gameplay settings.
    advanced: {
        --- The enabled of the advanced gameplay settings.
        enabled: boolean,
        --- The level of the advanced gameplay settings.
        level: number,
        --- The label of the advanced gameplay settings.
        label: string,
        --- The mode of the advanced gameplay settings.
        mode: "off" | "low" | "high",
        --- The limit of the advanced gameplay settings.
        limit: number?,
        --- The tag of the advanced gameplay settings.
        tag: string?,
    },
    --- The experimental gameplay settings.
    experimental: {
        --- The enabled of the experimental gameplay settings.
        enabled: boolean,
        --- The level of the experimental gameplay settings.
        level: number,
        --- The label of the experimental gameplay settings.
        label: string,
        --- The mode of the experimental gameplay settings.
        mode: "off" | "low" | "high",
        --- The limit of the experimental gameplay settings.
        limit: number?,
        --- The tag of the experimental gameplay settings.
        tag: string?,
    },
}

--- Settings for social.
type SocialSettings = {
    --- The enabled of the social settings.
    enabled: boolean,
    --- The level of the social settings.
    level: number,
    --- The label of the social settings.
    label: string,
    --- The mode of the social settings.
    mode: "off" | "low" | "high",
    --- The limit of the social settings.
    limit: number?,
    --- The tag of the social settings.
    tag: string?,
    --- The general social settings.
    general: {
        --- The enabled of the general social settings.
        enabled: boolean,
        --- The level of the general social settings.
        level: number,
        --- The label of the general social settings.
        label: string,
        --- The mode of the general social settings.
        mode: "off" | "low" | "high",
        --- The limit of the general social settings.
        limit: number?,
        --- The tag of the general social settings.
        tag: string?,
    },
    --- The advanced social settings.
    advanced: {
        --- The enabled of the advanced social settings.
        enabled: boolean,
        --- The level of the advanced social settings.
        level: number,
        --- The label of the advanced social settings.
        label: string,
        --- The mode of the advanced social settings.
        mode: "off" | "low" | "high",
        --- The limit of the advanced social settings.
        limit: number?,
        --- The tag of the advanced social settings.
        tag: string?,
    },
    --- The experimental social settings.
    experimental: {
        --- The enabled of the experimental social settings.
        enabled: boolean,
        --- The level of the experimental social settings.
        level: number,
        --- The label of the experimental social settings.
        label: string,
        --- The mode of the experimental social settings.
        mode: "off" | "low" | "high",
        --- The limit of the experimental social settings.
        limit: number?,
        --- The tag of the experimental social settings.
        tag: string?,
    },
}

--- Settings for privacy.
type PrivacySettings = {
    --- The enabled of the privacy settings.
    enabled: boolean,
    --- The level of the privacy settings.
    level: number,
    --- The label of the privacy settings.
    label: string,
    --- The mode of the privacy settings.
    mode: "off" | "low" | "high",
    --- The limit of the privacy settings.
    limit: number?,
    --- The tag of the privacy settings.
    tag: string?,
    --- The general privacy settings.
    general: {
        --- The enabled of the general privacy settings.
        enabled: boolean,
        --- The level of the general privacy settings.
        level: number,
        --- The label of the general privacy settings.
        label: string,
        --- The mode of the general privacy settings.
        mode: "off" | "low" | "high",
        --- The limit of the general privacy settings.
        limit: number?,
        --- The tag of the general privacy settings.
        tag: string?,
    },
    --- The advanced privacy settings.
    advanced: {
        --- The enabled of the advanced privacy settings.
        enabled: boolean,
        --- The level of the advanced privacy settings.
        level: number,
        --- The label of the advanced privacy settings.
        label: string,
        --- The mode of the advanced privacy settings.
        mode: "off" | "low" | "high",
        --- The limit of the advanced privacy settings.
        limit: number?,
        --- The tag of the advanced privacy settings.
        tag: string?,
    },
    --- The experimental privacy settings.
    experimental: {
        --- The enabled of the experimental privacy settings.
        enabled: boolean,
        --- The level of the experimental privacy settings.
        level: number,
        --- The label of the experimental privacy settings.
        label: string,
        --- The mode of the experimental privacy settings.
        mode: "off" | "low" | "high",
        --- The limit of the experimental privacy settings.
        limit: number?,
        --- The tag of the experimental privacy settings.
        tag: string?,
    },
}

--- Settings for notifications.
type NotificationsSettings = {
    --- The enabled of the notifications settings.
    enabled: boolean,
    --- The level of the notifications settings.
    level: number,
    --- The label of the notifications settings.
    label: string,
    --- The mode of the notifications settings.
    mode: "off" | "low" | "high",
    --- The limit of the notifications settings.
    limit: number?,
    --- The tag of the notifications settings.
    tag: string?,
    --- The general notifications settings.
    general: {
        --- The enabled of the general notifications settings.
        enabled: boolean,
        --- The level of the general notifications settings.
        level: number,
        --- The label of the general notifications settings.
        label: string,
        --- The mode of the general notifications settings.
        mode: "off" | "low" | "high",
        --- The limit of the general notifications settings.
        limit: number?,
        --- The tag of the general notifications settings.
        tag: string?,
    },
    --- The advanced notifications settings.
    advanced: {
        --- The enabled of the advanced notifications settings.
        enabled: boolean,
        --- The level of the advanced notifications settings.
        level: number,
        --- The label of the advanced notifications settings.
        label: string,
        --- The mode of the advanced notifications settings.
        mode: "off" | "low" | "high",
        --- The limit of the advanced notifications settings.
        limit: number?,
        --- The tag of the advanced notifications settings.
        tag: string?,
    },
    --- The experimental notifications settings.
    experimental: {
        --- The enabled of the experimental notifications settings.
        enabled: boolean,
        --- The level of the experimental notifications settings.
        level: number,
        --- The label of the experimental notifications settings.
        label: string,
        --- The mode of the experimental notifications settings.
        mode: "off" | "low" | "high",
        --- The limit of the experimental notifications settings.
        limit: number?,
        --- The tag of the experimental notifications settings.
        tag: string?,
    },
}

--- Settings for performance.
type PerformanceSettings = {
    --- The enabled of the performance settings.
    enabled: boolean,
    --- The level of the performance settings.
    level: number,
    --- The label of the performance settings.
    label: string,
    --- The mode of the performance settings.
    mode: "off" | "low" | "high",
    --- The limit of the performance settings.
    limit: number?,
    --- The tag of the performance settings.
    tag: string?,
    --- The general performance settings.
    general: {
        --- The enabled of the general performance settings.
        enabled: boolean,
        --- The level of the general performance settings.
        level: number,
        --- The label of the general performance settings.
        label: string,
        --- The mode of the general performance settings.
        mode: "off" | "low" | "high",
        --- The limit of the general performance settings.
        limit: number?,
        --- The tag of the general performance settings.
        tag: string?,
    },
    --- The advanced performance settings.
    advanced: {
        --- The enabled of the advanced performance settings.
        enabled: boolean,
        --- The level of the advanced performance settings.
        level: number,
        --- The label of the advanced performance settings.
        label: string,
        --- The mode of the advanced performance settings.
        mode: "off" | "low" | "high",
        --- The limit of the advanced performance settings.
        limit: number?,
        --- The tag of the advanced performance settings.
        tag: string?,
    },
    --- The experimental performance settings.
    experimental: {
        --- The enabled of the experimental performance settings.
        enabled: boolean,
        --- The level of the experimental performance settings.
        level: number,
        --- The label of the experimental performance settings.
        label: string,
        --- The mode of the experimental performance settings.
        mode: "off" | "low" | "high",
        --- The limit of the experimental performance settings.
        limit: number?,
        --- The tag of the experimental performance settings.
        tag: string?,
    },
}

--- Settings for debug.
type DebugSettings = {
    --- The enabled of the debug settings.
    enabled: boolean,
    --- The level of the debug settings.
    level: number,
    --- The label of the debug settings.
    label: string,
    --- The mode of the debug settings.
    mode: "off" | "low" | "high",
    --- The limit of the debug settings.
    limit: number?,
    --- The tag of the debug settings.
    tag: string?,
    --- The general debug settings.
    general: {
        --- The enabled of the general debug settings.
        enabled: boolean,
        --- The level of the general debug settings.
        level: number,
        --- The label of the general debug settings.
        label: string,
        --- The mode of the general debug settings.
        mode: "off" | "low" | "high",
        --- The limit of the general debug settings.
        limit: number?,
        --- The tag of the general debug settings.
        tag: string?,
    },
    --- The advanced debug settings.
    advanced: {
        --- The enabled of the advanced debug settings.
        enabled: boolean,
        --- The level of the advanced debug settings.
        level: number,
        --- The label of the advanced debug settings.
        label: string,
        --- The mode of the advanced debug settings.
        mode: "off" | "low" | "high",
        --- The limit of the advanced debug settings.
        limit: number?,
        --- The tag of the advanced debug settings.
        tag: string?,
    },
    --- The experimental debug settings.
    experimental: {
        --- The enabled of the experimental debug settings.
        enabled: boolean,
        --- The level of the experimental debug settings.
        level: number,
        --- The label of the experimental debug settings.
        label: string,
        --- The mode of the experimental debug settings.
        mode: "off" | "low" | "high",
        --- The limit of the experimental debug settings.
        limit: number?,
        --- The tag of the experimental debug settings.
        tag: string?,
    },
}

--- Every setting of the game.
type Settings = {
    --- Settings for audio.
    audio: AudioSettings,
    --- Settings for graphics.
    graphics: GraphicsSettings,
    --- Settings for controls.
    controls: ControlsSettings,
    --- Settings for network.
    network: NetworkSettings,
    --- Settings for interface.
    interface: InterfaceSettings,
    --- Settings for accessibility.
    accessibility: AccessibilitySettings,
    --- Settings for gameplay.
    gameplay: GameplaySettings,
    --- Settings for social.
    social: SocialSettings,
    --- Settings for privacy.
    privacy: PrivacySettings,
    --- Settings for notifications.
    notifications: NotificationsSettings,
    --- Settings for performance.
    performance: PerformanceSettings,
    --- Settings for debug.
    debug: DebugSettings,
}

-- makes every property optional
type function Partial(t: type): type
    for key, property in t:properties() do
        if property.read then
            t:setproperty(key, types.optional(property.read))
        end
    end
    return t
end

-- removes nil from every optional property
type function Required(t: type): type
    for key, property in t:properties() do
        local read = property.read
        if read and read:is("union") then
            local parts = {} :: { any }
            for _, component in read:components() do
                if not component:is("nil") then
                    table.insert(parts, component)
                end
            end
            t:setproperty(key, if #parts == 1 then parts[1] else types.unionof(table.unpack(parts)))
        end
    end
    return t
end

-- makes every property read only
type function Readonly(t: type): type
    for key, property in t:properties() do
        if property.read then
            t:setproperty(key, nil)
            t:setreadproperty(key, property.read)
        end
    end
    return t
end

type function keyList(keys: type): { type }
    return (if keys:is("union") then keys:components() else { keys }) :: { type }
end

-- removes the given keys
type function Omit(t: type, keys: type): type
    for _, key in keyList(keys) do
        t:setproperty(key, nil)
    end
    return t
end

-- keeps only the given keys
type function Pick(t: type, keys: type): type
    local keep = {}
    for _, key in keyList(keys) do
        keep[key:value()] = true
    end
    for key in t:properties() do
        if not keep[key:value()] then
            t:setproperty(key, nil)
        end
    end
    return t
end

-- makes every property optional, all the way down
type function DeepPartial(t: type): type
    local function visit(node: type)
        for key, property in node:properties() do
            local read = property.read
            if read then
                if read:is("table") then
                    visit(read)
                end
                node:setproperty(key, types.optional(read))
            end
        end
    end
    visit(t)
    return t
end

-- makes every property read only, all the way down
type function DeepReadonly(t: type): type
    local function visit(node: type)
        for key, property in node:properties() do
            local read = property.read
            if read then
                if read:is("table") then
                    visit(read)
                end
                node:setproperty(key, nil)
                node:setreadproperty(key, read)
            end
        end
    end
    visit(t)
    return t
end


-- merges a patch into a type all the way down: tables in the patch are merged into the tables they land on, nil removes a property,
-- anything else replaces the property, and an indexer in the patch replaces the indexer it lands on
type function DeepMerge(base: type, patch: type): type
    local function merge(target: type, changes: type)
        for key, property in changes:properties() do
            local change = property.read :: type
            local current = target:readproperty(key)
            if change:is("nil") then
                target:setproperty(key, nil)
            elseif current and current:is("table") and change:is("table") then
                merge(current, change)
            else
                target:setproperty(key, change)
            end
        end

        local indexer = changes:indexer()
        if indexer then
            target:setindexer(indexer.index, indexer.readresult)
        end
    end

    merge(base, patch)
    return base
end

--- The data saved for a player, as the first version of the game stored it.
type SaveV1 = {
    --- The player's profile.
    profile: {
        --- The identity part of the player's profile.
        identity: {
            --- The name of the player's identity profile.
            name: string,
            --- The displayName of the player's identity profile.
            displayName: string,
            --- The createdAt of the player's identity profile.
            createdAt: number,
            --- The lastLogin of the player's identity profile.
            lastLogin: number,
            --- The region of the player's identity profile.
            region: string,
            --- The language of the player's identity profile.
            language: string,
            --- The timezone of the player's identity profile.
            timezone: string,
        },
        --- The level part of the player's profile.
        level: {
            --- The level of the player's level profile.
            level: number,
            --- The experience of the player's level profile.
            experience: number,
            --- The prestige of the player's level profile.
            prestige: number,
            --- The rebirths of the player's level profile.
            rebirths: number,
            --- The multiplier of the player's level profile.
            multiplier: number,
            --- The boostUntil of the player's level profile.
            boostUntil: number,
            --- The cap of the player's level profile.
            cap: number,
        },
        --- The appearance part of the player's profile.
        appearance: {
            --- The skin of the player's appearance profile.
            skin: string,
            --- The hair of the player's appearance profile.
            hair: string,
            --- The outfit of the player's appearance profile.
            outfit: string,
            --- The accessory of the player's appearance profile.
            accessory: string,
            --- The aura of the player's appearance profile.
            aura: string,
            --- The nameColor of the player's appearance profile.
            nameColor: string,
            --- The title of the player's appearance profile.
            title: string,
        },
        --- The privacy part of the player's profile.
        privacy: {
            --- The showOnline of the player's privacy profile.
            showOnline: boolean,
            --- The showInventory of the player's privacy profile.
            showInventory: boolean,
            --- The allowInvites of the player's privacy profile.
            allowInvites: boolean,
            --- The allowTrades of the player's privacy profile.
            allowTrades: boolean,
            --- The allowVisits of the player's privacy profile.
            allowVisits: boolean,
            --- The allowMessages of the player's privacy profile.
            allowMessages: boolean,
        },
    },
    --- The player's currency.
    currency: {
        --- The wallet part of the player's currency.
        wallet: {
            --- The gold of the player's wallet currency.
            gold: number,
            --- The gems of the player's wallet currency.
            gems: number,
            --- The tickets of the player's wallet currency.
            tickets: number,
            --- The tokens of the player's wallet currency.
            tokens: number,
            --- The shards of the player's wallet currency.
            shards: number,
            --- The keys of the player's wallet currency.
            keys: { string },
            --- The coupons of the player's wallet currency.
            coupons: number,
        },
        --- The earned part of the player's currency.
        earned: {
            --- The goldTotal of the player's earned currency.
            goldTotal: number,
            --- The gemsTotal of the player's earned currency.
            gemsTotal: number,
            --- The ticketsTotal of the player's earned currency.
            ticketsTotal: number,
            --- The tokensTotal of the player's earned currency.
            tokensTotal: number,
            --- The shardsTotal of the player's earned currency.
            shardsTotal: number,
            --- The keysTotal of the player's earned currency.
            keysTotal: number,
        },
        --- The spent part of the player's currency.
        spent: {
            --- The goldSpent of the player's spent currency.
            goldSpent: number,
            --- The gemsSpent of the player's spent currency.
            gemsSpent: number,
            --- The ticketsSpent of the player's spent currency.
            ticketsSpent: number,
            --- The tokensSpent of the player's spent currency.
            tokensSpent: number,
            --- The shardsSpent of the player's spent currency.
            shardsSpent: number,
            --- The keysSpent of the player's spent currency.
            keysSpent: number,
        },
        --- The purchases part of the player's currency.
        purchases: {
            --- The receipts of the player's purchases currency.
            receipts: { string },
            --- The pending of the player's purchases currency.
            pending: { string },
            --- The refunded of the player's purchases currency.
            refunded: { string },
            --- The firstPurchaseAt of the player's purchases currency.
            firstPurchaseAt: number,
            --- The lastPurchaseAt of the player's purchases currency.
            lastPurchaseAt: number,
            --- The totalRobux of the player's purchases currency.
            totalRobux: number,
        },
    },
    --- The player's inventory.
    inventory: {
        --- The items part of the player's inventory.
        items: {
            --- The weapons of the player's items inventory.
            weapons: { string },
            --- The armor of the player's items inventory.
            armor: { string },
            --- The consumables of the player's items inventory.
            consumables: { string },
            --- The materials of the player's items inventory.
            materials: { string },
            --- The keys of the player's items inventory.
            keys: { string },
            --- The relics of the player's items inventory.
            relics: { string },
            --- The cosmetics of the player's items inventory.
            cosmetics: { string },
        },
        --- The equipped part of the player's inventory.
        equipped: {
            --- The weapon of the player's equipped inventory.
            weapon: string,
            --- The offhand of the player's equipped inventory.
            offhand: string,
            --- The helmet of the player's equipped inventory.
            helmet: string,
            --- The chest of the player's equipped inventory.
            chest: string,
            --- The legs of the player's equipped inventory.
            legs: string,
            --- The boots of the player's equipped inventory.
            boots: string,
            --- The trinket of the player's equipped inventory.
            trinket: string,
        },
        --- The limits part of the player's inventory.
        limits: {
            --- The capacity of the player's limits inventory.
            capacity: number,
            --- The stackSize of the player's limits inventory.
            stackSize: number,
            --- The bankCapacity of the player's limits inventory.
            bankCapacity: number,
            --- The vaultCapacity of the player's limits inventory.
            vaultCapacity: number,
            --- The upgrades of the player's limits inventory.
            upgrades: number,
            --- The expansions of the player's limits inventory.
            expansions: number,
        },
        --- The loadouts part of the player's inventory.
        loadouts: {
            --- The presets of the player's loadouts inventory.
            presets: { string },
            --- The selected of the player's loadouts inventory.
            selected: string,
            --- The slots of the player's loadouts inventory.
            slots: number,
            --- The favorites of the player's loadouts inventory.
            favorites: { string },
            --- The lastUsed of the player's loadouts inventory.
            lastUsed: number,
            --- The shared of the player's loadouts inventory.
            shared: { string },
        },
    },
    --- The player's progression.
    progression: {
        --- The story part of the player's progression.
        story: {
            --- The chapter of the player's story progression.
            chapter: number,
            --- The stage of the player's story progression.
            stage: number,
            --- The checkpoint of the player's story progression.
            checkpoint: string,
            --- The difficulty of the player's story progression.
            difficulty: string,
            --- The endingsSeen of the player's story progression.
            endingsSeen: { string },
            --- The cutscenesSeen of the player's story progression.
            cutscenesSeen: { string },
        },
        --- The quests part of the player's progression.
        quests: {
            --- The active of the player's quests progression.
            active: { string },
            --- The completed of the player's quests progression.
            completed: { string },
            --- The abandoned of the player's quests progression.
            abandoned: { string },
            --- The daily of the player's quests progression.
            daily: { string },
            --- The weekly of the player's quests progression.
            weekly: { string },
            --- The repeatable of the player's quests progression.
            repeatable: { string },
            --- The hidden of the player's quests progression.
            hidden: { string },
        },
        --- The achievements part of the player's progression.
        achievements: {
            --- The unlocked of the player's achievements progression.
            unlocked: { string },
            --- The points of the player's achievements progression.
            points: number,
            --- The showcased of the player's achievements progression.
            showcased: { string },
            --- The tracked of the player's achievements progression.
            tracked: { string },
            --- The progress of the player's achievements progression.
            progress: number,
            --- The secret of the player's achievements progression.
            secret: { string },
        },
        --- The mastery part of the player's progression.
        mastery: {
            --- The combat of the player's mastery progression.
            combat: number,
            --- The gathering of the player's mastery progression.
            gathering: number,
            --- The crafting of the player's mastery progression.
            crafting: number,
            --- The fishing of the player's mastery progression.
            fishing: number,
            --- The farming of the player's mastery progression.
            farming: number,
            --- The exploration of the player's mastery progression.
            exploration: number,
        },
    },
    --- The player's stats.
    stats: {
        --- The combat part of the player's stats.
        combat: {
            --- The kills of the player's combat stats.
            kills: number,
            --- The deaths of the player's combat stats.
            deaths: number,
            --- The assists of the player's combat stats.
            assists: number,
            --- The damageDealt of the player's combat stats.
            damageDealt: number,
            --- The damageTaken of the player's combat stats.
            damageTaken: number,
            --- The healing of the player's combat stats.
            healing: number,
            --- The headshots of the player's combat stats.
            headshots: number,
        },
        --- The matches part of the player's stats.
        matches: {
            --- The wins of the player's matches stats.
            wins: number,
            --- The losses of the player's matches stats.
            losses: number,
            --- The draws of the player's matches stats.
            draws: number,
            --- The streak of the player's matches stats.
            streak: number,
            --- The bestStreak of the player's matches stats.
            bestStreak: number,
            --- The mvps of the player's matches stats.
            mvps: number,
        },
        --- The time part of the player's stats.
        time: {
            --- The playtime of the player's time stats.
            playtime: number,
            --- The sessions of the player's time stats.
            sessions: number,
            --- The longestSession of the player's time stats.
            longestSession: number,
            --- The afkTime of the player's time stats.
            afkTime: number,
            --- The lastSessionLength of the player's time stats.
            lastSessionLength: number,
            --- The firstSession of the player's time stats.
            firstSession: number,
        },
        --- The economy part of the player's stats.
        economy: {
            --- The traded of the player's economy stats.
            traded: number,
            --- The sold of the player's economy stats.
            sold: number,
            --- The bought of the player's economy stats.
            bought: number,
            --- The crafted of the player's economy stats.
            crafted: number,
            --- The salvaged of the player's economy stats.
            salvaged: number,
            --- The gifted of the player's economy stats.
            gifted: number,
        },
    },
    --- The player's settings.
    settings: {
        --- The audio part of the player's settings.
        audio: {
            --- The master of the player's audio settings.
            master: number,
            --- The music of the player's audio settings.
            music: number,
            --- The sfx of the player's audio settings.
            sfx: number,
            --- The voice of the player's audio settings.
            voice: number,
            --- The ambient of the player's audio settings.
            ambient: number,
            --- The muted of the player's audio settings.
            muted: boolean,
            --- The spatial of the player's audio settings.
            spatial: boolean,
        },
        --- The graphics part of the player's settings.
        graphics: {
            --- The quality of the player's graphics settings.
            quality: number,
            --- The shadows of the player's graphics settings.
            shadows: number,
            --- The particles of the player's graphics settings.
            particles: number,
            --- The fieldOfView of the player's graphics settings.
            fieldOfView: number,
            --- The motionBlur of the player's graphics settings.
            motionBlur: boolean,
            --- The bloom of the player's graphics settings.
            bloom: boolean,
            --- The renderDistance of the player's graphics settings.
            renderDistance: number,
        },
        --- The controls part of the player's settings.
        controls: {
            --- The sensitivity of the player's controls settings.
            sensitivity: number,
            --- The invertY of the player's controls settings.
            invertY: boolean,
            --- The autoRun of the player's controls settings.
            autoRun: boolean,
            --- The toggleCrouch of the player's controls settings.
            toggleCrouch: boolean,
            --- The aimAssist of the player's controls settings.
            aimAssist: boolean,
            --- The vibration of the player's controls settings.
            vibration: boolean,
        },
        --- The interface part of the player's settings.
        interface: {
            --- The scale of the player's interface settings.
            scale: number,
            --- The minimap of the player's interface settings.
            minimap: boolean,
            --- The damageNumbers of the player's interface settings.
            damageNumbers: boolean,
            --- The chat of the player's interface settings.
            chat: boolean,
            --- The notifications of the player's interface settings.
            notifications: boolean,
            --- The theme of the player's interface settings.
            theme: string,
            --- The language of the player's interface settings.
            language: string,
        },
    },
    --- The player's social.
    social: {
        --- The friends part of the player's social.
        friends: {
            --- The list of the player's friends social.
            list: { string },
            --- The favorites of the player's friends social.
            favorites: { string },
            --- The requests of the player's friends social.
            requests: { string },
            --- The recent of the player's friends social.
            recent: { string },
            --- The limit of the player's friends social.
            limit: number,
            --- The visibility of the player's friends social.
            visibility: boolean,
        },
        --- The guild part of the player's social.
        guild: {
            --- The id of the player's guild social.
            id: string,
            --- The rank of the player's guild social.
            rank: string,
            --- The joinedAt of the player's guild social.
            joinedAt: number,
            --- The contribution of the player's guild social.
            contribution: number,
            --- The permissions of the player's guild social.
            permissions: { string },
            --- The lastActive of the player's guild social.
            lastActive: number,
        },
        --- The chat part of the player's social.
        chat: {
            --- The muted of the player's chat social.
            muted: boolean,
            --- The blocked of the player's chat social.
            blocked: { string },
            --- The filter of the player's chat social.
            filter: string,
            --- The channels of the player's chat social.
            channels: { string },
            --- The history of the player's chat social.
            history: { string },
            --- The reports of the player's chat social.
            reports: { string },
        },
        --- The party part of the player's social.
        party: {
            --- The id of the player's party social.
            id: string,
            --- The leader of the player's party social.
            leader: string,
            --- The members of the player's party social.
            members: { string },
            --- The invites of the player's party social.
            invites: { string },
            --- The autoJoin of the player's party social.
            autoJoin: boolean,
            --- The createdAt of the player's party social.
            createdAt: number,
        },
    },
    --- The player's flags.
    flags: {
        --- The tutorial part of the player's flags.
        tutorial: {
            --- The started of the player's tutorial flags.
            started: boolean,
            --- The finished of the player's tutorial flags.
            finished: boolean,
            --- The skipped of the player's tutorial flags.
            skipped: boolean,
            --- The step of the player's tutorial flags.
            step: number,
            --- The hintsSeen of the player's tutorial flags.
            hintsSeen: { string },
            --- The version of the player's tutorial flags.
            version: number,
        },
        --- The moderation part of the player's flags.
        moderation: {
            --- The bannedUntil of the player's moderation flags.
            bannedUntil: number,
            --- The warnings of the player's moderation flags.
            warnings: number,
            --- The muteUntil of the player's moderation flags.
            muteUntil: number,
            --- The flagged of the player's moderation flags.
            flagged: boolean,
            --- The appeals of the player's moderation flags.
            appeals: { string },
            --- The notes of the player's moderation flags.
            notes: { string },
        },
        --- The consent part of the player's flags.
        consent: {
            --- The analytics of the player's consent flags.
            analytics: boolean,
            --- The marketing of the player's consent flags.
            marketing: boolean,
            --- The trading of the player's consent flags.
            trading: boolean,
            --- The voiceChat of the player's consent flags.
            voiceChat: boolean,
            --- The ageVerified of the player's consent flags.
            ageVerified: boolean,
            --- The acceptedTerms of the player's consent flags.
            acceptedTerms: boolean,
        },
        --- The migration part of the player's flags.
        migration: {
            --- The source of the player's migration flags.
            source: string,
            --- The importedAt of the player's migration flags.
            importedAt: number,
            --- The conflicts of the player's migration flags.
            conflicts: { string },
            --- The verified of the player's migration flags.
            verified: boolean,
            --- The backupId of the player's migration flags.
            backupId: string,
            --- The attempts of the player's migration flags.
            attempts: number,
        },
    },
    --- The player's housing.
    housing: {
        --- The plot part of the player's housing.
        plot: {
            --- The id of the player's plot housing.
            id: string,
            --- The size of the player's plot housing.
            size: number,
            --- The biome of the player's plot housing.
            biome: string,
            --- The unlockedAt of the player's plot housing.
            unlockedAt: number,
            --- The visitors of the player's plot housing.
            visitors: number,
            --- The rating of the player's plot housing.
            rating: number,
            --- The locked of the player's plot housing.
            locked: boolean,
        },
        --- The furniture part of the player's housing.
        furniture: {
            --- The placed of the player's furniture housing.
            placed: { string },
            --- The stored of the player's furniture housing.
            stored: { string },
            --- The favorites of the player's furniture housing.
            favorites: { string },
            --- The themes of the player's furniture housing.
            themes: { string },
            --- The limit of the player's furniture housing.
            limit: number,
            --- The layout of the player's furniture housing.
            layout: string,
        },
        --- The upgrades part of the player's housing.
        upgrades: {
            --- The garden of the player's upgrades housing.
            garden: number,
            --- The workshop of the player's upgrades housing.
            workshop: number,
            --- The storage of the player's upgrades housing.
            storage: number,
            --- The portal of the player's upgrades housing.
            portal: number,
            --- The decor of the player's upgrades housing.
            decor: number,
            --- The lighting of the player's upgrades housing.
            lighting: number,
        },
        --- The guests part of the player's housing.
        guests: {
            --- The allowed of the player's guests housing.
            allowed: { string },
            --- The banned of the player's guests housing.
            banned: { string },
            --- The lastVisitor of the player's guests housing.
            lastVisitor: string,
            --- The visitCount of the player's guests housing.
            visitCount: number,
            --- The guestbook of the player's guests housing.
            guestbook: { string },
            --- The open of the player's guests housing.
            open: boolean,
        },
    },
    --- The player's pets.
    pets: {
        --- The owned part of the player's pets.
        owned: {
            --- The list of the player's owned pets.
            list: { string },
            --- The favorites of the player's owned pets.
            favorites: { string },
            --- The slots of the player's owned pets.
            slots: number,
            --- The hatched of the player's owned pets.
            hatched: number,
            --- The released of the player's owned pets.
            released: number,
            --- The fused of the player's owned pets.
            fused: number,
        },
        --- The active part of the player's pets.
        active: {
            --- The primary of the player's active pets.
            primary: string,
            --- The secondary of the player's active pets.
            secondary: string,
            --- The mount of the player's active pets.
            mount: string,
            --- The companion of the player's active pets.
            companion: string,
            --- The followDistance of the player's active pets.
            followDistance: number,
            --- The autoFeed of the player's active pets.
            autoFeed: boolean,
        },
        --- The care part of the player's pets.
        care: {
            --- The hunger of the player's care pets.
            hunger: number,
            --- The happiness of the player's care pets.
            happiness: number,
            --- The lastFed of the player's care pets.
            lastFed: number,
            --- The treats of the player's care pets.
            treats: number,
            --- The toys of the player's care pets.
            toys: { string },
            --- The evolutions of the player's care pets.
            evolutions: { string },
        },
        --- The breeding part of the player's pets.
        breeding: {
            --- The eggs of the player's breeding pets.
            eggs: { string },
            --- The incubating of the player's breeding pets.
            incubating: { string },
            --- The hatchAt of the player's breeding pets.
            hatchAt: number,
            --- The pairs of the player's breeding pets.
            pairs: { string },
            --- The cooldownUntil of the player's breeding pets.
            cooldownUntil: number,
            --- The generation of the player's breeding pets.
            generation: number,
        },
    },
    --- The player's crafting.
    crafting: {
        --- The recipes part of the player's crafting.
        recipes: {
            --- The known of the player's recipes crafting.
            known: { string },
            --- The favorites of the player's recipes crafting.
            favorites: { string },
            --- The discovered of the player's recipes crafting.
            discovered: { string },
            --- The mastered of the player's recipes crafting.
            mastered: { string },
            --- The queued of the player's recipes crafting.
            queued: { string },
            --- The failed of the player's recipes crafting.
            failed: { string },
        },
        --- The stations part of the player's crafting.
        stations: {
            --- The forge of the player's stations crafting.
            forge: number,
            --- The loom of the player's stations crafting.
            loom: number,
            --- The alchemy of the player's stations crafting.
            alchemy: number,
            --- The kitchen of the player's stations crafting.
            kitchen: number,
            --- The workbench of the player's stations crafting.
            workbench: number,
            --- The enchanting of the player's stations crafting.
            enchanting: number,
        },
        --- The queue part of the player's crafting.
        queue: {
            --- The slots of the player's queue crafting.
            slots: number,
            --- The jobs of the player's queue crafting.
            jobs: { string },
            --- The speedups of the player's queue crafting.
            speedups: number,
            --- The finishedAt of the player's queue crafting.
            finishedAt: number,
            --- The notify of the player's queue crafting.
            notify: boolean,
            --- The autoCollect of the player's queue crafting.
            autoCollect: boolean,
        },
        --- The materials part of the player's crafting.
        materials: {
            --- The ore of the player's materials crafting.
            ore: number,
            --- The wood of the player's materials crafting.
            wood: number,
            --- The cloth of the player's materials crafting.
            cloth: number,
            --- The herbs of the player's materials crafting.
            herbs: number,
            --- The gems of the player's materials crafting.
            gems: number,
            --- The essence of the player's materials crafting.
            essence: number,
        },
    },
    --- The player's events.
    events: {
        --- The current part of the player's events.
        current: {
            --- The id of the player's current events.
            id: string,
            --- The points of the player's current events.
            points: number,
            --- The tier of the player's current events.
            tier: string,
            --- The claimed of the player's current events.
            claimed: { string },
            --- The joinedAt of the player's current events.
            joinedAt: number,
            --- The team of the player's current events.
            team: string,
        },
        --- The history part of the player's events.
        history: {
            --- The participated of the player's history events.
            participated: { string },
            --- The bestTier of the player's history events.
            bestTier: number,
            --- The totalPoints of the player's history events.
            totalPoints: number,
            --- The rewards of the player's history events.
            rewards: { string },
            --- The missed of the player's history events.
            missed: number,
            --- The streak of the player's history events.
            streak: number,
        },
        --- The passes part of the player's events.
        passes: {
            --- The season of the player's passes events.
            season: string,
            --- The premium of the player's passes events.
            premium: boolean,
            --- The level of the player's passes events.
            level: number,
            --- The claimed of the player's passes events.
            claimed: { string },
            --- The boosts of the player's passes events.
            boosts: { string },
            --- The expiresAt of the player's passes events.
            expiresAt: number,
        },
        --- The leaderboards part of the player's events.
        leaderboards: {
            --- The rank of the player's leaderboards events.
            rank: string,
            --- The score of the player's leaderboards events.
            score: number,
            --- The region of the player's leaderboards events.
            region: string,
            --- The submittedAt of the player's leaderboards events.
            submittedAt: number,
            --- The hidden of the player's leaderboards events.
            hidden: { string },
            --- The disputes of the player's leaderboards events.
            disputes: { string },
        },
    },
}

--- Version 2 of the save, where inventory gains a seasonal part, currency.wallet.shards is dropped and profile.level gains bonusMultiplier.
type SaveV2 = DeepMerge<
    SaveV1,
    {
        inventory: { seasonal: { enabled: boolean, level: number, unlockedAt: number, tags: { string } } },
        currency: { wallet: { shards: nil } },
        profile: { level: { bonusMultiplier: number } },
    }
>

local function migrateV2(data: SaveV1): SaveV2
    return data :: any
end

--- Version 3 of the save, where social.friends gains bonusMultiplier, housing.guests gains version, currency gains a seasonal part and pets.breeding
--- gains weeklyTotal.
type SaveV3 = DeepMerge<
    SaveV2,
    {
        social: { friends: { bonusMultiplier: number } },
        housing: { guests: { version: number } },
        currency: { seasonal: { enabled: boolean, level: number, unlockedAt: number, tags: { string } } },
        pets: { breeding: { weeklyTotal: number } },
    }
>

local function migrateV3(data: SaveV2): SaveV3
    return data :: any
end

--- Version 4 of the save, where housing.furniture.themes is dropped and inventory.seasonal gains version.
type SaveV4 = DeepMerge<SaveV3, { housing: { furniture: { themes: nil } }, inventory: { seasonal: { version: number } } }>

local function migrateV4(data: SaveV3): SaveV4
    return data :: any
end

--- Version 5 of the save, where housing.furniture gains version and pets.active.primary is dropped.
type SaveV5 = DeepMerge<SaveV4, { housing: { furniture: { version: number } }, pets: { active: { primary: nil } } }>

local function migrateV5(data: SaveV4): SaveV5
    return data :: any
end

--- Version 6 of the save, where pets.active.followDistance records when it last changed.
type SaveV6 = DeepMerge<SaveV5, { pets: { active: { followDistance: { value: number, updatedAt: number } } } }>

local function migrateV6(data: SaveV5): SaveV6
    return data :: any
end

--- Version 7 of the save, where settings.controls gains seasonBest, events.history gains version and stats.economy.gifted is dropped.
type SaveV7 = DeepMerge<
    SaveV6,
    { settings: { controls: { seasonBest: number } }, events: { history: { version: number } }, stats: { economy: { gifted: nil } } }
>

local function migrateV7(data: SaveV6): SaveV7
    return data :: any
end

--- Version 8 of the save, where currency.seasonal.level records when it last changed and settings.graphics.fieldOfView records when it last changed.
type SaveV8 = DeepMerge<
    SaveV7,
    {
        currency: { seasonal: { level: { value: number, updatedAt: number } } },
        settings: { graphics: { fieldOfView: { value: number, updatedAt: number } } },
    }
>

local function migrateV8(data: SaveV7): SaveV8
    return data :: any
end

--- Version 9 of the save, where crafting.recipes.queued stores records instead of ids and settings gains a weekly part.
type SaveV9 = DeepMerge<
    SaveV8,
    {
        crafting: { recipes: { queued: { { id: string, count: number, acquiredAt: number } } } },
        settings: { weekly: { enabled: boolean, level: number, unlockedAt: number, tags: { string } } },
    }
>

local function migrateV9(data: SaveV8): SaveV9
    return data :: any
end

--- Version 10 of the save, where pets.breeding gains bonusMultiplier, stats gains a premium part, profile gains a creator part and stats gains a
--- legacy part.
type SaveV10 = DeepMerge<
    SaveV9,
    {
        pets: { breeding: { bonusMultiplier: number } },
        stats: {
            premium: { enabled: boolean, level: number, unlockedAt: number, tags: { string } },
            legacy: { enabled: boolean, level: number, unlockedAt: number, tags: { string } },
        },
        profile: { creator: { enabled: boolean, level: number, unlockedAt: number, tags: { string } } },
    }
>

local function migrateV10(data: SaveV9): SaveV10
    return data :: any
end

--- Version 11 of the save, where flags.consent gains version and currency.purchases gains weeklyTotal.
type SaveV11 = DeepMerge<SaveV10, { flags: { consent: { version: number } }, currency: { purchases: { weeklyTotal: number } } }>

local function migrateV11(data: SaveV10): SaveV11
    return data :: any
end

--- Version 12 of the save, where social.party gains seasonBest and flags.migration.conflicts stores records instead of ids.
type SaveV12 = DeepMerge<
    SaveV11,
    { social: { party: { seasonBest: number } }, flags: { migration: { conflicts: { { id: string, count: number, acquiredAt: number } } } } }
>

local function migrateV12(data: SaveV11): SaveV12
    return data :: any
end

--- Version 13 of the save, where social gains a beta part, settings.interface gains seasonBest and currency.earned gains weeklyTotal.
type SaveV13 = DeepMerge<
    SaveV12,
    {
        social: { beta: { enabled: boolean, level: number, unlockedAt: number, tags: { string } } },
        settings: { interface: { seasonBest: number } },
        currency: { earned: { weeklyTotal: number } },
    }
>

local function migrateV13(data: SaveV12): SaveV13
    return data :: any
end

--- Version 14 of the save, where inventory.limits.capacity is dropped and inventory.loadouts.favorites stores records instead of ids.
type SaveV14 = DeepMerge<
    SaveV13,
    { inventory: { limits: { capacity: nil }, loadouts: { favorites: { { id: string, count: number, acquiredAt: number } } } } }
>

local function migrateV14(data: SaveV13): SaveV14
    return data :: any
end

--- Version 15 of the save, where inventory.seasonal.tags stores records instead of ids, flags.migration.attempts records when it last changed and
--- social.friends.bonusMultiplier records when it last changed.
type SaveV15 = DeepMerge<
    SaveV14,
    {
        inventory: { seasonal: { tags: { { id: string, count: number, acquiredAt: number } } } },
        flags: { migration: { attempts: { value: number, updatedAt: number } } },
        social: { friends: { bonusMultiplier: { value: number, updatedAt: number } } },
    }
>

local function migrateV15(data: SaveV14): SaveV15
    return data :: any
end

--- Version 16 of the save, where progression.story gains source and inventory.items.keys is dropped.
type SaveV16 = DeepMerge<SaveV15, { progression: { story: { source: string? } }, inventory: { items: { keys: nil } } }>

local function migrateV16(data: SaveV15): SaveV16
    return data :: any
end

--- Version 17 of the save, where currency.wallet.keys stores records instead of ids and housing.plot.visitors is dropped.
type SaveV17 = DeepMerge<
    SaveV16,
    { currency: { wallet: { keys: { { id: string, count: number, acquiredAt: number } } } }, housing: { plot: { visitors: nil } } }
>

local function migrateV17(data: SaveV16): SaveV17
    return data :: any
end

--- Version 18 of the save, where social gains a regional part.
type SaveV18 = DeepMerge<SaveV17, { social: { regional: { enabled: boolean, level: number, unlockedAt: number, tags: { string } } } }>

local function migrateV18(data: SaveV17): SaveV18
    return data :: any
end

--- Version 19 of the save, where pets.care.hunger records when it last changed, currency.purchases.weeklyTotal records when it last changed and
--- flags.consent gains seasonBest.
type SaveV19 = DeepMerge<
    SaveV18,
    {
        pets: { care: { hunger: { value: number, updatedAt: number } } },
        currency: { purchases: { weeklyTotal: { value: number, updatedAt: number } } },
        flags: { consent: { seasonBest: number } },
    }
>

local function migrateV19(data: SaveV18): SaveV19
    return data :: any
end

--- Version 20 of the save, where events gains a limited part and flags.moderation.appeals stores records instead of ids.
type SaveV20 = DeepMerge<
    SaveV19,
    {
        events: { limited: { enabled: boolean, level: number, unlockedAt: number, tags: { string } } },
        flags: { moderation: { appeals: { { id: string, count: number, acquiredAt: number } } } },
    }
>

local function migrateV20(data: SaveV19): SaveV20
    return data :: any
end

--- Version 21 of the save, where housing.upgrades gains dirty and stats.legacy gains dirty.
type SaveV21 = DeepMerge<SaveV20, { housing: { upgrades: { dirty: boolean } }, stats: { legacy: { dirty: boolean } } }>

local function migrateV21(data: SaveV20): SaveV21
    return data :: any
end

--- Version 22 of the save, where housing.upgrades gains sharedWith, progression gains a legacy part and pets.active gains boosted.
type SaveV22 = DeepMerge<
    SaveV21,
    {
        housing: { upgrades: { sharedWith: { number } } },
        progression: { legacy: { enabled: boolean, level: number, unlockedAt: number, tags: { string } } },
        pets: { active: { boosted: boolean } },
    }
>

local function migrateV22(data: SaveV21): SaveV22
    return data :: any
end

--- Version 23 of the save, where progression.legacy.unlockedAt records when it last changed, events.current gains expiresAt and flags.consent gains
--- dirty.
type SaveV23 = DeepMerge<
    SaveV22,
    {
        progression: { legacy: { unlockedAt: { value: number, updatedAt: number } } },
        events: { current: { expiresAt: number? } },
        flags: { consent: { dirty: boolean } },
    }
>

local function migrateV23(data: SaveV22): SaveV23
    return data :: any
end

--- Version 24 of the save, where flags.consent.marketing is dropped, progression.story gains pinned and progression.achievements gains source.
type SaveV24 = DeepMerge<
    SaveV23,
    { flags: { consent: { marketing: nil } }, progression: { story: { pinned: { string } }, achievements: { source: string? } } }
>

local function migrateV24(data: SaveV23): SaveV24
    return data :: any
end

--- Version 25 of the save, where flags gains a premium part.
type SaveV25 = DeepMerge<SaveV24, { flags: { premium: { enabled: boolean, level: number, unlockedAt: number, tags: { string } } } }>

local function migrateV25(data: SaveV24): SaveV25
    return data :: any
end

--- Version 26 of the save, where flags.moderation.muteUntil records when it last changed, settings gains a legacy part and flags gains a seasonal
--- part.
type SaveV26 = DeepMerge<
    SaveV25,
    {
        flags: {
            moderation: { muteUntil: { value: number, updatedAt: number } },
            seasonal: { enabled: boolean, level: number, unlockedAt: number, tags: { string } },
        },
        settings: { legacy: { enabled: boolean, level: number, unlockedAt: number, tags: { string } } },
    }
>

local function migrateV26(data: SaveV25): SaveV26
    return data :: any
end

--- Version 27 of the save, where inventory.equipped gains seasonBest, pets gains a regional part and pets.regional.unlockedAt records when it last
--- changed.
type SaveV27 = DeepMerge<
    SaveV26,
    {
        inventory: { equipped: { seasonBest: number } },
        pets: { regional: { enabled: boolean, level: number, unlockedAt: { value: number, updatedAt: number }, tags: { string } } },
    }
>

local function migrateV27(data: SaveV26): SaveV27
    return data :: any
end

--- Version 28 of the save, where housing.furniture gains lastClaimedAt, events.current.claimed stores records instead of ids and social.guild gains
--- lastClaimedAt.
type SaveV28 = DeepMerge<
    SaveV27,
    {
        housing: { furniture: { lastClaimedAt: number } },
        events: { current: { claimed: { { id: string, count: number, acquiredAt: number } } } },
        social: { guild: { lastClaimedAt: number } },
    }
>

local function migrateV28(data: SaveV27): SaveV28
    return data :: any
end

--- Version 29 of the save, where progression.achievements.showcased stores records instead of ids, pets.care.toys is dropped and social.guild gains
--- boosted.
type SaveV29 = DeepMerge<
    SaveV28,
    {
        progression: { achievements: { showcased: { { id: string, count: number, acquiredAt: number } } } },
        pets: { care: { toys: nil } },
        social: { guild: { boosted: boolean } },
    }
>

local function migrateV29(data: SaveV28): SaveV29
    return data :: any
end

--- Version 30 of the save, where inventory.seasonal gains pinned, housing.plot.size records when it last changed and pets.owned gains seasonBest.
type SaveV30 = DeepMerge<
    SaveV29,
    {
        inventory: { seasonal: { pinned: { string } } },
        housing: { plot: { size: { value: number, updatedAt: number } } },
        pets: { owned: { seasonBest: number } },
    }
>

local function migrateV30(data: SaveV29): SaveV30
    return data :: any
end

--- Version 31 of the save, where flags gains a regional part, housing.plot.locked is dropped and housing.guests gains pinned.
type SaveV31 = DeepMerge<
    SaveV30,
    {
        flags: { regional: { enabled: boolean, level: number, unlockedAt: number, tags: { string } } },
        housing: { plot: { locked: nil }, guests: { pinned: { string } } },
    }
>

local function migrateV31(data: SaveV30): SaveV31
    return data :: any
end

--- Version 32 of the save, where progression.quests.active is dropped and currency.seasonal.unlockedAt records when it last changed.
type SaveV32 = DeepMerge<
    SaveV31,
    { progression: { quests: { active: nil } }, currency: { seasonal: { unlockedAt: { value: number, updatedAt: number } } } }
>

local function migrateV32(data: SaveV31): SaveV32
    return data :: any
end

--- Version 33 of the save, where housing gains a limited part.
type SaveV33 = DeepMerge<SaveV32, { housing: { limited: { enabled: boolean, level: number, unlockedAt: number, tags: { string } } } }>

local function migrateV33(data: SaveV32): SaveV33
    return data :: any
end

--- Version 34 of the save, where housing.limited.level records when it last changed, events.limited.level is dropped, flags.moderation.bannedUntil
--- records when it last changed and social.party.id is dropped.
type SaveV34 = DeepMerge<
    SaveV33,
    {
        housing: { limited: { level: { value: number, updatedAt: number } } },
        events: { limited: { level: nil } },
        flags: { moderation: { bannedUntil: { value: number, updatedAt: number } } },
        social: { party: { id: nil } },
    }
>

local function migrateV34(data: SaveV33): SaveV34
    return data :: any
end

--- Version 35 of the save, where social.friends gains dirty, stats.combat gains dirty and crafting.queue gains expiresAt.
type SaveV35 = DeepMerge<
    SaveV34,
    { social: { friends: { dirty: boolean } }, stats: { combat: { dirty: boolean } }, crafting: { queue: { expiresAt: number? } } }
>

local function migrateV35(data: SaveV34): SaveV35
    return data :: any
end

--- Version 36 of the save, where flags gains a legacy part, social.party gains dirty and progression gains a limited part.
type SaveV36 = DeepMerge<
    SaveV35,
    {
        flags: { legacy: { enabled: boolean, level: number, unlockedAt: number, tags: { string } } },
        social: { party: { dirty: boolean } },
        progression: { limited: { enabled: boolean, level: number, unlockedAt: number, tags: { string } } },
    }
>

local function migrateV36(data: SaveV35): SaveV36
    return data :: any
end

--- Version 37 of the save, where settings.interface gains boosted, settings gains a regional part and flags gains a limited part.
type SaveV37 = DeepMerge<
    SaveV36,
    {
        settings: { interface: { boosted: boolean }, regional: { enabled: boolean, level: number, unlockedAt: number, tags: { string } } },
        flags: { limited: { enabled: boolean, level: number, unlockedAt: number, tags: { string } } },
    }
>

local function migrateV37(data: SaveV36): SaveV37
    return data :: any
end

--- Version 38 of the save, where settings.weekly.tags stores records instead of ids, housing.plot gains weeklyTotal, currency.wallet.tickets is
--- dropped and profile.level.prestige is dropped.
type SaveV38 = DeepMerge<
    SaveV37,
    {
        settings: { weekly: { tags: { { id: string, count: number, acquiredAt: number } } } },
        housing: { plot: { weeklyTotal: number } },
        currency: { wallet: { tickets: nil } },
        profile: { level: { prestige: nil } },
    }
>

local function migrateV38(data: SaveV37): SaveV38
    return data :: any
end

--- Version 39 of the save, where crafting.queue.slots records when it last changed, housing.limited.tags stores records instead of ids, events.passes
--- gains sharedWith and profile.level.level records when it last changed.
type SaveV39 = DeepMerge<
    SaveV38,
    {
        crafting: { queue: { slots: { value: number, updatedAt: number } } },
        housing: { limited: { tags: { { id: string, count: number, acquiredAt: number } } } },
        events: { passes: { sharedWith: { number } } },
        profile: { level: { level: { value: number, updatedAt: number } } },
    }
>

local function migrateV39(data: SaveV38): SaveV39
    return data :: any
end

--- Version 40 of the save, where profile.identity.name is dropped, pets.active gains expiresAt and currency.purchases gains boosted.
type SaveV40 = DeepMerge<
    SaveV39,
    { profile: { identity: { name: nil } }, pets: { active: { expiresAt: number? } }, currency: { purchases: { boosted: boolean } } }
>

local function migrateV40(data: SaveV39): SaveV40
    return data :: any
end

--- Version 41 of the save, where stats.premium gains lastClaimedAt, housing.furniture gains weeklyTotal, stats.combat gains weeklyTotal and
--- stats.legacy.dirty is dropped.
type SaveV41 = DeepMerge<
    SaveV40,
    {
        stats: { premium: { lastClaimedAt: number }, combat: { weeklyTotal: number }, legacy: { dirty: nil } },
        housing: { furniture: { weeklyTotal: number } },
    }
>

local function migrateV41(data: SaveV40): SaveV41
    return data :: any
end

--- Loads a save of any version as the latest version.
local function load(data: SaveV1): SaveV41
    local v2 = migrateV2(data)
    local v3 = migrateV3(v2)
    local v4 = migrateV4(v3)
    local v5 = migrateV5(v4)
    local v6 = migrateV6(v5)
    local v7 = migrateV7(v6)
    local v8 = migrateV8(v7)
    local v9 = migrateV9(v8)
    local v10 = migrateV10(v9)
    local v11 = migrateV11(v10)
    local v12 = migrateV12(v11)
    local v13 = migrateV13(v12)
    local v14 = migrateV14(v13)
    local v15 = migrateV15(v14)
    local v16 = migrateV16(v15)
    local v17 = migrateV17(v16)
    local v18 = migrateV18(v17)
    local v19 = migrateV19(v18)
    local v20 = migrateV20(v19)
    local v21 = migrateV21(v20)
    local v22 = migrateV22(v21)
    local v23 = migrateV23(v22)
    local v24 = migrateV24(v23)
    local v25 = migrateV25(v24)
    local v26 = migrateV26(v25)
    local v27 = migrateV27(v26)
    local v28 = migrateV28(v27)
    local v29 = migrateV29(v28)
    local v30 = migrateV30(v29)
    local v31 = migrateV31(v30)
    local v32 = migrateV32(v31)
    local v33 = migrateV33(v32)
    local v34 = migrateV34(v33)
    local v35 = migrateV35(v34)
    local v36 = migrateV36(v35)
    local v37 = migrateV37(v36)
    local v38 = migrateV38(v37)
    local v39 = migrateV39(v38)
    local v40 = migrateV40(v39)
    local v41 = migrateV41(v40)
    return v41
end

local _save: SaveV41 = load(nil :: any)

local _v0: Partial<ButtonProps> = nil :: any
local _v1: Required<ButtonProps> = nil :: any
local _v2: Readonly<ButtonProps> = nil :: any
local _v3: Omit<ButtonProps, "onActivated" | "onChanged" | "testId"> = nil :: any
local _v4: Pick<ButtonProps, "text" | "style" | "onActivated"> = nil :: any
local _v5: Partial<SliderProps> = nil :: any
local _v6: Required<SliderProps> = nil :: any
local _v7: Readonly<SliderProps> = nil :: any
local _v8: Omit<SliderProps, "onActivated" | "onChanged" | "testId"> = nil :: any
local _v9: Pick<SliderProps, "text" | "style" | "onActivated"> = nil :: any
local _v10: Partial<ToggleProps> = nil :: any
local _v11: Required<ToggleProps> = nil :: any
local _v12: Readonly<ToggleProps> = nil :: any
local _v13: Omit<ToggleProps, "onActivated" | "onChanged" | "testId"> = nil :: any
local _v14: Pick<ToggleProps, "text" | "style" | "onActivated"> = nil :: any
local _v15: Partial<DropdownProps> = nil :: any
local _v16: Required<DropdownProps> = nil :: any
local _v17: Readonly<DropdownProps> = nil :: any
local _v18: Omit<DropdownProps, "onActivated" | "onChanged" | "testId"> = nil :: any
local _v19: Pick<DropdownProps, "text" | "style" | "onActivated"> = nil :: any
local _v20: Partial<TextInputProps> = nil :: any
local _v21: Required<TextInputProps> = nil :: any
local _v22: Readonly<TextInputProps> = nil :: any
local _v23: Omit<TextInputProps, "onActivated" | "onChanged" | "testId"> = nil :: any
local _v24: Pick<TextInputProps, "text" | "style" | "onActivated"> = nil :: any
local _v25: Partial<ModalProps> = nil :: any
local _v26: Required<ModalProps> = nil :: any
local _v27: Readonly<ModalProps> = nil :: any
local _v28: Omit<ModalProps, "onActivated" | "onChanged" | "testId"> = nil :: any
local _v29: Pick<ModalProps, "text" | "style" | "onActivated"> = nil :: any
local _v30: Partial<TooltipProps> = nil :: any
local _v31: Required<TooltipProps> = nil :: any
local _v32: Readonly<TooltipProps> = nil :: any
local _v33: Omit<TooltipProps, "onActivated" | "onChanged" | "testId"> = nil :: any
local _v34: Pick<TooltipProps, "text" | "style" | "onActivated"> = nil :: any
local _v35: Partial<TabsProps> = nil :: any
local _v36: Required<TabsProps> = nil :: any
local _v37: Readonly<TabsProps> = nil :: any
local _v38: Omit<TabsProps, "onActivated" | "onChanged" | "testId"> = nil :: any
local _v39: Pick<TabsProps, "text" | "style" | "onActivated"> = nil :: any
local _v40: Partial<ListProps> = nil :: any
local _v41: Required<ListProps> = nil :: any
local _v42: Readonly<ListProps> = nil :: any
local _v43: Omit<ListProps, "onActivated" | "onChanged" | "testId"> = nil :: any
local _v44: Pick<ListProps, "text" | "style" | "onActivated"> = nil :: any
local _v45: Partial<CardProps> = nil :: any
local _v46: Required<CardProps> = nil :: any
local _v47: Readonly<CardProps> = nil :: any
local _v48: Omit<CardProps, "onActivated" | "onChanged" | "testId"> = nil :: any
local _v49: Pick<CardProps, "text" | "style" | "onActivated"> = nil :: any
local _v50: Partial<AvatarProps> = nil :: any
local _v51: Required<AvatarProps> = nil :: any
local _v52: Readonly<AvatarProps> = nil :: any
local _v53: Omit<AvatarProps, "onActivated" | "onChanged" | "testId"> = nil :: any
local _v54: Pick<AvatarProps, "text" | "style" | "onActivated"> = nil :: any
local _v55: Partial<BadgeProps> = nil :: any
local _v56: Required<BadgeProps> = nil :: any
local _v57: Readonly<BadgeProps> = nil :: any
local _v58: Omit<BadgeProps, "onActivated" | "onChanged" | "testId"> = nil :: any
local _v59: Pick<BadgeProps, "text" | "style" | "onActivated"> = nil :: any
local _v60: Partial<CheckboxProps> = nil :: any
local _v61: Required<CheckboxProps> = nil :: any
local _v62: Readonly<CheckboxProps> = nil :: any
local _v63: Omit<CheckboxProps, "onActivated" | "onChanged" | "testId"> = nil :: any
local _v64: Pick<CheckboxProps, "text" | "style" | "onActivated"> = nil :: any
local _v65: Partial<RadioProps> = nil :: any
local _v66: Required<RadioProps> = nil :: any
local _v67: Readonly<RadioProps> = nil :: any
local _v68: Omit<RadioProps, "onActivated" | "onChanged" | "testId"> = nil :: any
local _v69: Pick<RadioProps, "text" | "style" | "onActivated"> = nil :: any
local _v70: Partial<SelectProps> = nil :: any
local _v71: Required<SelectProps> = nil :: any
local _v72: Readonly<SelectProps> = nil :: any
local _v73: Omit<SelectProps, "onActivated" | "onChanged" | "testId"> = nil :: any
local _v74: Pick<SelectProps, "text" | "style" | "onActivated"> = nil :: any
local _v75: Partial<SpinnerProps> = nil :: any
local _v76: Required<SpinnerProps> = nil :: any
local _v77: Readonly<SpinnerProps> = nil :: any
local _v78: Omit<SpinnerProps, "onActivated" | "onChanged" | "testId"> = nil :: any
local _v79: Pick<SpinnerProps, "text" | "style" | "onActivated"> = nil :: any
local _v80: Partial<ProgressProps> = nil :: any
local _v81: Required<ProgressProps> = nil :: any
local _v82: Readonly<ProgressProps> = nil :: any
local _v83: Omit<ProgressProps, "onActivated" | "onChanged" | "testId"> = nil :: any
local _v84: Pick<ProgressProps, "text" | "style" | "onActivated"> = nil :: any
local _v85: Partial<DialogProps> = nil :: any
local _v86: Required<DialogProps> = nil :: any
local _v87: Readonly<DialogProps> = nil :: any
local _v88: Omit<DialogProps, "onActivated" | "onChanged" | "testId"> = nil :: any
local _v89: Pick<DialogProps, "text" | "style" | "onActivated"> = nil :: any
local _v90: Partial<DrawerProps> = nil :: any
local _v91: Required<DrawerProps> = nil :: any
local _v92: Readonly<DrawerProps> = nil :: any
local _v93: Omit<DrawerProps, "onActivated" | "onChanged" | "testId"> = nil :: any
local _v94: Pick<DrawerProps, "text" | "style" | "onActivated"> = nil :: any
local _v95: Partial<MenuProps> = nil :: any
local _v96: Required<MenuProps> = nil :: any
local _v97: Readonly<MenuProps> = nil :: any
local _v98: Omit<MenuProps, "onActivated" | "onChanged" | "testId"> = nil :: any
local _v99: Pick<MenuProps, "text" | "style" | "onActivated"> = nil :: any
local _v100: Partial<PopoverProps> = nil :: any
local _v101: Required<PopoverProps> = nil :: any
local _v102: Readonly<PopoverProps> = nil :: any
local _v103: Omit<PopoverProps, "onActivated" | "onChanged" | "testId"> = nil :: any
local _v104: Pick<PopoverProps, "text" | "style" | "onActivated"> = nil :: any
local _v105: Partial<TableProps> = nil :: any
local _v106: Required<TableProps> = nil :: any
local _v107: Readonly<TableProps> = nil :: any
local _v108: Omit<TableProps, "onActivated" | "onChanged" | "testId"> = nil :: any
local _v109: Pick<TableProps, "text" | "style" | "onActivated"> = nil :: any
local _v110: Partial<TreeProps> = nil :: any
local _v111: Required<TreeProps> = nil :: any
local _v112: Readonly<TreeProps> = nil :: any
local _v113: Omit<TreeProps, "onActivated" | "onChanged" | "testId"> = nil :: any
local _v114: Pick<TreeProps, "text" | "style" | "onActivated"> = nil :: any
local _v115: Partial<ToastProps> = nil :: any
local _v116: Required<ToastProps> = nil :: any
local _v117: Readonly<ToastProps> = nil :: any
local _v118: Omit<ToastProps, "onActivated" | "onChanged" | "testId"> = nil :: any
local _v119: Pick<ToastProps, "text" | "style" | "onActivated"> = nil :: any
local _v120: Partial<StepperProps> = nil :: any
local _v121: Required<StepperProps> = nil :: any
local _v122: Readonly<StepperProps> = nil :: any
local _v123: Omit<StepperProps, "onActivated" | "onChanged" | "testId"> = nil :: any
local _v124: Pick<StepperProps, "text" | "style" | "onActivated"> = nil :: any
local _v125: Partial<RatingProps> = nil :: any
local _v126: Required<RatingProps> = nil :: any
local _v127: Readonly<RatingProps> = nil :: any
local _v128: Omit<RatingProps, "onActivated" | "onChanged" | "testId"> = nil :: any
local _v129: Pick<RatingProps, "text" | "style" | "onActivated"> = nil :: any
local _v130: Partial<ChipProps> = nil :: any
local _v131: Required<ChipProps> = nil :: any
local _v132: Readonly<ChipProps> = nil :: any
local _v133: Omit<ChipProps, "onActivated" | "onChanged" | "testId"> = nil :: any
local _v134: Pick<ChipProps, "text" | "style" | "onActivated"> = nil :: any
local _v135: Partial<DividerProps> = nil :: any
local _v136: Required<DividerProps> = nil :: any
local _v137: Readonly<DividerProps> = nil :: any
local _v138: Omit<DividerProps, "onActivated" | "onChanged" | "testId"> = nil :: any
local _v139: Pick<DividerProps, "text" | "style" | "onActivated"> = nil :: any
local _v140: Partial<AccordionProps> = nil :: any
local _v141: Required<AccordionProps> = nil :: any
local _v142: Readonly<AccordionProps> = nil :: any
local _v143: Omit<AccordionProps, "onActivated" | "onChanged" | "testId"> = nil :: any
local _v144: Pick<AccordionProps, "text" | "style" | "onActivated"> = nil :: any
local _v145: Partial<CarouselProps> = nil :: any
local _v146: Required<CarouselProps> = nil :: any
local _v147: Readonly<CarouselProps> = nil :: any
local _v148: Omit<CarouselProps, "onActivated" | "onChanged" | "testId"> = nil :: any
local _v149: Pick<CarouselProps, "text" | "style" | "onActivated"> = nil :: any
local _v150: DeepPartial<Settings> = nil :: any
local _v151: DeepReadonly<AudioSettings> = nil :: any
local _v152: DeepReadonly<GraphicsSettings> = nil :: any
local _v153: DeepReadonly<ControlsSettings> = nil :: any
local _v154: DeepReadonly<NetworkSettings> = nil :: any
local _v155: DeepReadonly<InterfaceSettings> = nil :: any
local _v156: DeepReadonly<AccessibilitySettings> = nil :: any
local _v157: DeepReadonly<GameplaySettings> = nil :: any
local _v158: DeepReadonly<SocialSettings> = nil :: any
local _v159: DeepReadonly<PrivacySettings> = nil :: any
local _v160: DeepReadonly<NotificationsSettings> = nil :: any
local _v161: DeepReadonly<PerformanceSettings> = nil :: any
local _v162: DeepReadonly<DebugSettings> = nil :: any
