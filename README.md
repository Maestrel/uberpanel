# Uberpanel

Uberpanel is a custom Ashita addon that provides an organized graphical interface for quick access to teleport commands (Home Point, Survival Guide) and other utilitarian actions.

## Features

- **Organized Interface**: Commands are grouped by tabs (Region, Zone, etc.).
- **Nested Tabs**: Supports sub-categories for better organization (e.g., "Fields & Regions" > "Ronfaure").
- **Quick Commands**: Execute `/uw hp` or `/uw sg` commands with a single click.
- **Customizable**: All zones and buttons are defined in `zones.lua`.

## Installation

1. Copy the `uberpanel` folder into your `Ashita/addons/` directory.
2. Load the addon in game using the command:
   ```
   /addon load uberpanel
   ```

## Usage

- The panel is displayed by default when the addon is loaded.
- Close the window by clicking the `X` or unchecking the "Quick Commands" box if available.
- To toggle the window visibility again, use the command:
  ```
  /uberpanel
  ```

## Configuration

The list of buttons is stored in `zones.lua`. You can edit this file to add, remove, or reorganize buttons.

### Structure of `zones.lua`

```lua
local zones = {
    {
        name = "Tab Name",
        buttons = {
            { label = "Button Label", command = "/command to execute" },
            -- ...
        }
    },
    {
        name = "Tab With Sub-zones",
        sub_zones = {
            {
                name = "Sub-tab Name",
                buttons = {
                    { label = "Button Label", command = "/command" },
                }
            }
        }
    }
}
return zones;
```

## Requirements

- Ashita v4
- ImGui (included with Ashita)
- Uberwarp addon (for `/uw` commands)

## Author

Maestrel
