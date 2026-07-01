# GDD

## Playable Loop

玩家在可爱马卡龙甜点世界中操控原创主角进行经典横版平台跳跃。每关从安全出生点开始，玩家通过左右移动、跳跃、收集星星糖、避开坑洞和 SweetSlug 敌人，最终抵达马卡龙拱门或甜点终点门通关。Demo 包含 3 个短关卡，每关 60-120 秒，难度和节奏逐步提升。

第 1 关“奶油草地”教学基础移动、跳跃、收集和终点。第 2 关“糖霜浮岛”加入移动平台、坑洞和更明显的跳跃节奏。第 3 关“马卡龙城堡入口”组合敌人、平台、移动平台和收集路线，作为 demo 小高潮。

## Win Loss Or Exit

玩家触碰当前关卡的终点门即通关。第 1 关通关进入第 2 关，第 2 关通关进入第 3 关，第 3 关通关显示 demo 完成结算，并允许返回主菜单或重新开始。

玩家掉入危险区域、碰到敌人或触碰 hazard 会扣血并重生到当前关卡出生点或最近安全点。生命耗尽进入失败面板。玩家可以通过 restart 重开当前关卡，通过 pause 打开暂停菜单，通过 quit 退出游戏或返回主菜单。

## Levels

### Level 01: 奶油草地

- 目标：教学移动、跳跃、收集、避开敌人、抵达终点。
- 内容：平缓地形、低台阶、宽平台、8-12 个星星糖、1-2 个 SweetSlug、1 个安全练习坑、马卡龙拱门终点。
- 验收：新玩家不看说明也能在 1-2 分钟内通关；第一次敌人出现前有安全空间；第一次跳跃失败不会立刻结束游戏。

### Level 02: 糖霜浮岛

- 目标：加入平台节奏和移动平台。
- 内容：悬浮平台、2-3 个移动平台、10-15 个星星糖、2-3 个 SweetSlug、明显坑洞、糖霜云和甜点远景。
- 验收：移动平台稳定；掉落后快速重试；收集路线有轻微挑战但不阻塞通关。

### Level 03: 马卡龙城堡入口

- 目标：组合前两关机制，形成 demo 小高潮。
- 内容：平台组合、移动平台、3-4 个 SweetSlug、12-18 个星星糖、1 段连续跳跃挑战、终点彩带和星星粒子。
- 验收：难度高于前两关但适合普通玩家；死亡后重开成本低；通关后显示 demo 完成结算。

## Mechanics

| ID | 机制 | 玩家操作 | 系统响应 | 可见反馈 | 验收证据 |
| --- | --- | --- | --- | --- | --- |
| M-001 | 横向移动 | 按 move_left / move_right | Player 使用 CharacterBody2D 水平加速、减速、翻转朝向 | 主角跑步动画、朝向翻转、Camera2D 跟随 | 键盘输入可移动；角色不穿墙；镜头跟随稳定 |
| M-002 | 跳跃与下落 | 按 jump | Player 获得向上速度，受重力下落，可落回平台 | jump/fall/landing 动画、跳跃尘土、落地小云 | 可完成每关主要跳跃；落地状态正确恢复 |
| M-003 | 收集星星糖 | 触碰 StarCandy | 收集物计数增加并从关卡移除 | 星星闪光、收集音效、HUD 计数更新 | 每关收集物可拾取；HUD 数字准确 |
| M-004 | SweetSlug 敌人巡逻 | 避开或从上方踩中敌人 | 敌人在平台上左右巡逻；侧面碰撞伤害玩家；上方踩中消灭敌人 | 敌人爬行动画、被踩压扁/消失、玩家反弹 | 敌人不掉出巡逻区域；踩踏和受伤判定可区分 |
| M-005 | 危险区域与受伤 | 掉入坑洞或碰到 hazard / 敌人 | 玩家扣血，短暂无敌，重生到安全点；生命为 0 时失败 | 受伤闪烁、心形 HUD 减少、失败面板 | 掉落、碰撞、生命耗尽流程可重复验证 |
| M-006 | 移动平台 | 跳到移动平台上 | 平台沿预设路径移动并携带玩家 | 平台平滑移动，玩家站立不抖动 | 第 2、3 关移动平台稳定，不穿模 |
| M-007 | 终点门通关 | 触碰 GoalDoor | 当前关卡结算；进入下一关或 demo 完成界面 | 终点门亮起、彩带/星星粒子、胜利音效、结果面板 | 3 个关卡都能触发通关；第 3 关显示 demo 完成 |
| M-008 | 暂停、重开、退出 | 按 pause / restart / quit 或点击 UI | 暂停菜单打开；当前关卡重开；返回菜单或退出 | 暂停面板、按钮反馈、场景切换 | pause、restart、quit 在菜单和关卡中可达 |
| M-009 | HUD 与结算 | 游玩、收集、受伤、通关 | HUD 同步生命、收集数、关卡名；结算展示通关状态 | 顶部心形、星星糖计数、Level 标签、ResultPanel | UI 可读；不遮挡关键平台和角色 |
| M-010 | 美术与音效反馈 | 执行核心动作 | 播放对应动画、粒子、音效和背景音乐 | 马卡龙风格统一，无灰盒或临时素材 | 画面无占位符；素材质量达到 confirmed style 标准 |

## Scene And Script Boundaries

- `scenes/Main.tscn`：启动入口，加载菜单和关卡。
- `scenes/Menu.tscn`：开始、关卡入口、退出。
- `scenes/levels/Level01_CreamMeadow.tscn`：第 1 关。
- `scenes/levels/Level02_FrostingIslands.tscn`：第 2 关。
- `scenes/levels/Level03_MacaronGate.tscn`：第 3 关。
- `scenes/player/Player.tscn` + `scripts/player/PlayerController.gd`：主角移动、跳跃、受伤、死亡、胜利状态。
- `scenes/enemies/SweetSlug.tscn` + `scripts/enemies/SweetSlug.gd`：敌人巡逻、伤害、被踩。
- `scenes/pickups/StarCandy.tscn` + `scripts/pickups/StarCandy.gd`：收集物。
- `scripts/levels/LevelController.gd`：关卡状态、出生点、生命、收集、胜负。
- `scripts/levels/MovingPlatform.gd`：移动平台路径。
- `scripts/levels/GoalDoor.gd`：通关触发。
- `scripts/ui/HUD.gd`、`PauseMenu.gd`、`ResultPanel.gd`：UI 状态。
- `scripts/autoload/GameState.gd`、`SceneLoader.gd`、`AudioManager.gd`：全局状态、场景切换、音频。

## Visual Acceptance

- 目标质量以 `references/confirmed_style.png` 为准。
- 不允许灰盒、纯色方块、测试字体、临时按钮或低质量素材作为最终可见内容。
- 前景平台、敌人、收集物、终点和 HUD 必须在马卡龙配色下保持清晰可读。
- 不使用马里奥、Nintendo 或其他可识别 IP 的角色、砖块、管道、问号块、音效或图形元素。

## Test And Review Plan

- 手动通关：键盘完整通关 3 个关卡。
- 输入验证：move_left、move_right、jump、pause、restart、quit 都可触发。
- 关卡验证：无出生即死、无无路可走、无平台穿透、无镜头遮挡。
- 机制验证：收集、受伤、踩敌人、掉落、移动平台、终点门、重开、暂停、退出都可重复触发。
- 视觉验证：截图对照 `references/confirmed_style.png`，确认无占位符、UI 可读、风格统一。
