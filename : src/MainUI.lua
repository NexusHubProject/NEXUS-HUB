local MainUI = {}

function MainUI.Create(config, theme, components, parent)
    local screen = Instance.new("ScreenGui")
    screen.Name = "NEXUSHUB"
    screen.ResetOnSpawn = false
    screen.Parent = parent

    local main = components.Create("Frame", {
        Name = "MainFrame",
        Size = UDim2.fromOffset(520, 350),
        Position = UDim2.new(0.5, -260, 0.5, -175),
        BackgroundColor3 = theme.Background,
        BorderSizePixel = 0
    }, screen)

    components.Create("UICorner", {
        CornerRadius = UDim.new(0, 12)
    }, main)

    local title = components.Create("TextLabel", {
        Size = UDim2.new(1, -20, 0, 50),
        Position = UDim2.fromOffset(10, 0),
        BackgroundTransparency = 1,
        Text = config.Name .. "  v" .. config.Version,
        TextColor3 = theme.Text,
        TextSize = 20,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Left
    }, main)

    local sidebar = components.Create("Frame", {
        Size = UDim2.new(0, 145, 1, -65),
        Position = UDim2.fromOffset(10, 55),
        BackgroundColor3 = theme.Panel,
        BorderSizePixel = 0
    }, main)

    components.Create("UICorner", {
        CornerRadius = UDim.new(0, 8)
    }, sidebar)

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 7)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = sidebar

    local padding = Instance.new("UIPadding")
    padding.PaddingTop = UDim.new(0, 10)
    padding.PaddingLeft = UDim.new(0, 8)
    padding.PaddingRight = UDim.new(0, 8)
    padding.Parent = sidebar

    local content = components.Create("Frame", {
        Name = "Content",
        Size = UDim2.new(1, -175, 1, -65),
        Position = UDim2.fromOffset(165, 55),
        BackgroundColor3 = theme.Panel,
        BorderSizePixel = 0
    }, main)

    components.Create("UICorner", {
        CornerRadius = UDim.new(0, 8)
    }, content)

    for _, tabName in ipairs(config.Tabs) do
        local button = components.CreateButton(
            sidebar,
            tabName,
            theme
        )

        button.MouseButton1Click:Connect(function()
            print("Selected tab:", tabName)
        end)
    end

    return screen
end

return MainUI
