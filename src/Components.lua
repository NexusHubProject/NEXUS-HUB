local Components = {}

function Components.Create(className, properties, parent)
    local object = Instance.new(className)

    for property, value in pairs(properties or {}) do
        object[property] = value
    end

    object.Parent = parent

    return object
end

function Components.CreateButton(parent, text, theme)
    local button = Components.Create("TextButton", {
        Name = "NexusButton",
        Size = UDim2.new(1, 0, 0, 42),
        BackgroundColor3 = theme.Primary,
        TextColor3 = theme.Text,
        Text = text,
        TextSize = 14,
        Font = Enum.Font.GothamBold,
        AutoButtonColor = true
    }, parent)

    Components.Create("UICorner", {
        CornerRadius = UDim.new(0, 8)
    }, button)

    return button
end

return Components
