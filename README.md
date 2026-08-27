# Through the Scenery（穿过风景）
>本模组仅供Balatro玩家学习娱乐，**禁止商用**；
>基于本项目的二次分发请联系原作者。
## 写在前面
模组作者： **FireFish**
模组包含：15 张"风景"主题小丑牌。
模组定位：轻量级 类原版 精良绘图
- 模组 ID：`ThroughTheScenery`
- 前缀：`scenery`
- 支持语言：简体中文（`zh_CN`）+ English（`en-us`）
- 版本：1.0.0
- 本模组在smods-1.0.0-beta-1814a环境下完成全部测试

## 小丑列表（15 张）

| # | 名称 | ID | 品质 | 售价 | 效果 |
|---|------|----|------|------|------|
| 1 | 钟楼 / Clock Tower | `j_clock_joker` | 罕见 | $6 | 盲注中，每打出过一种点数的计分牌 +20 筹码；击败盲注重置 |
| 2 | 大金字塔 / Great Pyramid | `j_pyramid_joker` | 罕见 | $7 | 回合结束 X0.5 倍率成长；商店购买付费货物时重置 |
| 3 | 古村 / Ancient Village | `j_village_joker` | 普通 | $6 | 打出的牌型与上一手相同时，永久 +10 筹码 |
| 4 | 丹霞 / Danxia | `j_danxia_joker` | 稀有 | $8 | 计分牌每包含一种（除高牌外）牌型，本手 X0.5 倍率 |
| 5 | 熔岩湖 / Lava Lake | `j_lava_joker` | 稀有 | $7 | 打出的黄金牌/钢铁牌视为玻璃牌|
| 6 | 延误保险 / Flight Delay Insurance | `j_insurance_joker` | 罕见 | $7 | 每张不计分的牌，1/2 概率 +$1 |
| 7 | 机上糕点 / In-Flight Pastry | `j_pastry_joker` | 罕见 | $5 | 回合结束获得当前数值的钱；每 $1 利息永久减 $2，减到 0 被吃光 |
| 8 | 伦敦之眼 / London Eye | `j_london_joker` | 罕见 | $5 | 重新触发所有计分的和留在手中的随机花色牌；每次出牌后换花色 |
| 9 | 纪念品票根 / Souvenir Ticket | `j_souvenir_joker` | 普通 | $5 | 补充包的候选目标 +2 |
| 10 | 晨昏线 / Terminator | `j_terminator_joker` | 罕见 | $6 | 奇数回合：第一张计分牌在计分后获得随机强化或蜡封；偶数回合：生成第一手牌对应的星球牌 |
| 11 | 花穹 / Flower Dome | `j_dome_joker` | 普通 | $5 | 计分牌中每有一种（去重）花色，永久 +0.25 倍率 |
| 12 | 阿特拉斯 / Atlas | `j_atlas_joker` | 罕见 | $6 | 使用非负片星球牌时，1/4 概率生成一张负片星球牌 |
| 13 | 彩虹 / Rainbow | `j_rainbow_joker` | 普通 | $5 | 每回合第一次弃牌是单独一张 7 时，赋予其多彩版本 |
| 14 | 取景框 / Viewfinder | `j_view_joker` | 罕见 | $6 | 每售出 4 张小丑牌，获得 1 个小丑标签（Buffoon Tag） |
| 15 | 鱼尾狮 / Merlion | `j_merlion_joker` | 普通 | $4 | JQKA2、QKA23、KA234 也可以构成顺子 |

## 解锁条件

以下 5 张小丑默认锁定，达成条件后解锁：

| 小丑 | 解锁条件 |
|------|---------|
| 钟楼 | 在一个盲注内打出 10 种不同点数的牌 |
| 大金字塔 | 连续 2 个回合未在商店购买任何付费货物 |
| 古村 | 一个盲注内连续打出 2 手相同牌型 |
| 丹霞 | 打出一种隐藏牌型（五条 / 同花五条 / 同花葫芦） |
| 熔岩湖 | 将一张黄金牌或钢铁牌变为玻璃牌 |

**另外标注：**“机上糕点”需满足“本局某回合利息曾达到过 $5”才会在这一局的商店内出现。

## 安装

1. 确保已安装 Lovely 和 Steamodded（≥ 1.0.0~ALPHA-1225a，推荐 1814a+）。
2. 把整个 `ThroughTheScenery` 文件夹复制到 Balatro 存档目录下的 `Mods` 文件夹。
3. 启动游戏即可。

## 蓝图 / 头脑风暴兼容性

- **可复制**（`blueprint_compat = true`）：钟楼、大金字塔、古村、丹霞、延误保险、伦敦之眼、纪念品票根、晨昏线、阿特拉斯、花穹。
- **不可复制**（`blueprint_compat = false`）：熔岩湖、机上糕点、彩虹、取景框、鱼尾狮。

## 文件结构

```
ThroughTheScenery/
├── ThroughTheScenery.json      # 模组清单
├── ThroughTheScenery.lua       # 主代码（15 张小丑 + 全局钩子）
├── localization/
│   ├── en-us.lua               # 英文文本
│   └── zh_CN.lua               # 简体中文文本
├── assets/
│   ├── 1x/                     # 15 张贴图（1 倍）
│   └── 2x/                     # 15 张贴图（2 倍）
└── README.md
```

## 写在后面
这是喷火鱼同学第一次制作模组，如有任何问题或意见可以积极反馈！我将认真听取指导！
希望大家可以有开心的游玩体验~
