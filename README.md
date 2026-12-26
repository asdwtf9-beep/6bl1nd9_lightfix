# 6bl1nd9_lightfix 2.2.0

Hides the floating light dots (coronas) in front of vehicle lights, on every addon and vanilla vehicle at once.
It does not edit any vehicle files, and new vehicles need no extra setup.

It overrides the game's own corona settings with FiveM's official `SetVisualSettingFloat` native. It runs once when the
player joins and has no loop. Stopping the resource restores the original look.

## Installation

1. Copy the `6bl1nd9_lightfix` folder into your server's `resources` folder.
2. Add `ensure 6bl1nd9_lightfix` to your `server.cfg`.
3. Restart the server.

Tested in game on a GTA V Legacy client (build 3258), in `all` mode. No dependencies; only the messages of the optional
test command use ESX notifications.

## Configuration (`config.lua`)

| Setting | Meaning |
|---|---|
| `Config.Mode = 'vehicles'` | hides only the vehicle light dots |
| `Config.Mode = 'all'` | also hides the dots of street lamps and traffic lights (default) |
| `Config.Mode = 'off'` | original look |
| `Config.TestCommand` | enables `/lighttest 0`, `1`, `2` to switch modes in game, only on your own screen |

The setting applies to all vehicles, including police cars and ambulances. It cannot be set per vehicle or per light.

## License

[MIT](LICENSE)
