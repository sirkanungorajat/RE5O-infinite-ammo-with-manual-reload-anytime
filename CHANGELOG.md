# Changelog

## 1.2
- Infinite reserve now patches only the game's "use ammo for this weapon" function
  (`ConsumeAmmoForWeapon`). Earlier versions patched the shared "use up an item"
  function, which the game also uses for single items (a hand grenade, or one of
  the equipped item), so those could stop being used up.
- One round of spare ammo is now enough for a full magazine (no more partial
  reloads when the stack is low).
- Each feature switches on as soon as its own code is found; one missing piece no
  longer delays the other.
- If the 1.2 spot can't be found exactly once, falls back to the 1.0 patch and
  says so in the log.

## 1.1
- Added Reload Anytime: reload with a full magazine, and reload weapons that have
  the game's Infinite Ammo bonus. Only the player's reload button is affected.

## 1.0
- First release: infinite reserve ammo as a `dinput8.dll` proxy, based on gir489's
  Cheat Engine script.
