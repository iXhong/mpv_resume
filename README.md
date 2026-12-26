# mpr

在 mpv 里依次按 **g、j** 打开「Continue Watching」。输入关键词筛选，↑↓ 选择，Enter 播放选中的单集，Esc 返回。mpv 原有的 Ctrl+h 和 g h 保持不变。

## 安装

适用于 Linux，已在 mpv 0.42 测试。插件只使用 mpv 内置的 Lua 和菜单。

```sh
./install.sh --enable-history
```

重启 mpv。安装脚本将 mpr.lua 复制到 ~/.config/mpv/scripts/。加上 --enable-history 会在 mpv.conf 中启用 save-watch-history=yes，mpv 会把播放路径、网址和时间等信息写入本机历史。若自行管理配置，直接运行 ./install.sh 即可。要记住退出时的进度，请在 mpv.conf 中开启 save-position-on-quit=yes。

若本地有从旧版导出的 .mpr-legacy.jsonl，首次安装可加 --import 将其复制到默认历史位置。已有历史文件时跳过导入。导出文件含个人路径，已加入 .gitignore，导入后可删除。

从桌面启动 mpv，或在终端运行 `mpv --idle=yes --force-window=yes` 打开空窗口。

## 工作方式

按键时读取 mpv 的 watch-history-path，按写入顺序从新到旧显示本地视频。识别 The.Wire.S02E08 这类文件名，并尝试合并同一部剧的季目录。未识别出季集号时，每个目录保留最近打开的一个视频。菜单显示最近打开的文件，即使已经看完也不会自动跳到下一集。进度恢复由 mpv 负责。

可在 input.conf 中绑定其他按键，例如 `g-J script-binding mpr/resume`。删除 scripts/mpr.lua 即可卸载，历史和 mpv 配置会保留。
