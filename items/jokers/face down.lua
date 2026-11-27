SMODS.Joker{
    key = "face_down",
    atlas = "anc_jokers",
    pos = {x=1,y=0},
    rarity = 1,
    cost = 3,
    loc_txt = {
        name = "Face-Down Joker",
        text = {
            "Cards drawn {C:attention}face down{}",
            "give {C:mult}+#1#{} Mult when scored"
        },
    },
    joker_display_def = function(JokerDisplay) -- didnt copy this trust
        return {
            text = {
                { ref_table = "card.joker_display_values", ref_value = "prefix" },
                { ref_table = "card.joker_display_values", ref_value = "mult", retrigger_type = "mult" }
            },
            text_config = { colour = G.C.MULT },
            calc_function = function(card)
                local mult = 0
                if G.hand then
                    for _, playing_card in ipairs(G.hand.highlighted) do
                        if playing_card.facing == "back" and not playing_card.debuff then
                            mult = mult + card.ability.extra.mult * JokerDisplay.calculate_card_triggers(playing_card, G.hand.highlighted)
                        end
                    end
                end
                card.joker_display_values.mult = mult
                card.joker_display_values.prefix = mult > 0 and "~" or "+"
            end
        }
    end,
    unlocked = true,
    discovered = false,
    blueprint_compat = true,
    eternal_compat = true, -- sure why not
    perishable_compat = true,
    config = {
        extra = {
            mult = 5,
        },
    },
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.mult
            },
        }
   end,
   calculate = function (self, card, context)
        if context.press_play and not context.blueprint then
            for _, v in ipairs(G.hand.highlighted) do
                if v.facing == "back" then
                    v.ability.was_face_down = true -- press play ig before it back facing
                end
            end
        end
        if context.individual and context.cardarea == G.play then 
            if context.other_card.ability.was_face_down then --[[ Check if it's back facing
                we dont need to put this in a loop as it already has context.other_card]]
                return {
                    mult = card.ability.extra.mult, --[[ smods already makes this make both cards juice up
                    + the card itself says +5 not the joker]]
                }
            end
        end
        if context.after and not context.blueprint then
            for _, v in ipairs(context.full_hand) do
                v.ability.was_face_down = nil -- gotta put this in the loop so it knows what v is
            end
        end
    end,
}