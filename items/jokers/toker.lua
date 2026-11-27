SMODS.Joker{
    key = "toker",
    atlas = "anc_jokers",
    pos = {x=3,y=0},
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    rarity = 2,
    cost = 4,
    discovered = false,
    unlocked = true,
    loc_txt = {
        name = "Toker",
        text = {
            "{C:attention}#1#{} in {C:attention}#2#{} chance to give",
            "{C:chips}+#3#{} Chip#4#"
        },
    },
    set_ability = function(self, card)
        if card.ability.extra.chips < 0 then
            card.ability.extra.chips = math.abs(card.ability.extra.chips)
        end
    end,
    joker_display_def = function(JokerDisplay)
        return {
            text = {
                { text = "+" },
                { ref_table = "card.ability.extra", ref_value = "chips", retrigger_type = "mult" }
            },
            text_config = { colour = G.C.CHIPS },
            reminder_text = {
                { text = "(" },
                { ref_table = "card.joker_display_values", ref_value = "odds" },
                { text = ")" },
            },
            reminder_text_config = { colour = G.C.GREEN, scale = 0.3 },
            calc_function = function(card)
                local num, denom = SMODS.get_probability_vars(card, card.ability.extra.num, card.ability.extra.chance, "anc_toker")
                card.joker_display_values.odds = num .. " in " .. denom
            end
        }
    end,
    config = {
        extra = {
            num = 4,
            chance = 20,
            chips = 420,
        },
    },
    loc_vars = function(self, info_queue, card)
        local num, denom = SMODS.get_probability_vars(card, card.ability.extra.num, card.ability.extra.chance, "anc_toker")
        return {
            vars = {
                num,
                denom,
                card.ability.extra.chips,
                (SMODS.Mods["ancient_mod"].config.shownil and "nil") or (card.ability.extra.chips == 1 and "") or "s" 
            },
        }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            if SMODS.pseudorandom_probability(card, "anc_toker", card.ability.extra.num, card.ability.extra.chance) then
                return {
                    chips = card.ability.extra.chips
                }
            else
                return {
                    message = "Nope!",
                    colour = G.C.PURPLE
                }
            end
        end
    end,
}