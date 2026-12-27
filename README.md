# mpr
mpr 是一个mpv插件，它帮你快速的找到昨天晚上看的那一集电视剧

## Install

你需要先开启mpv的播放

编辑 mpv 配置文件（默认 `~/.config/mpv/mpv.conf`）
```ini
save-watch-history=yes
save-position-on-quit=yes
```

在项目目录运行以下命令用以安装这个插件，然后重启 mpv。

```sh
install -Dm644 mpr.lua "${XDG_CONFIG_HOME:-$HOME/.config}/mpv/scripts/mpr.lua"
```

## Usage 
依次按 **g、j** 即可打开历史列表，列表按照剧集的名字从新到旧依次排列，输入文字可以搜索，**Enter** 播放，**Esc** 退出。
