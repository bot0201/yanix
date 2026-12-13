# English TPA（英文传送请求）附属数据包

> 中文 TPA 系统（`misc:tpa`）的英文语言版本，作为 [Yanix](../README.md) 的**可切换启用附属包**运行。

## 功能

- `/trigger tpaen_tpa set <UID>` —— 请求传送到对方身边
- `/trigger tpaen_tpahere set <UID>` —— 请求对方传送到你身边
- `/trigger tpaen_cancel set 1` —— 取消自己发出的请求
- `/trigger tpaen_back set 1` —— 返回上一次传送前的位置
- 请求通过原版对话框（dialog）图形化接受 / 拒绝
- 由附属包管理器提供软开关：可在雪球菜单「附属包」列表中一键启用 / 禁用

## 前置依赖

- 必须先安装 [Yanix 主数据包](../README.md#下载)，且二者需同时加载。
- 该附属包复用了主包提供的 `uid` / `db` 计分板、`lib:tools/match_uid` 工具函数以及 `misc:tpa` storage，**不能脱离主包单独运行**。

## 安装步骤

1. 将本 `tpa_english` 文件夹整体复制到服务器世界文件夹内的 `datapacks` 目录下，与 `yanix` 主数据包同级。
2. 在服务器控制台输入 `/reload`（或重启服务器）重新加载数据包。
3. 手持雪球打开菜单，进入「附属包」列表，找到 `English TPA` 并点击启用。
   - 由于附属包默认处于禁用状态，必须先在菜单中启用后才能使用上述 `/trigger` 指令。

## 目录结构

```
tpa_english/
├── pack.mcmeta
├── data/
│   ├── main/
│   │   └── tags/function/affiliated/   # 合并进主包的附属包生命周期钩子
│   │       ├── init.json                #   -> #main:affiliated/init
│   │       ├── tick_2.json              #   -> #main:affiliated/tick_2
│   │       └── pack/menu.json           #   -> #main:affiliated/pack/menu
│   └── tpa_english/
│       ├── function/                    # 业务逻辑
│       │   ├── init.mcfunction          # 注册附属包 + 触发器 + 状态计分板
│       │   ├── tick.mcfunction          # 附属包切换 + 启用门控
│       │   ├── tick_enabled.mcfunction  # 触发器分发 + 对话框 + 超时
│       │   ├── pack_menu.mcfunction     # 雪球菜单入口
│       │   ├── req/                     # 请求建立流程
│       │   ├── back/                    # 返回点记录与传送
│       │   └── ...                      # 接受/拒绝/取消/超时/对话框
│       └── dialog/                      # 英文版原版对话框
│           ├── tpa_menu.json
│           └── tpa_receive.json
```

## 设计说明

- 遵循 [附属包 API](../docs/index.md) 规范：通过 `#main:affiliated/init`、`#main:affiliated/tick_2`、`#main:affiliated/pack/menu` 三个钩子接入主包生命周期，不直接使用 `#minecraft:load` / `#minecraft:tick`。
- 业务逻辑以 `#tpa_english pack_enabled` 计分板门控，禁用时完全不运行，实现软开关。
- 触发器统一通过 `main:affiliated/trigger/register` 与 `main:affiliated/trigger/handle` 注册和分发。
- 与主包中文 TPA 共享 `misc:tpa` storage 中的返回点，两侧记录的返回点互通。