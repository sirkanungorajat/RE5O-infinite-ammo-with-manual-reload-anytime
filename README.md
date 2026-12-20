# RE5 Infinite Reserve Ammo + Reload Anytime

A small `dinput8.dll` mod for **Resident Evil 5 (PC, Steam Gold Edition)**.

- **Infinite reserve ammo:** your magazine still empties and you still reload, but
  reloading never takes rounds out of your ammo stacks. One round of spare ammo is
  enough for a full magazine every time.
- **Reload anytime:** the reload button works even when the magazine is full, and
  also on weapons that have the game's own Infinite Ammo bonus. Only your own
  reload button is affected; Sheva's AI keeps the game's normal rules.

Use either feature on its own or both together (see the ini).

## Install

1. Download `dinput8.dll` and `RE5InfiniteReserve.ini` from the
   [latest release](../../releases/latest).
2. Copy both into the folder that holds `re5dx9.exe`
   (usually `steamapps/common/Resident Evil 5`).
3. Start the game. `RE5InfiniteReserve.log` appears in the same folder and should
   say `infinite reserve ammo ON` and `reload anytime ON`.

To uninstall, delete `dinput8.dll` (and the `.ini` and `.log`).

You need at least one round of a weapon's ammo type in your inventory; the game
won't start a reload with zero spare ammo.

## Settings (`RE5InfiniteReserve.ini`)

| Key | Default | Meaning |
| --- | --- | --- |
| `Enabled` | `1` | Infinite reserve ammo on/off |
| `ReloadAnytime` | `1` | Reload anytime on/off |
| `ToggleKey` | `0` | Optional on/off hotkey (Windows virtual-key code in decimal, e.g. `118` = F7). `0` = none |
| `ScanTimeoutSeconds` | `120` | How long to wait for the game code to be decrypted before giving up |

## Compatibility

- Tested on the Steam Gold Edition (`re5dx9.exe`, 32-bit) together with
  RE3Controls (`xinput1_3.dll`), ReShade (`d3d9.dll`) and texture mods.
- Conflicts with any other mod that is also named `dinput8.dll`.
- With RE3Controls installed, its log says `X always asks for a reload`. That's
  RE3Controls noticing this mod's reload hook, and it's harmless.
- The Steam exe is DRM-wrapped, so the mod waits until the game has decrypted
  its own code, then patches it in memory. Nothing on disk is changed.

## How it works

All addresses are for the Steam build and are found at runtime by byte pattern.

- **Infinite reserve.** After a reload, the game calls `ConsumeAmmoForWeapon`
  (`re5dx9.exe+0x84DDC0`), which calls the shared `ConsumeItem` function
  (`+0x84DB20`) to take rounds from your stacks. The mod replaces that one call
  with "nothing consumed" (`xor eax,eax`). It also removes the reload code's
  "load at most what you have in reserve" limit (`+0x872998`), so every reload
  fills the magazine.
- **Reload anytime.** The game's "can this weapon reload?" check (`+0x84DE50`)
  refuses when the magazine is full or when the weapon has infinite ammo. The
  mod hooks it, and for calls that come from the player's reload button only,
  allows those two cases. Weapon validity and the "no spare ammo" rule stay as
  in the game. The game's own reload-finish code already handles Infinite Ammo
  weapons (it fills the magazine without touching your inventory); the game just
  never lets that reload start.
- **Fallback.** If the 1.2 patch spot isn't found exactly once, the mod uses the
  older patch inside `ConsumeItem` (from gir489's Cheat Engine script, see
  Credits) and says so in the log. That older patch can also stop single items
  such as grenades from being used up.

## Build

```sh
./build.sh   # needs MinGW-w64 (i686); output: build/dinput8.dll
```

## Credits

- **Claude (Anthropic):** primary coder. Wrote the DLL and reverse-engineered
  the game's reload and ammo code.
- **Rajat:** idea, feature design and real-time testing in the game.
- **gir489 and imbaFireFenix:** their Cheat Engine table ("Resident Evil 5 Gold
  Edition Inventory Editor", posted by STN on
  [FearLess Revolution](https://fearlessrevolution.com/viewtopic.php?t=1130))
  showed where reserve ammo is subtracted. Its byte pattern is used as the
  fallback.

## License

[MIT](LICENSE)
