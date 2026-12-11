# OsPreferences

|方面|名称|链接|描述|
| -------------------------| -----------------------------| -----------------| -----------------|
|Font|`Ubuntu Sans`|[https://design.ubuntu.com/font](https://design.ubuntu.com/font)||
|Font|Petrona|[https://github.com/RingoSeeber/Petrona/](https://github.com/RingoSeeber/Petrona)||
|Font|漓雨手书|[https://github.com/InkPantherType/LiyuShoushu/](https://github.com/InkPantherType/LiyuShoushu)||
|Font|尙古字体|[https://github.com/GuiWonder/Shanggu/](https://github.com/GuiWonder/Shanggu)||
|Gtk|`Andromeda`|[https://www.pling.com/p/2039961](https://www.pling.com/p/2039961)||
|Icons|`Azure Glassy Dark Icons`|[https://www.pling.com/p/2154036](https://www.pling.com/p/2154036)||
|Icons|`Susie`|[https://store.kde.org/p/2366059](https://store.kde.org/p/2366059)|*cursor*|
|Python|`Poetry`|[https://python-poetry.org](https://python-poetry.org)||
|Terminal|`Murex`|[https://murex.rocks](https://murex.rocks)||
|Terminal|`Rio`|[https://github.com/raphamorim/rio](https://github.com/raphamorim/rio)||
|Terminal|`Contour`|[https://github.com/contour-terminal/contour](https://github.com/contour-terminal/contour)||
|Terminal|`G`|[https://github.com/equationzhao/g](https://github.com/equationzhao/g)||
|Terminal|`Lf`|[https://github.com/gokcehan/lf](https://github.com/gokcehan/lf)||

## KDE extensions

- `Panel Colorizer`
  - [https://store.kde.org/p/2130967/](https://store.kde.org/p/2130967)
  - [https://github.com/luisbocanegra/plasma-panel-colorizer](https://github.com/luisbocanegra/plasma-panel-colorizer)
- `Applet Appgrid`
  - [https://appgrid.xarbit.dev/](https://appgrid.xarbit.dev/)
  - [https://github.com/xarbit/plasma6-applet-appgrid](https://github.com/xarbit/plasma6-applet-appgrid)
  - 无法通过`store.kde`安装
- `Punchi Dock`
  - [https://store.kde.org/p/2364290](https://store.kde.org/p/2364290)
  - [https://github.com/PunchiSoft/punchi-dock-remastered](https://github.com/PunchiSoft/punchi-dock-remastered)
- `FlexHub`
  - [https://store.kde.org/p/2238525](https://store.kde.org/p/2238525)
  - [https://github.com/zayronxio/Plasma.Flex.Hub/](https://github.com/zayronxio/Plasma.Flex.Hub/)
- `Mike Monitor`
  - [https://store.kde.org/p/2364347](https://store.kde.org/p/2364347)
  - [https://github.com/MikeDevQH/plasma6-widget-monitor](https://github.com/MikeDevQH/plasma6-widget-monitor)
- `Mike Timestats`
  - [https://store.kde.org/p/2363692](https://store.kde.org/p/2363692)
  - [https://github.com/MikeDevQH/plasma6-widget-timestats](https://github.com/MikeDevQH/plasma6-widget-timestats)
- `Custom Calendar and Clock Widget`
  - [https://store.kde.org/p/2367412](https://store.kde.org/p/2367412)
  - [https://github.com/Dreb1n/custom-calendar-widget](https://github.com/Dreb1n/custom-calendar-widget)
- `Smart Video Wallpaper`
  - [https://store.kde.org/p/2139746](https://store.kde.org/p/2139746)
  - [https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn)
  - 动态视频壁纸 [https://wallpaperwaifu.com/](https://wallpaperwaifu.com/)

## Get start

```shell
ln -s ~/<OsPreferences>/profile ~/.profile
ln -s ~/<OsPreferences>/murex_profile ~/.murex_profile
ln -s ~/<OsPreferences>/config/g ~/.config/g
ln -s ~/<OsPreferences>/config/lf ~/.config/lf
ln -s ~/<OsPreferences>/config/murex ~/.config/murex
ln -s ~/<OsPreferences>/config/pypoetry ~/.config/pypoetry
ln -s ~/<OsPreferences>/config/joplin-desktop/* ~/.config/joplin-desktop/
ln -s ~/<OsPreferences>/config/trae/keybindings.json ~/.config/Trae/User/keybindings.json
ln -s ~/<OsPreferences>/config/trae/settings.json ~/.config/Trae/User/settings.json
```

## About

### Rio

#### Q&A

- `ssh`连接退格异常：写`export TERM=xterm-256color`到`.bashrc`中

### Trae

#### Extension

- `Lofoten Vscode Theme`
  - [https://github.com/prisvrax/lofoten-vscode-theme/](https://github.com/prisvrax/lofoten-vscode-theme)
  - based on `Mohd Zaid`'s `Kiro Theme`
- `Lofoten Vscode Icons`
  - [https://github.com/lokalius/lofoten-vscode-icons/](https://github.com/lokalius/lofoten-vscode-icons)
  - based on `Comdec`'s `Simple Icons`

|插件|链接|作者|描述|
| -------------------------| -----------------------------| -----------------| -----------------|
|`Pylance`|[https://marketplace.visualstudio.com/items?itemName=ms-python.vscode-pylance](https://marketplace.visualstudio.com/items?itemName=ms-python.vscode-pylance)|`Microsoft`|`python` LSP|

#### VSIX Download in Browser

```javascript
(function gainVscVsix() {
  const scriptEle = document.querySelector('.jiContent');
  const { "Resources": { PublisherName, ExtensionName, Version } } = JSON.parse(scriptEle.textContent);
  const reap = `https://marketplace.visualstudio.com/_apis/public/gallery/publishers/${PublisherName}/vsextensions/${ExtensionName}/${Version}/vspackage`;
  console.info(reap);
})()
```
