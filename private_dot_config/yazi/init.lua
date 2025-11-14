function Entity:icon()
    local icon = self._file:icon()
    return icon and ui.Span(" " .. icon.text .. "  "):style(icon.style) or ui.Span("")
end

require("git"):setup()

require("mactag"):setup {
    -- Keys used to add or remove tags
    keys = {
        r = "Red",
        o = "Orange",
        y = "Yellow",
        g = "Green",
        b = "Blue",
        p = "Purple",
    },
    -- Colors used to display tags
    colors = {
        Red    = "#ee7b70",
        Orange = "#f5bd5c",
        Yellow = "#fbe764",
        Green  = "#91fc87",
        Blue   = "#5fa3f8",
        Purple = "#cb88f8",
    },
}
