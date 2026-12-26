# Windows distribution

Use PowerShell 7, the 64-bit Windows distribution of LÖVE 11.5 and Inno Setup 6.7.3. The optional rcedit 4.0.1 tool embeds the purple gem icon and Windows version metadata before the Lua package is appended. Without it, the executable keeps the original runtime icon.

```powershell
.\packaging\release.ps1 -LoveDir 'C:\Tools\love-11.5-win64' -ISCC 'C:\Tools\Inno Setup 6\ISCC.exe' -RcEdit 'C:\Tools\rcedit-x64.exe'
..\Release\Portable\DiamondRush\DiamondRush.exe --test all
```

Use a clean destination outside the source directory. The default is `..\Release`. The two packages share the same executable, libraries, readme and runtime license. The installer runs per user. Uninstalling leaves the profile directory alone.

The wizard artwork was captured with the game’s title shader, logo and Angkor sprites. The game uses packed graphics and WAV tracks directly. The optional local reference archive is excluded. No original JAR or external Java tools are needed.
