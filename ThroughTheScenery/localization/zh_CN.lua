return {
    descriptions = {
        Joker = {
            j_clock_joker = {
                name = "钟楼",
                text = {
                    "盲注中，每打出过一种",
                    "点数的计分牌，这张牌",
                    "获得 {C:chips}+#1#{} 筹码，",
                    "击败盲注时重置",
                    "{C:inactive}(当前 {C:chips}+#2#{C:inactive} 筹码)"
                },
                unlock = {
                    "在一个盲注内打出",
                    "{C:attention}10{}种不同点数的牌"
                }
            },
            j_pyramid_joker = {
                name = "大金字塔",
                text = {
                    "回合结束时，这张小丑牌",
                    "获得 {X:mult,C:white} X#1# {} 倍率，",
                    "在商店购买付费货物时重置",
                    "{C:inactive}(当前 {X:mult,C:white} X#2# {} 倍率)"
                },
                unlock = {
                    "连续 {C:attention}2{} 个回合未在",
                    "商店购买任何付费货物"
                }
            },
            j_village_joker = {
                name = "古村",
                text = {
                    "当打出的牌型与上一手相同时，",
                    "这张小丑牌获得 {C:chips}+#1#{} 筹码",
                    "{C:inactive}(上一手：{C:attention}#3#{C:inactive})",
                    "{C:inactive}(当前 {C:chips}+#2#{C:inactive} 筹码)"
                },
                unlock = {
                    "一个盲注内连续打出",
                    "{C:attention}2 {}手相同牌型"
                }
            },
            j_danxia_joker = {
                name = "丹霞",
                text = {
                    "计分牌中每包含一种除",
                    "{C:attention}高牌{}外的牌型，",
                    "这手牌获得 {X:mult,C:white} X#1# {} 倍率",
                    "{C:inactive}(当前 {X:mult,C:white} X#2# {} 倍率)"
                },
                unlock = {
                    "打出一种{C:attention}隐藏牌型{}"
                }
            },
            j_lava_joker = {
                name = "熔岩湖",
                text = {
                    "打出的{C:attention}黄金牌{}和",
                    "{C:attention}钢铁牌{}被视为",
                    "{C:attention}玻璃牌{}"
                },
                unlock = {
                    "将一张{C:attention}黄金牌{}或",
                    "{C:attention}钢铁牌{}变为",
                    "{C:attention}玻璃牌{}"
                }
            },
            j_insurance_joker = {
                name = "延误保险",
                text = {
                    "打出的牌中，每张{C:attention}不计分{}的牌，",
                    "有{C:green}#1#/#2#{} 概率 获得{C:money}$#3#{}"
                }
            },
            j_pastry_joker = {
                name = "机上糕点",
                text = {
                    "回合结束时，获得{C:money}$#1#{}，",
                    "每赚取{C:money}$1{}利息",
                    "会使这个金额减少{C:money}$#2#{}。"
                }
            },
            j_london_joker = {
                name = "伦敦之眼",
                text = {
                    "重新触发所有计分的和",
                    "留在手中的{V:1}#1#{}牌，",
                    "每次出牌后改变花色"
                }
            },
            j_souvenir_joker = {
                name = "纪念品票根",
                text = {
                    "补充包的候选目标",
                    "{C:attention}+#1#{}"
                }
            },
            j_terminator_joker = {
                name = "晨昏线",
                text = {
                    "奇数回合：回合内打出的",
                    "{C:attention}第一张计分牌{}在计分后获得",
                    "随机的{C:attention}强化{}或{C:attention}蜡封{}",
                    "偶数回合：生成第一手牌",
                    "对应的{C:attention}星球牌{}",
                    "{C:inactive}（必须要有空位）"
                }
            },
            j_dome_joker = {
                name = "花穹",
                text = {
                    "打出的牌中每有一种",
                    "花色计分，这张小丑牌",
                    "获得 {C:mult}+#1#{} 倍率",
                    "{C:inactive}(当前 {C:mult}+#2#{C:inactive} 倍率)"
                }
            },
            j_atlas_joker = {
                name = "阿特拉斯",
                text = {
                    "使用非{C:dark_edition}负片{}",
                    "{C:attention}星球牌{}时，有",
                    "{C:green}#1#/#2#{} 概率生成",
                    "一张 {C:dark_edition}负片{} {C:attention}星球牌{}"
                }
            },
            j_rainbow_joker = {
                name = "彩虹",
                text = {
                    "如果每回合的第一次弃牌",
                    "是单独一张 {C:attention}7{},",
                    "则赋予其 {C:dark_edition}多彩{} 版本"
                }
            },
            j_view_joker = {
                name = "取景框",
                text = {
                    "每售出 {C:attention}#1#{} 张",
                    "小丑牌，获得 1 个",
                    "{C:attention}小丑标签{}",
                    "{C:inactive}(当前 {C:attention}#2#{C:inactive}/#1#)"
                }
            },
            j_merlion_joker = {
                name = "鱼尾狮",
                text = {
                    "{C:attention}JQKA2{}、{C:attention}QKA23{}、",
                    "{C:attention}KA234{} 也可以",
                    "构成{C:attention}顺子{}"
                }
            }
        }
    },
    misc = {
        v_dictionary = {
            a_pastry_dollars_minus = "-$#1#"
        },
        dictionary = {
            k_viewfinder_tag = "获得标签！"
        }
    }
}
