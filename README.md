<div align="center">

<img src="nightlite.png" width="96" alt="NightLite icon">

# NightLite

**Screen off. PC on.**

A one-click shortcut for Windows that turns your display off while everything keeps running.

</div>

## Why

You want a dark room, but you don't want to stop the download, render, music or long-running job.
Sleep would pause it, and waiting for the display timeout takes minutes. NightLite does it in one double-click.

> Not to be confused with Windows **Night light**, which only makes colors warmer. NightLite turns the display off.

## Features

- **One click:** double-click the icon and the display goes dark after a short pause.
- **Lights too, if you like:** pairs with RGB software that follows the display, such as MSI Center.
- **Instant return:** move the mouse or press any key.
- **Changes nothing:** no settings, registry entries or background process.
- **Tiny and readable:** one short PowerShell script, no dependencies, no network access.

## Install

1. Download this repository (**Code → Download ZIP**) and extract it to a folder you will keep.
2. Open PowerShell in that folder and run:

   ```powershell
   powershell -ExecutionPolicy Bypass -File .\Install.ps1
   ```

3. A **NightLite** shortcut appears on your desktop. Double-click it.

The shortcut points to this folder, so if you move the folder, delete the shortcut and run the installer again.

**Without installing:** run `powershell -ExecutionPolicy Bypass -File .\NightLite.ps1`.

**Uninstall:** delete the shortcut and the folder. Nothing else is left behind.

## How it works

NightLite waits 1.5 seconds so the mouse can settle after your click. It then sends Windows the standard
`SC_MONITORPOWER` message with the value `2` (display off), and exits.

## Good to know

- **Windows only.** Made for a Windows 11 desktop; it has not been tested on other setups.
- **Sleep still applies.** NightLite doesn't keep the PC awake. If Windows is set to sleep after a while, it still will.
- **Some laptops** may go to sleep when the display turns off. Try it once before relying on it for a long job.
- **All displays** turn off together.
- **It doesn't lock the PC.** Press <kbd>Win</kbd> + <kbd>L</kbd> first if you need that.
- **Case lights can go dark too.** NightLite doesn't control lighting itself, but some RGB software can turn the
  lights off together with the display. With that option on in MSI Center, one click darkens both the screen and the
  case. Without it, the lights stay on.

## License

[MIT](LICENSE)
