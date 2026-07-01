# GAME-SPEC

## Summary
做一个完整可体验的 Godot 4 2D 横版跳跃 demo，经典平台跳跃核心体验，3 个短关卡，可爱马卡龙甜点世界风格，目标画面质量参考已生成的完整游戏截图概念图，禁止占位符和低质量素材

## Player Controls
Godot Input Map：move_left、move_right、jump、pause、restart、quit；键盘可完整游玩

## Core Loop
玩家操控原创可爱主角在横版关卡中移动和跳跃，收集星星糖或马卡龙币，避开坑洞和敌人，必要时踩敌人，抵达每关终点门；3 关逐步提升平台节奏

## System Response
角色有跑、跳、下落、落地、受伤、死亡、胜利反馈；收集物播放闪光和音效；敌人巡逻、碰撞伤害、被踩消失；掉落或受伤触发扣血/重生；终点触发通关结算和关卡切换

## Win Condition
每关到达马卡龙拱门或甜点终点门即通关；第 3 关通关后显示 demo 完成结算，可返回菜单或重新开始

## Loss Condition
生命耗尽、掉入危险区域或连续失败后进入失败/重开流程；玩家可快速重开当前关卡

## Visible Feedback
高质量 2D 手绘卡通马卡龙风格画面；HUD 显示生命、收集数量、关卡；跳跃尘土、落地云、受伤闪烁、收集闪光、通关彩带/星星粒子、音效和背景音乐

## P0 Requirements
- Godot 4 2D 项目
- GDScript 实现核心逻辑
- 3 个可通关关卡
- 直接角色控制
- 可见核心反馈
- 胜利失败重开退出可达
- 无占位素材
- 素材质量达到目标概念图标准

## P1 Requirements
- 移动平台
- 1 种巡逻敌人 SweetSlug
- 统一 TileSet
- 开始菜单
- HUD
- 暂停菜单
- 通关结算

## P2 Requirements
- 更多敌人类型
- Boss
- 商店
- 技能树
- 复杂剧情

## Non Goals
- 不做马里奥 IP 复刻或使用 Nintendo 相关素材
- 不做 3D、多人、联网、商店、技能树、Boss 或复杂剧情
- 不使用灰盒、纯色方块、测试 UI 或临时低质量素材作为最终可见内容

## Acceptance Evidence
- 3 个关卡都能键盘完整通关
- 每关失败重开和通关流程可达
- Godot verify/evaluate 通过
- 画面无占位符
- UI 可读
- 关卡无出生即死/无路可走/平台穿透/镜头遮挡问题
