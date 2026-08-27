--[[
    Through the Scenery (穿过风景)

    15 张自制小丑合集（作者 FireFish）：
      1. 钟楼 Clock Tower        —— 盲注内每打出一种点数的计分牌 +20 筹码，击败盲注重置
      2. 大金字塔 Great Pyramid   —— 回合结束 X0.5 成长，商店买付费货物重置
      3. 古村 Ancient Village     —— 牌型与上一手相同则永久 +10 筹码
      4. 丹霞 Danxia             —— 计分牌每含一种（除高牌）牌型，本手 X0.5 倍率
      5. 熔岩湖 Lava Lake        —— 金/钢牌计分时视为玻璃牌（X2 + 1/4 碎裂）
      6. 延误保险 Flight Delay Insurance —— 每张不计分牌 1/2 概率 +$1
      7. 机上糕点 In-Flight Pastry —— 回合结束拿钱，每 $1 利息永久减 $2，减到 0 吃光
      8. 伦敦之眼 London Eye      —— 重触发随机花色牌，每次出牌后换花色
      9. 纪念品票根 Souvenir Ticket —— 补充包候选目标 +2
     10. 晨昏线 Terminator       —— 奇数回合第一张计分牌随机强化/蜡封；偶数回合生成星球牌
     11. 花穹 Flower Dome        —— 每有一种花色计分 +0.25 倍率（永久成长）
     12. 阿特拉斯 Atlas          —— 使用非负片星球牌时 1/4 概率生成负片星球牌
     13. 彩虹 Rainbow            —— 每回合第一次弃牌是单独一张 7 → 赋予多彩
     14. 取景框 Viewfinder       —— 每售出 4 张小丑牌获得 1 个小丑标签
     15. 鱼尾狮 Merlion          —— JQKA2/QKA23/KA234 也可构成顺子

    完整 ID 保持各原模组不变（prefix_config.key = false + 完整 key），
    本地化用独立 localization/en-us.lua 与 zh_CN.lua。
]]

-- ============ 图集（15 张，key 保持原样，自动加模组前缀） ============
SMODS.Atlas { key = "clock", path = "ClockTower.png", px = 71, py = 95 }
SMODS.Atlas { key = "pyramid", path = "Pyramid.png", px = 71, py = 95 }
SMODS.Atlas { key = "village", path = "Village.png", px = 71, py = 95 }
SMODS.Atlas { key = "danxia", path = "Danxia.png", px = 71, py = 95 }
SMODS.Atlas { key = "lava", path = "LavaLake.png", px = 71, py = 95 }
SMODS.Atlas { key = "insurance", path = "Insurance.png", px = 71, py = 95 }
SMODS.Atlas { key = "pastry", path = "Pastry.png", px = 71, py = 95 }
SMODS.Atlas { key = "london", path = "LondonEye.png", px = 71, py = 95 }
SMODS.Atlas { key = "souvenir", path = "SouvenirTicket.png", px = 71, py = 95 }
SMODS.Atlas { key = "terminator", path = "Terminator.png", px = 71, py = 95 }
SMODS.Atlas { key = "dome", path = "FlowerDome.png", px = 71, py = 95 }
SMODS.Atlas { key = "atlas", path = "Atlas.png", px = 71, py = 95 }
SMODS.Atlas { key = "rainbow", path = "Rainbow.png", px = 71, py = 95 }
SMODS.Atlas { key = "viewfinder", path = "Viewfinder.png", px = 71, py = 95 }
SMODS.Atlas { key = "merlion", path = "Merlion.png", px = 71, py = 95 }

-- ============ 1. 钟楼 Clock Tower ============
-- 盲注中，每打出过一种点数的计分牌，+20 筹码；击败盲注时重置。
-- 解锁：任意一局一个盲注内打出 10 种不同点数。
SMODS.Joker {
    prefix_config = { key = false },
    key = "j_clock_joker",
    rarity = 2, -- 罕见
    cost = 6,
    atlas = "clock",
    pos = { x = 0, y = 0 },
    blueprint_compat = true,
    perishable_compat = false,
    config = {
        extra = {
            chips = 0,      -- 当前筹码（本轮盲注内成长，击败盲注时重置）
            chip_gain = 20, -- 每种新点数的成长量
            seen_ranks = {} -- 本盲注已见过的点数（base.value 去重）
        }
    },
    loc_vars = function(self, info_queue, card)
        -- 卡面下方小条：列出本盲注已打过的点数（按 2~A 顺序）
        local seen = card.ability.extra.seen_ranks or {}
        local rank_order = { '2', '3', '4', '5', '6', '7', '8', '9', '10', 'Jack', 'Queen', 'King', 'Ace' }
        local seen_texts = {}
        for _, rank in ipairs(rank_order) do
            if seen[rank] then
                seen_texts[#seen_texts + 1] = localize(rank, 'ranks')
            end
        end
        local main_end = nil
        if #seen_texts > 0 then
            main_end = {
                {
                    n = G.UIT.C,
                    config = { align = "bm", minh = 0.4 },
                    nodes = {
                        {
                            n = G.UIT.C,
                            config = { align = "m", colour = G.C.CHIPS, r = 0.05, padding = 0.06 },
                            nodes = {
                                { n = G.UIT.T, config = { text = ' ' .. table.concat(seen_texts, '  ') .. ' ', colour = G.C.UI.TEXT_LIGHT, scale = 0.32 * 0.9 } },
                            }
                        }
                    }
                }
            }
        end
        return {
            vars = { card.ability.extra.chip_gain, card.ability.extra.chips },
            main_end = main_end
        }
    end,
    calculate = function(self, card, context)
        -- 成长：每手牌计分前统计新出现的点数
        if context.before and not context.blueprint then
            local seen = card.ability.extra.seen_ranks
            local new_ranks = 0
            for _, scoring_card in ipairs(context.scoring_hand or {}) do
                if not SMODS.has_no_rank(scoring_card) then
                    local rank = scoring_card.base.value
                    if rank and not seen[rank] then
                        seen[rank] = true
                        new_ranks = new_ranks + 1
                    end
                end
            end
            if new_ranks > 0 then
                card.ability.extra.chips = card.ability.extra.chips + card.ability.extra.chip_gain * new_ranks
                return {
                    message = localize('k_upgrade_ex'),
                    colour = G.C.CHIPS
                }
            end
        end

        -- 重置：击败本轮盲注（未败北、非蓝图）
        if context.end_of_round and context.main_eval and context.game_over == false and not context.blueprint then
            if card.ability.extra.chips > 0 then
                card.ability.extra.chips = 0
                card.ability.extra.seen_ranks = {}
                return {
                    message = localize('k_reset'),
                    colour = G.C.CHIPS
                }
            end
        end

        -- 提供当前筹码值（蓝图可复制当前值）
        if context.joker_main and card.ability.extra.chips > 0 then
            return {
                chips = card.ability.extra.chips
            }
        end
    end,
    unlocked = false,
    check_for_unlock = function(self, args)
        if args.type == 'clock_ten_ranks' then
            return true
        end
    end
}

-- ============ 2. 大金字塔 Great Pyramid ============
-- 回合结束 X0.5 成长，商店买付费货物重置（免费货物不重置）。
-- 解锁：任意一局连续 2 个回合未买任何付费货物。
SMODS.Joker {
    prefix_config = { key = false },
    key = "j_pyramid_joker",
    rarity = 2, -- 罕见
    cost = 7,
    atlas = "pyramid",
    pos = { x = 0, y = 0 },
    blueprint_compat = true,
    perishable_compat = false,
    config = {
        extra = {
            xmult = 1,       -- 当前 X 倍率
            xmult_gain = 0.5 -- 每回合成长量
        }
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.xmult_gain, card.ability.extra.xmult } }
    end,
    calculate = function(self, card, context)
        -- 成长：回合结束（未败北、非蓝图）
        if context.end_of_round and context.main_eval and context.game_over == false and not context.blueprint then
            card.ability.extra.xmult = card.ability.extra.xmult + card.ability.extra.xmult_gain
            return {
                message = localize { type = 'variable', key = 'a_xmult', vars = { card.ability.extra.xmult } }
            }
        end

        -- 重置：商店购买【付费】货物 → X1（免费货物 cost==0 不重置）
        local bought_in_shop = (context.buying_card and context.card and context.card.cost > 0)
            or (context.open_booster and context.card and context.card.from_area == G.shop_booster
                and context.card.cost > 0)
        if bought_in_shop and not context.blueprint then
            if card.ability.extra.xmult > 1 then
                card.ability.extra.xmult = 1
                return {
                    message = localize('k_reset'),
                    colour = G.C.RED
                }
            end
        end

        -- 提供当前 X 倍率（SMODS 自动弹 "X1.5" 并乘算）
        if context.joker_main then
            return {
                xmult = card.ability.extra.xmult
            }
        end
    end,
    unlocked = false,
    check_for_unlock = function(self, args)
        if args.type == 'pyramid_two_rounds_no_purchase' then
            return true
        end
    end
}

-- ============ 3. 古村 Ancient Village ============
-- 打出的牌型与上一手相同时永久 +10 筹码。
-- 解锁：任意一局一个盲注内连续打出 2 手相同牌型。
SMODS.Joker {
    prefix_config = { key = false },
    key = "j_village_joker",
    rarity = 1, -- 普通
    cost = 6,
    atlas = "village",
    pos = { x = 0, y = 0 },
    -- 蓝图/头脑风暴可复制当前 +筹码值（joker_main 返回），成长不被复制
    blueprint_compat = true,
    perishable_compat = false,
    config = {
        extra = {
            chips = 0,      -- 当前筹码（永久成长）
            chip_gain = 10, -- 每次触发的成长量
            last_hand = nil -- 记录的上一手牌型
        }
    },
    loc_vars = function(self, info_queue, card)
        local last = card.ability.extra.last_hand
        return {
            vars = {
                card.ability.extra.chip_gain,
                card.ability.extra.chips,
                last and localize(last, 'poker_hands') or localize('k_none')
            }
        }
    end,
    calculate = function(self, card, context)
        -- 成长判定：当前牌型 == 上一手牌型
        if context.before and not context.blueprint then
            local current = context.scoring_name
            if card.ability.extra.last_hand and current == card.ability.extra.last_hand then
                card.ability.extra.chips = card.ability.extra.chips + card.ability.extra.chip_gain
                return {
                    message = localize('k_upgrade_ex'),
                    colour = G.C.CHIPS
                }
            end
            card.ability.extra.last_hand = current
        end

        -- 提供当前筹码值
        if context.joker_main and card.ability.extra.chips > 0 then
            return {
                chips = card.ability.extra.chips
            }
        end
    end,
    unlocked = false,
    check_for_unlock = function(self, args)
        if args.type == 'village_two_same_hands' then
            return true
        end
    end
}

-- ============ 4. 丹霞 Danxia ============
-- 计分牌每含一种（除高牌）牌型，本手 X0.5 倍率（初始 X1）。
-- 解锁：任意一局打出一种隐藏牌型。
SMODS.Joker {
    prefix_config = { key = false },
    key = "j_danxia_joker",
    rarity = 3, -- 稀有
    cost = 8,
    atlas = "danxia",
    pos = { x = 0, y = 0 },
    blueprint_compat = true,
    config = {
        extra = {
            x_mult_gain = 0.5 -- 每种牌型的成长量（初始 X1）
        }
    },
    loc_vars = function(self, info_queue, card)
        -- 当前倍率（预览）：若手牌有高亮选中的牌，模拟"实际计分牌"再重新判定
        local current_x = 1
        local highlighted = G.hand and G.hand.highlighted
        if highlighted and #highlighted > 0 then
            local full = evaluate_poker_hand(highlighted)
            local scoring = {}
            for _, hand_type in ipairs(G.handlist) do
                if next(full[hand_type] or {}) then
                    scoring = full[hand_type][1] or {}
                    break
                end
            end
            if next(scoring) then
                local hands = evaluate_poker_hand(scoring)
                local count = 0
                for _, hand_type in ipairs(G.handlist) do
                    if hand_type ~= 'High Card' and next(hands[hand_type] or {}) then
                        count = count + 1
                    end
                end
                current_x = 1 + card.ability.extra.x_mult_gain * count
            end
        end
        return { vars = { card.ability.extra.x_mult_gain, current_x } }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            -- 对计分牌重新做牌型判定（SMODS 判定链，自动吃四指/捷径等）
            local hands = evaluate_poker_hand(context.scoring_hand or {})
            local count = 0
            for _, hand_type in ipairs(G.handlist) do
                if hand_type ~= 'High Card' and next(hands[hand_type] or {}) then
                    count = count + 1
                end
            end
            if count > 0 then
                return {
                    x_mult = 1 + card.ability.extra.x_mult_gain * count
                }
            end
        end
    end,
    unlocked = false,
    check_for_unlock = function(self, args)
        if args.type == 'danxia_hidden_hand' then
            return true
        end
    end
}

-- ============ 5. 熔岩湖 Lava Lake ============
-- 金/钢牌计分时视为玻璃牌（X2 计分 + 1/4 碎裂，计入玻璃小丑）。
-- 解锁：任意一局将一张黄金牌或钢铁牌变为玻璃牌。
SMODS.Joker {
    prefix_config = { key = false },
    key = "j_lava_joker",
    rarity = 3, -- 稀有
    cost = 7,
    atlas = "lava",
    pos = { x = 0, y = 0 },
    blueprint_compat = false, -- 蓝图不可复制
    config = {
        extra = {
            Xmult = 2, -- 视为玻璃牌的 X2 倍率
            odds = 4   -- 1/4 碎裂概率
        }
    },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_gold
        info_queue[#info_queue + 1] = G.P_CENTERS.m_steel
        info_queue[#info_queue + 1] = G.P_CENTERS.m_glass
        local numerator, denominator
        if SMODS.get_probability_vars then
            numerator, denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, 'lava')
        else
            numerator = '' .. (G.GAME and G.GAME.probabilities.normal or 1)
            denominator = card.ability.extra.odds
        end
        return { vars = { card.ability.extra.Xmult, numerator, denominator } }
    end,
    calculate = function(self, card, context)
        if context.blueprint then return end

        -- 1) 计分时 X2（金/钢牌）
        if context.individual and context.cardarea == G.play then
            if SMODS.has_enhancement(context.other_card, 'm_gold')
                or SMODS.has_enhancement(context.other_card, 'm_steel') then
                return {
                    x_mult = card.ability.extra.Xmult
                }
            end
        end

        -- 2) 1/4 概率碎掉（金/钢牌；设 shattered → 玻璃小丑计数 + 碎裂动画）
        if context.destroy_card and context.cardarea == G.play
            and (SMODS.has_enhancement(context.destroy_card, 'm_gold')
                or SMODS.has_enhancement(context.destroy_card, 'm_steel')) then
            local rolled
            if SMODS.pseudorandom_probability then
                rolled = SMODS.pseudorandom_probability(card, 'lava', 1, card.ability.extra.odds)
            else
                rolled = pseudorandom('lava') < G.GAME.probabilities.normal / card.ability.extra.odds
            end
            if rolled then
                context.destroy_card.shattered = true
                return { remove = true }
            end
        end
    end,
    unlocked = false,
    check_for_unlock = function(self, args)
        if args.type == 'lava_gold_steel_to_glass' then
            return true
        end
    end
}

-- ============ 6. 延误保险 Flight Delay Insurance ============
-- 打出的牌中每有一张牌不计分，有 1/2 概率获得 $1。
SMODS.Joker {
    prefix_config = { key = false },
    key = "j_insurance_joker",
    rarity = 2, -- 罕见
    cost = 7,
    atlas = "insurance",
    pos = { x = 0, y = 0 },
    -- 显式开启蓝图/头脑风暴兼容（与商人卡/无脸小丑等金钱触发类一致）
    blueprint_compat = true,
    config = { extra = { dollars_per_card = 1, odds = 2 } },
    loc_vars = function(self, info_queue, card)
        -- 概率显示：if 分支双版本（1814a+ 用 SMODS.get_probability_vars，
        -- 0509c 退回原版 Gros Michel / 8 Ball 写法，G.GAME 防御）
        local numerator, denominator
        if SMODS.get_probability_vars then
            numerator, denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, 'insurance')
        else
            numerator = '' .. (G.GAME and G.GAME.probabilities.normal or 1)
            denominator = card.ability.extra.odds
        end
        return { vars = { numerator, denominator, card.ability.extra.dollars_per_card } }
    end,
    calculate = function(self, card, context)
        -- 一手牌计分结束后：找出打出的牌中没参与计分的牌，
        -- 逐张掷 1/2 概率，命中才在牌上弹出 "+$1"
        --（card_eval_status_text 的 dollars 分支自带该牌抖动 + 音效，
        -- 不要额外手动 juice_up，否则会出现两段动画）
        if context.after then
            local full_hand = context.full_hand or {}
            local scoring_hand = context.scoring_hand or {}

            -- 统计不计分牌（按对象身份比对 full_hand 与 scoring_hand）
            local non_scoring_cards = {}
            for _, played in ipairs(full_hand) do
                local is_scoring = false
                for _, scored in ipairs(scoring_hand) do
                    if played == scored then
                        is_scoring = true
                        break
                    end
                end
                if not is_scoring then
                    non_scoring_cards[#non_scoring_cards + 1] = played
                end
            end

            -- 逐张：1/2 概率命中才 +$1（if 分支双版本兼容；
            -- 吃 G.GAME.probabilities.normal，受六六大顺影响）
            for _, ns_card in ipairs(non_scoring_cards) do
                local rolled
                if SMODS.pseudorandom_probability then
                    rolled = SMODS.pseudorandom_probability(card, 'insurance', 1, card.ability.extra.odds)
                else
                    rolled = pseudorandom('insurance') < G.GAME.probabilities.normal / card.ability.extra.odds
                end
                if rolled then
                    SMODS.calculate_effect({ dollars = card.ability.extra.dollars_per_card }, ns_card)
                end
            end
        end
    end
}

-- ============ 7. 机上糕点 In-Flight Pastry ============
-- 回合结束时，获得当前数值的钱；每赚取 1$ 利息，数值永久减少 2$，
-- 减到 0 时被"吃光"销毁。（食物牌机制，参考爆米花 / 冰激凌 / 黑龟豆 / 拉面）
SMODS.Joker {
    prefix_config = { key = false },
    key = "j_pastry_joker",
    rarity = 2, -- 罕见
    cost = 5,
    atlas = "pastry",
    pos = { x = 0, y = 0 },
    blueprint_compat = false, -- 不可被蓝图复制
    eternal_compat = false,   -- 食物牌不能被永恒化（否则永远不会被吃光）
    config = {
        extra = {
            value = 8,         -- 这张牌当前存的钱（永久递减，减到 0 吃光）
            drain = 2,         -- 每 1$ 利息的永久扣除量
            last_interest = 0, -- 本回合利息（calc_dollar_bonus 阶段计算，cash_out 阶段使用）
        }
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.value, card.ability.extra.drain } }
    end,
    -- 结算画面内拿钱：返回当前数值；同时算出本回合利息存入 last_interest
    calc_dollar_bonus = function(self, card)
        -- 计算本回合利息（此时 G.GAME.dollars 还是结算前金额，与原版 evaluate_round 公式一致）
        local interest = 0
        if G.GAME.dollars >= 5 and not G.GAME.modifiers.no_interest then
            interest = G.GAME.interest_amount * math.min(math.floor(G.GAME.dollars / 5), G.GAME.interest_cap / 5)
        end
        card.ability.extra.last_interest = interest

        if card.ability.extra.value > 0 then
            return card.ability.extra.value
        end
    end,
    -- 出现条件（in_pool，与解锁条件不同）：本局游戏中某回合赚取的利息曾达到 $5。
    -- 标记 G.GAME.pastry_interest_5 由下方 add_round_eval_row 钩子记录
    -- （独立于糕点在场，因为糕点可能还没出现在商店）；随 G.GAME 存档。
    in_pool = function(self, args)
        return G.GAME ~= nil and G.GAME.pastry_interest_5 == true
    end
    -- 注意：扣钱/吃光不在 calculate 里做（context.end_of_round 在进入结算画面前触发，
    -- 那时利息还没算，会错误地使用上一回合利息）。见下方 cash_out 钩子。
}

-- ============ 8. 伦敦之眼 London Eye ============
-- 重新触发所有随机花色的牌，每次出牌后花色改变。
SMODS.Joker {
    prefix_config = { key = false },
    key = "j_london_joker",
    rarity = 2, -- 罕见
    cost = 5,
    atlas = "london",
    pos = { x = 0, y = 0 },
    -- 显式开启蓝图/头脑风暴兼容（SMODS.Joker 默认 blueprint_compat = false）
    blueprint_compat = true,
    config = {
        extra = {
            repetitions = 1 -- 该花色牌的重触发次数
        }
    },
    loc_vars = function(self, info_queue, card)
        -- 当前花色（Ancient Joker 同款显示：{V:1} 动态花色 + 颜色）
        -- 收藏栏/主菜单时 current_round 可能不存在，必须防御
        local suit = (G.GAME.current_round and G.GAME.current_round.london_eye_card or {}).suit or 'Spades'
        return {
            vars = {
                localize(suit, 'suits_singular'),
                colours = { G.C.SUITS[suit] }
            }
        }
    end,
    calculate = function(self, card, context)
        -- 重新触发所有当前花色的牌：
        -- 1) 打出并计分的（Sock and Buskin 同款）
        -- 2) 留在手里的（Mime 式：重触发钢牌 X1.5、红蜡封等手牌效果）
        if context.repetition and (context.cardarea == G.play or context.cardarea == G.hand) then
            local suit = (G.GAME.current_round and G.GAME.current_round.london_eye_card or {}).suit or 'Spades'
            if context.other_card:is_suit(suit) then
                return {
                    repetitions = card.ability.extra.repetitions
                }
            end
        end

        -- 出牌结算后：改变花色（每次出牌一手一次；蓝图不改变，否则双倍变化）
        if context.after and not context.blueprint then
            G.GAME.current_round.london_eye_card = G.GAME.current_round.london_eye_card or { suit = 'Spades' }
            local current = G.GAME.current_round.london_eye_card.suit
            local suits = {}
            for _, s in ipairs({ 'Spades', 'Hearts', 'Clubs', 'Diamonds' }) do
                if s ~= current then suits[#suits + 1] = s end
            end
            G.GAME.current_round.london_eye_card.suit = pseudorandom_element(suits,
                'london_eye' .. G.GAME.round_resets.ante)
        end
    end
}

-- ============ 9. 纪念品票根 Souvenir Ticket ============
-- 补充包的候选目标 +2（每张票根 +2，多张叠加；蓝图复制同样 +2）。
-- 效果通过下方 Card:open 钩子实现（打开补充包时改包的 ability.extra）。
SMODS.Joker {
    prefix_config = { key = false },
    key = "j_souvenir_joker",
    rarity = 1, -- 普通（Common）
    cost = 5,
    atlas = "souvenir",
    pos = { x = 0, y = 0 },
    -- 蓝图/头脑风暴兼容：复制票根时同样 +2（hook 里动态统计）
    blueprint_compat = true,
    config = {
        extra = {
            extra_cards = 2 -- 每张票根（含蓝图复制）的候选数加成
        }
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.extra_cards } }
    end
    -- 效果全部在下方 Card:open 钩子里实现（本卡没有 calculate）
}

-- ============ 10. 晨昏线 Terminator ============
-- 奇数回合：回合内第一张计分牌在计分后获得随机强化或蜡封（二选一）；
-- 偶数回合：生成第一手牌对应的星球牌。
SMODS.Joker {
    prefix_config = { key = false },
    key = "j_terminator_joker",
    rarity = 2, -- 罕见
    cost = 6,
    atlas = "terminator",
    pos = { x = 0, y = 0 },
    -- 生成类小丑：蓝图可复制（与 Atlas 一致）
    blueprint_compat = true,
    config = { extra = {} },
    loc_vars = function(self, info_queue, card)
        return { vars = {} }
    end,
    calculate = function(self, card, context)
        -- 偶数回合：第一手牌计分前，生成第一手牌对应的星球牌
        --（生成不改牌，无"石头牌改牌型"或"与麦达斯面具抢时机"问题，保持 before）
        if context.before and G.GAME.current_round.hands_played == 0 and G.GAME.round % 2 == 0 then
            local planet = nil
            for _, v in ipairs(G.P_CENTER_POOLS.Planet) do
                if v.config.hand_type == context.scoring_name then
                    planet = v
                    break
                end
            end
            if planet and #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
                G.GAME.consumeable_buffer = (G.GAME.consumeable_buffer or 0) + 1
                G.E_MANAGER:add_event(Event({
                    func = function()
                        SMODS.add_card {
                            key = planet.key,
                            key_append = 'terminator'
                        }
                        G.GAME.consumeable_buffer = 0
                        return true
                    end
                }))
                return {
                    message = localize('k_plus_planet'),
                    colour = G.C.PURPLE
                }
            end
        end

        -- 奇数回合：第一手牌【计分后】（context.after），第一张计分牌
        -- 获得随机的【增强或蜡封】二选一（用户修订：去掉版本，一次只上一种）。
        -- 规则（用户指定）：
        --   有蜡封没增强 → 一定上增强；
        --   有增强没蜡封 → 单独上蜡封；
        --   都有 / 都无 → 按商店 增强:蜡封 = 2:1 随机上一个。
        -- 计分后改牌（用户确认）：
        --   1) 石头牌问题——计分已结束，改牌不影响本次牌型/计分，下次计分才生效；
        --   2) 与麦达斯面具（before 赋金）等错开时机，无顺序纠纷。
        -- 改变 + 动画都放进 Event：在计分结算动画阶段才真正改牌并播放
        --   抖动/音效（而不是 context.after 回调一触发就同步改牌），
        --   消息在 return 时弹出，与动画衔接。
        if context.after and G.GAME.current_round.hands_played == 0 and G.GAME.round % 2 == 1 then
            local target = (context.scoring_hand or {})[1]
            if target then
                -- 判断目标当前增强/蜡封状态
                local has_enh = next(SMODS.get_enhancements(target)) ~= nil
                local has_seal = target.seal ~= nil
                -- 决定上增强还是蜡封（一次只上一种）
                local want_enh
                if has_seal and not has_enh then
                    want_enh = true  -- 有蜡封没增强 → 一定上增强
                elseif has_enh and not has_seal then
                    want_enh = false -- 有增强没蜡封 → 单独上蜡封
                else
                    -- 都有 / 都无 → 商店 增强:蜡封 = 2:1
                    want_enh = pseudorandom('terminator_choice') < 2 / 3
                end
                -- 在选定类别内掷具体的增强/蜡封：
                -- guaranteed = true 保证必然掷出（类别已由 2:1/补缺决定，不再沿用
                -- 商店基础命中率——增强 40%、蜡封仅 2%，若沿用则蜡封 20 次重掷
                -- 命中率也只有 ~33%，导致"加蜡封经常不触发"；guaranteed 只跳过
                -- 命中判定、仍按池内各类型的权重分布选具体类型）。
                local picked = nil
                if want_enh then
                    picked = SMODS.poll_enhancement({ key = 'std_enhance_' .. G.GAME.round_resets.ante, guaranteed = true })
                else
                    picked = SMODS.poll_seal({ key = 'stdseal_' .. G.GAME.round_resets.ante, guaranteed = true })
                end
                if picked then
                    -- 改牌 + 动画统一放进 Event（计分后的结算动画阶段执行）
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            if want_enh then
                                target:set_ability(G.P_CENTERS[picked])
                            else
                                -- set_seal(seal, silent, immediate)：
                                -- 必须 immediate = true——非静默时 set_seal 自带的
                                -- 抖动/音效走延迟 0.3s 的 Event（card.lua 635-644 行），
                                -- 而计分后目标牌马上会被 draw_from_play_to_discard 移走，
                                -- 延迟动画播放时牌已背面朝下看不见；immediate 让动画
                                -- 在牌还在场上时立即播放（card.lua 629-633 行）。
                                target:set_seal(picked, false, true)
                            end
                            target:juice_up(0.5, 0.3)
                            play_sound('tarot1')
                            return true
                        end
                    }))
                    return {
                        message = localize('k_upgrade_ex'),
                        colour = G.C.PURPLE
                    }
                end
            end
        end
    end
}

-- ============ 11. 花穹 Flower Dome ============
-- 打出的牌中每有一种花色计分，这张小丑牌获得 +0.25 倍率（永久成长）。
SMODS.Joker {
    prefix_config = { key = false },
    key = "j_dome_joker",
    rarity = 1, -- 普通
    cost = 5,
    atlas = "dome",
    pos = { x = 0, y = 0 },
    -- 蓝图/头脑风暴可复制当前 +倍率值（joker_main 返回），成长不被复制
    blueprint_compat = true,
    -- 成长型小丑：不能被"易腐"贴纸 debuff 掉成长（Runner/Castle 等成长小丑均如此）
    perishable_compat = false,
    config = {
        extra = {
            mult = 0,        -- 当前倍率（永久成长）
            mult_gain = 0.25 -- 每花色的成长量
        }
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.mult_gain, card.ability.extra.mult } }
    end,
    calculate = function(self, card, context)
        -- 成长判定：统计计分牌中的花色数
        if context.before and not context.blueprint then
            local suits = {}
            for _, scoring_card in ipairs(context.scoring_hand or {}) do
                -- 石头牌等无花色牌不计入
                if not SMODS.has_no_suit(scoring_card) then
                    -- 遍历 4 种花色调 is_suit()：
                    --   万能牌（has_any_suit）→ 四种全 true → 天然算 4 种（方案 B）；
                    --   模糊小丑（smeared_check）→ 黑桃牌同时算黑桃+梅花（bug 修复）。
                    for _, suit in ipairs({ 'Hearts', 'Diamonds', 'Spades', 'Clubs' }) do
                        if scoring_card:is_suit(suit) then
                            suits[suit] = true
                        end
                    end
                end
            end
            local suit_count = 0
            for _ in pairs(suits) do suit_count = suit_count + 1 end

            if suit_count > 0 then
                card.ability.extra.mult = card.ability.extra.mult + card.ability.extra.mult_gain * suit_count
                return {
                    message = localize('k_upgrade_ex'),
                    colour = G.C.MULT
                }
            end
        end

        -- 提供当前倍率值
        if context.joker_main and card.ability.extra.mult > 0 then
            return {
                mult = card.ability.extra.mult
            }
        end
    end
}

-- ============ 12. 阿特拉斯 Atlas ============
-- 使用非负片星球牌时，有 1/4 概率生成一张负片星球牌。
SMODS.Joker {
    prefix_config = { key = false },
    key = "j_atlas_joker",
    rarity = 2, -- 罕见
    cost = 6,
    atlas = "atlas",
    pos = { x = 0, y = 0 },
    -- 显式开启蓝图/头脑风暴兼容（SMODS.Joker 默认 blueprint_compat = false）
    blueprint_compat = true,
    config = {
        extra = {
            odds = 4 -- 1/4 概率（判定分母，原版概率写法）
        }
    },
    loc_vars = function(self, info_queue, card)
        -- 悬停时显示"负片消耗牌"词条（+1 消耗牌槽位）。
        -- 用原版专用键 e_negative_consumable（原版 Perkeo 同款写法）——
        -- 通用 e_negative 说的是负片小丑的槽位，消耗牌要显示对应的说明。
        info_queue[#info_queue + 1] = { key = 'e_negative_consumable', set = 'Edition', config = { extra = 1 } }
        -- 概率显示：if 分支双版本兼容（G.GAME 防御）
        local numerator, denominator
        if SMODS.get_probability_vars then
            numerator, denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, 'atlas')
        else
            numerator = '' .. (G.GAME and G.GAME.probabilities.normal or 1)
            denominator = card.ability.extra.odds
        end
        return { vars = { numerator, denominator } }
    end,
    calculate = function(self, card, context)
        -- 使用非负片星球牌时，1/4 概率生成一张负片星球牌
        -- 触发条件排除负片星球牌（方案 1，用户确认）：
        --   防止两个"六六大顺"把概率放大到 4/4 后，
        --   用必然生成的负片星球牌再触发自己 → 无限循环。
        -- 不加 not context.blueprint 守卫——"生成类"小丑（原版幻觉 / 8 Ball /
        -- Seance 同款），蓝图复制应同样触发生成。
        if context.using_consumeable and context.consumeable.ability.set == 'Planet'
            and not (context.consumeable.edition and context.consumeable.edition.negative) then
            -- 概率判定：if 分支双版本兼容
            local rolled
            if SMODS.pseudorandom_probability then
                rolled = SMODS.pseudorandom_probability(card, 'atlas', 1, card.ability.extra.odds)
            else
                rolled = pseudorandom('atlas') < G.GAME.probabilities.normal / card.ability.extra.odds
            end
            if rolled then
                G.GAME.consumeable_buffer = (G.GAME.consumeable_buffer or 0) + 1
                G.E_MANAGER:add_event(Event({
                    func = function()
                        SMODS.add_card {
                            set = 'Planet',
                            edition = 'e_negative',
                            key_append = 'atlas' -- 随机种子后缀，可追溯生成来源
                        }
                        G.GAME.consumeable_buffer = 0
                        return true
                    end
                }))
                return {
                    message = localize('k_plus_planet'),
                    colour = G.C.SECONDARY_SET.Planet,
                }
            end
        end
    end
}

-- ============ 13. 彩虹 Rainbow ============
-- 如果每回合的第一次弃牌是单独一张 7，则赋予其多彩（Polychrome）版本。
SMODS.Joker {
    prefix_config = { key = false },
    key = "j_rainbow_joker",
    rarity = 1, -- 普通
    cost = 5,
    atlas = "rainbow",
    pos = { x = 0, y = 0 },
    -- 效果是"改造牌"，不应被蓝图/头脑风暴复制
    blueprint_compat = false,
    config = { extra = {} },
    -- loc_vars：把"多彩"说明卡片塞进信息队列（悬停时显示多彩的效果说明）
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.e_polychrome
        return { vars = {} }
    end,
    calculate = function(self, card, context)
        -- 提示：每回合抽牌后、尚未弃牌前，小丑持续发光（参考 Trading Card/DNA）
        if context.first_hand_drawn then
            local eval = function() return G.GAME.current_round.discards_used == 0 and not G.RESET_JIGGLES end
            juice_card_until(card, eval, true)
        end

        -- 核心触发条件（参考 VanillaRemade Trading Card 的官方写法）：
        --   1. 正处于弃牌流程（context.discard，每张被弃的牌触发一次）
        --   2. 本回合还没弃过牌（discards_used <= 0 = 第一次弃牌）
        --   3. 这次弃牌只有一张牌（#context.full_hand == 1）
        --   4. 这张牌是 7（get_id() == 7，J=11 Q=12 K=13 A=14）
        if context.discard and not context.blueprint
            and G.GAME.current_round.discards_used <= 0
            and #context.full_hand == 1
            and context.full_hand[1]:get_id() == 7
        then
            local target = context.full_hand[1]

            -- 赋予多彩版本（第二个参数 true = 立即应用并播放动画）
            target:set_edition("e_polychrome", true)
            target:juice_up(0.4, 0.6)

            return {
                -- 消息文字取本地化的多彩名称（保证多语言）
                message = localize { type = 'name_text', set = 'Edition', key = 'e_polychrome' },
                colour = G.C.FILTER,
                delay = 0.4
            }
        end
    end
}

-- ============ 14. 取景框 Viewfinder ============
-- 每售出 4 张小丑牌，获得 1 个小丑标签（Buffoon Tag）。
SMODS.Joker {
    prefix_config = { key = false },
    key = "j_view_joker",
    rarity = 2, -- 罕见
    cost = 6,
    atlas = "viewfinder",
    pos = { x = 0, y = 0 },
    blueprint_compat = false, -- 计数器效果不可被蓝图复制
    config = {
        extra = {
            threshold = 4, -- 每售出 4 张小丑牌
            sold = 0,      -- 已售出计数（跨回合保留在卡上）
        }
    },
    loc_vars = function(self, info_queue, card)
        -- 在侧边栏解释"小丑标签"（Buffoon Tag：下次选盲注时免费小丑牌包）
        info_queue[#info_queue + 1] = G.P_TAGS['tag_buffoon']
        return { vars = { card.ability.extra.threshold, card.ability.extra.sold } }
    end,
    calculate = function(self, card, context)
        -- 任意牌被售出时广播触发；只统计被卖的是小丑牌
        if context.selling_card and context.card.ability.set == 'Joker' then
            card.ability.extra.sold = card.ability.extra.sold + 1

            if card.ability.extra.sold >= card.ability.extra.threshold then
                card.ability.extra.sold = 0

                -- 添加"小丑标签"（Buffoon Tag；Diet Cola/Anaglyph 同款写法：事件内 add_tag + 音效）
                G.E_MANAGER:add_event(Event({
                    func = function()
                        add_tag(Tag('tag_buffoon'))
                        play_sound('generic1', 0.9 + math.random() * 0.1, 0.8)
                        return true
                    end
                }))

                return {
                    -- 自定义本地化消息 k_viewfinder_tag（见 localization 文件）
                    message = localize('k_viewfinder_tag'),
                    colour = G.C.FILTER
                }
            end
        end
    end
}

-- ============ 15. 鱼尾狮 Merlion ============
-- JQKA2、QKA23、KA234 也可以构成顺子。
SMODS.Joker {
    prefix_config = { key = false },
    key = "j_merlion_joker",
    rarity = 1, -- 普通
    cost = 4,
    atlas = "merlion",
    pos = { x = 0, y = 0 },
    -- 纯被动小丑：不参与计分触发，不能被蓝图/头脑风暴复制
    blueprint_compat = false
    -- 不需要 calculate：效果通过下面的 get_straight 钩子全局生效
}

-- =====================================================================
-- ============ 全局钩子（各模组功能与解锁追踪的合并） ============
-- =====================================================================

-- ---------- 解锁追踪：古村（一个盲注内连续打出 2 手相同牌型） ----------
-- hook set_hand_usage（evaluate_play 里每手牌结算时调用，state_events.lua 593 行）：
-- 对比上一手牌型，连续相同即调全局 check_for_unlock。
-- G.GAME.village_prev_hand 在每盲注开始时清空（reset_game_globals）。
local village_set_hand_usage_ref = set_hand_usage
function set_hand_usage(hand_type)
    if G.GAME and G.GAME.village_prev_hand and G.GAME.village_prev_hand == hand_type then
        check_for_unlock({ type = 'village_two_same_hands' })
    end
    G.GAME.village_prev_hand = hand_type
    village_set_hand_usage_ref(hand_type)
end

-- ---------- 解锁追踪：丹霞（打出一种隐藏牌型） ----------
-- hook set_hand_usage（evaluate_play 里 visible 置 true 之前调用，
-- state_events.lua 593-594 行）：此时隐藏牌型（Flush Five / Flush House /
-- Five of a Kind，初始 visible=false）visible 仍为 false，打出即解锁。
local danxia_set_hand_usage_ref = set_hand_usage
function set_hand_usage(hand_type)
    if G.GAME and G.GAME.hands and G.GAME.hands[hand_type] and not G.GAME.hands[hand_type].visible then
        check_for_unlock({ type = 'danxia_hidden_hand' })
    end
    danxia_set_hand_usage_ref(hand_type)
end

-- ---------- 古村：获得时初始化"上一手牌型" ----------
-- 中途获得古村（商店/塔罗/小丑牌包等）时，若还没打过任何手牌记录，把 last_hand
-- 初始化为最近完成的一手牌（G.GAME.last_hand_played 在非计分时刻记录的是上一手）。
local village_add_to_deck_ref = Card.add_to_deck
function Card:add_to_deck(from_debuff)
    village_add_to_deck_ref(self, from_debuff)
    if not from_debuff and self.config.center and self.config.center.key == 'j_village_joker'
        and self.ability.extra and self.ability.extra.last_hand == nil then
        self.ability.extra.last_hand = G.GAME.last_hand_played
    end
end

-- ---------- 解锁追踪：熔岩湖（将一张黄金牌或钢铁牌变为玻璃牌） ----------
-- hook Card:set_ability：调用前记录旧增强是否为金/钢，调用后判断新中心是否为玻璃。
-- 独立于熔岩湖是否在场（未解锁时不在场，必须全局追踪）。
local lava_set_ability_ref = Card.set_ability
function Card:set_ability(center, ...)
    local was_gold_steel = self.ability and
        (SMODS.has_enhancement(self, 'm_gold') or SMODS.has_enhancement(self, 'm_steel'))
    lava_set_ability_ref(self, center, ...)
    if was_gold_steel and (center == G.P_CENTERS.m_glass or center == 'm_glass') then
        check_for_unlock({ type = 'lava_gold_steel_to_glass' })
    end
end

-- ---------- 解锁追踪：大金字塔（连续 2 个回合未买任何付费货物） ----------
-- 独立于金字塔是否在场（未解锁时不在场，不能靠其 calculate）：
--   1) 付费购买（买卡/兑换优惠券）→ 标记本回合买过：
--      hook G.FUNCS.buy_from_shop 与 Card:redeem；
--   2) 选择下一盲注时（select_blind，上一回合的商店已结束）结算连胜：
--      买过 → streak 归 0；没买 → streak +1；>=2 时调全局 check_for_unlock。
-- 开局（round == 0）跳过，避免把开局算成一个"未购买回合"。
local pyramid_buy_ref = G.FUNCS.buy_from_shop
function G.FUNCS.buy_from_shop(e)
    pyramid_buy_ref(e)
    if e and e.config and e.config.ref_table and e.config.ref_table.cost > 0 then
        G.GAME.current_round.pyramid_bought = true
    end
end

local pyramid_redeem_ref = Card.redeem
function Card:redeem(...)
    pyramid_redeem_ref(self, ...)
    if self.cost and self.cost > 0 then
        G.GAME.current_round.pyramid_bought = true
    end
end

local pyramid_select_blind_ref = G.FUNCS.select_blind
function G.FUNCS.select_blind(e)
    if G.GAME.round and G.GAME.round > 0 then
        if G.GAME.current_round.pyramid_bought then
            G.GAME.pyramid_streak = 0
        else
            G.GAME.pyramid_streak = (G.GAME.pyramid_streak or 0) + 1
        end
        G.GAME.current_round.pyramid_bought = false
        if G.GAME.pyramid_streak >= 2 then
            check_for_unlock({ type = 'pyramid_two_rounds_no_purchase' })
        end
    end
    pyramid_select_blind_ref(e)
end

-- ---------- 纪念品票根：打开补充包时候选数 +2 ----------
-- 统计生效的票根数：真票根 + 每个"最终复制到票根"的蓝图/头脑风暴。
-- 支持链式复制（如 [蓝图B, 蓝图A, 票根]：蓝图B 复制蓝图A、蓝图A 复制票根，
-- 两张蓝图都算）；蓝图复制右边第一个、头脑风暴复制最左第一个；
-- 被压制（debuff）的跳过；visited 防环。

-- 递归判断：joker（蓝图/头脑风暴）的复制链最终是否到达票根
local function copies_ticket(joker, visited)
    if not joker or joker.debuff or visited[joker] then return false end
    visited[joker] = true
    local target = nil
    local key = joker.config.center.key
    if key == 'j_blueprint' then
        -- 蓝图复制右边第一个
        for k, j in ipairs(G.jokers.cards) do
            if j == joker then
                target = G.jokers.cards[k + 1]
                break
            end
        end
    elseif key == 'j_brainstorm' then
        -- 头脑风暴复制最左第一个（不能是自己）
        target = G.jokers.cards[1]
        if target == joker then target = nil end
    end
    if not target or target.debuff then return false end
    if target.config.center.key == 'j_souvenir_joker' then return true end
    return copies_ticket(target, visited)
end

local souvenir_open_ref = Card.open
function Card:open()
    if self.ability.set == 'Booster' then
        local count = 0
        for _, joker in ipairs(G.jokers and G.jokers.cards or {}) do
            if not joker.debuff then
                if joker.config.center.key == 'j_souvenir_joker' then
                    count = count + 1
                elseif (joker.config.center.key == 'j_blueprint' or joker.config.center.key == 'j_brainstorm')
                    and copies_ticket(joker, {}) then
                    count = count + 1
                end
            end
        end
        if count > 0 then
            -- 给候选数 +2/张（生成在异步 Event 里读 extra，此处改即生效）
            self.ability.extra = (self.ability.extra or 0) + count * 2
        end
    end
    souvenir_open_ref(self)
end

-- ---------- 解锁追踪：钟楼（一个盲注内打出 10 种不同点数的牌） ----------
-- hook G.FUNCS.draw_from_play_to_discard（每手牌计分结算后调用，
-- state_events.lua 933 行，此时 G.play.cards 还是全部打出的牌）：
-- 把本手打出的牌的点数去重记入 G.GAME.clock_ranks（盲注内累计），
-- 达到 10 种即调全局 check_for_unlock。
-- G.GAME.clock_ranks 每盲注开始清空（reset_game_globals）。
local clock_draw_ref = G.FUNCS.draw_from_play_to_discard
function G.FUNCS.draw_from_play_to_discard()
    if G.GAME then
        G.GAME.clock_ranks = G.GAME.clock_ranks or {}
        for _, c in ipairs(G.play and G.play.cards or {}) do
            if not SMODS.has_no_rank(c) then
                G.GAME.clock_ranks[c.base.value] = true
            end
        end
        local count = 0
        for _ in pairs(G.GAME.clock_ranks) do count = count + 1 end
        if count >= 10 then
            check_for_unlock({ type = 'clock_ten_ranks' })
        end
    end
    clock_draw_ref()
end

-- ---------- 机上糕点：离开结算画面时按本回合利息永久扣减/吃光 ----------
-- 此时 calc_dollar_bonus 已经跑过，last_interest = 本回合利息。
local cash_out_ref = G.FUNCS.cash_out
function G.FUNCS.cash_out(e)
    cash_out_ref(e) -- 原版逻辑：结算金额到账、进入商店

    for _, pastry in ipairs(SMODS.find_card('j_pastry_joker')) do
        local extra = pastry.ability.extra
        local drain_total = extra.drain * (extra.last_interest or 0)

        if drain_total > 0 then
            if extra.value - drain_total <= 0 then
                -- 吃光了：显示 "Eaten!" 并销毁
                SMODS.calculate_effect({ message = localize('k_eaten_ex'), colour = G.C.RED }, pastry)
                if SMODS.destroy_cards then
                    -- 新版 smods（>= 1.0.0~BETA-1814a）提供的一体化销毁（含被吃动画）
                    SMODS.destroy_cards(pastry, nil, nil, true)
                else
                    -- 兼容旧版（如 1.0.0-beta-0509c 没有 SMODS.destroy_cards）：
                    -- 复刻原版食物牌的"被吃"动画（game-dump/card.lua 3225-3236，爆米花同款）
                    local eaten = pastry
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            play_sound('tarot1')
                            eaten.T.r = -0.2
                            eaten:juice_up(0.3, 0.4)
                            eaten.states.drag.is = true
                            if eaten.children and eaten.children.center then
                                eaten.children.center.pinch.x = true
                            end
                            G.E_MANAGER:add_event(Event({
                                trigger = 'after',
                                delay = 0.3,
                                blockable = false,
                                func = function()
                                    G.jokers:remove_card(eaten)
                                    eaten:remove()
                                    return true
                                end
                            }))
                            return true
                        end
                    }))
                end
            else
                -- 永久扣除
                extra.value = extra.value - drain_total
                SMODS.calculate_effect(
                    {
                        -- 自定义本地化变量 a_pastry_dollars_minus（见 localization 文件）
                        message = localize { type = 'variable', key = 'a_pastry_dollars_minus', vars = { drain_total } },
                        colour = G.C.MONEY
                    },
                    pastry)
            end
        end
    end
end

-- ---------- 机上糕点：读取游戏自己算好的利息（出现条件追踪） ----------
-- 游戏在 evaluate_round 里算完利息后，调用
--   add_round_eval_row({bonus = true, name='interest', ..., dollars = 利息})
-- （state_events.lua 1077 行）。这里在入口处拦截 name == 'interest' 的行，
-- 直接读取游戏算好的 config.dollars：≥5 就置 G.GAME.pastry_interest_5。
-- 游戏怎么算（含其它 mod 修改利息机制）我们就怎么判，分毫不差；
-- 独立于糕点是否在场。标记存 G.GAME（随存档保存），满足后本局一直有效。
local add_row_ref = add_round_eval_row
function add_round_eval_row(config)
    if config and config.name == 'interest' and config.dollars and config.dollars >= 5 then
        G.GAME.pastry_interest_5 = true
    end
    add_row_ref(config)
end

-- ---------- 鱼尾狮：持有鱼尾狮时强制开启环绕顺子 ----------
-- SMODS 的 get_straight(hand, min_length, skip, wrap) 第 4 个参数 wrap=true 时，
-- Ace 不再是顺子的"终点"，K-A-2、Q-K-A-2、J-Q-K-A-2 可以继续连下去。
local original_get_straight = get_straight
function get_straight(hand, min_length, skip, wrap)
    if next(SMODS.find_card('j_merlion_joker')) then
        wrap = true
    end
    return original_get_straight(hand, min_length, skip, wrap)
end

-- ---------- 每盲注开始时清空各盲注内累计状态 ----------
-- 古村：清空"上一手牌型"记录（保证"一个盲注内"连续）；
-- 钟楼：清空点数记录（保证"一个盲注内"累计 10 种点数）。
function SMODS.current_mod.reset_game_globals(run_start)
    G.GAME.village_prev_hand = nil
    G.GAME.clock_ranks = {}
end
