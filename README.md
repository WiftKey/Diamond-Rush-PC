<p align="center">
  <img src="docs/banner.png" width="100%" alt="Diamond Rush · Windows Edition">
</p>

<h1 align="center">Diamond Rush for Windows</h1>
<p align="center"><b>Windows x64 &nbsp; · &nbsp; English / Русский &nbsp; · &nbsp; LÖVE 11.5 &nbsp; · &nbsp; LuaJIT</b></p>
<p align="center">
  <a href="https://github.com/WiftKey/Diamond-Rush-PC/releases/latest/download/DiamondRush-Setup-Win64.exe"><b>Download installer · Установщик</b></a> &nbsp; ◆ &nbsp;
  <a href="https://github.com/WiftKey/Diamond-Rush-PC/releases/latest/download/DiamondRush-Portable-Win64.zip"><b>Portable ZIP · Без установки</b></a>
</p>
<p align="center">
  <a href="README.ru.md">Руководство на русском</a> &nbsp; · &nbsp;
  <a href="https://github.com/WiftKey/Diamond-Rush-PC/releases/latest">Release notes &amp; source</a> &nbsp; · &nbsp;
  <a href="https://github.com/WiftKey/Diamond-Rush-PC/issues">Report a bug</a>
</p>

Remember pressing **5** to swing the hammer? In this unofficial port of Gameloft’s Java mobile game, press **E** or **Space**. Push boulders through the temples of Angkor Wat, dodge spiders in Bavaria and cross the ice in Tibet.

| Angkor Wat | Bavaria | Tibet |
|:---:|:---:|:---:|
| [![Temple puzzle](docs/angkor.png)](docs/angkor.png) | [![Castle and spiders](docs/bav.png)](docs/bav.png) | [![Yeti arena](docs/yeti.png)](docs/yeti.png) |

### Start playing

| Edition | How to run |
| --- | --- |
| [Installer](https://github.com/WiftKey/Diamond-Rush-PC/releases/latest/download/DiamondRush-Setup-Win64.exe) | Choose English or Russian, pick a folder and launch from the Start menu. Desktop shortcut optional. |
| [Portable](https://github.com/WiftKey/Diamond-Rush-PC/releases/latest/download/DiamondRush-Portable-Win64.zip) | Extract the whole ZIP. Run `DiamondRush.exe` with all seven DLLs beside it. |

Both editions run offline and include the engine. No Java installation or emulator is required. The game starts in Russian on a fresh profile. **For English, open Настройки → Язык** and select English. The installer language is independent of the game language.

**По-русски** · Выберите установщик или распакуйте ZIP и запустите `DiamondRush.exe`. Установка Java не нужна. Обе версии используют один профиль в `%APPDATA%\DiamondRushPC`. При переносе на другой компьютер скопируйте эту папку отдельно. [Управление и настройки](README.ru.md)

### Controls

| Action | Default keys |
| --- | --- |
| Turn / walk | Tap / hold **WASD** or **arrow keys** |
| Interact · confirm | **E**, **Space**, **Enter** |
| Pause · back · skip | **Esc**, **P**, **Tab** |
| Reset room | **X** or **R**. Away from a checkpoint, this can cost a life. |
| Toggle indicators · fullscreen | **F1** · **F11** |

Use the mouse in menus and rebind keys in **Options → Controls**. The simulation runs at 20 ticks per second with interpolated rendering. Widescreen play keeps square tiles and centered indicators.

### Saves & updates

Both editions use `%APPDATA%\DiamondRushPC`. Close the game before backing up that folder or copying it to another PC. Uninstalling leaves your progress in place. The portable ZIP needs no installation but does not carry saves inside its folder.

### Run from source

Install [LÖVE 11.5 for Windows x64](https://github.com/love2d/love/releases/tag/11.5). In PowerShell, from the repository root, with the engine binaries on PATH, run

```powershell
lovec.exe .
lovec.exe . --test all
.\build.ps1 -LoveDir 'C:\Program Files\LOVE'
```

Source runs use a separate profile in `%APPDATA%\LOVE\DiamondRushPC`. For the installer and portable ZIP see [packaging](packaging/README.md).

[Architecture](ARCHITECTURE.md) · [Modules](MODULES.md) · [Original game reference](ORIGINAL_REFERENCE.md) · [Tests](TEST_RESULTS.md) · [Known limitations](KNOWN_ISSUES.md)

### Credits

Original game by Gameloft. Windows port by **WiftKey**. This independent fan project is free and **not for sale**. It is not affiliated with or endorsed by Gameloft. The original game, art, sound and trademarks belong to their respective owners. The port’s source is published for inspection without a separate code license. Runtime notices are included in `license.txt` in the Windows builds.
