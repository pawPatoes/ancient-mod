local function is_secret_hand(hand_name)
    local hand = hand_name and SMODS.PokerHands[hand_name]
    return hand and not hand.visible or false
end

SMODS.Joker{
    key = "chaos_theory",
    atlas = "anc_jokers",
    pos = {x=0,y=0},
    rarity = 3,
    cost = 7,
    config = {
        extra = {
            gain = 0.5,
            xmult = 1,
            startingx = 1,
        },
    },
    joker_display_def = function(JokerDisplay)
        return {
            text = {
                {
                    border_nodes = {
                        { text = "X" },
                        { ref_table = "card.ability.extra", ref_value = "xmult", retrigger_type = "exp" }
                    }
                }
            },
            reminder_text = {
                { text = "(Secret Hands)" }
            },
            reminder_text_config = { colour = G.C.UI.TEXT_INACTIVE, scale = 0.3 }
        }
    end,
    blueprint_compat = true,
    eternal_compat = true, -- sure why not
    perishable_compat = false, -- jokers that start at 1 should not be perishable
    loc_txt = {
        name = "Chaos Theory",
        text = {
            "This joker gains {X:mult,C:white}X#1#{} Mult",
            "per consecutive {C:attention}secret{} hand played.",
            "{C:inactive}(Currently {X:mult,C:white}X#2#{C:inactive} Mult)",
        },
        unlock = {
            "Play a {C:attention}secret{} poker hand." -- this has to be in loc_txt for sm reason
        },
    },
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.gain,
                card.ability.extra.xmult,
            },
        }
    end,
    discovered = false,
    unlocked = false,
    check_for_unlock = function(self, args)
        if args.type == "hand" and is_secret_hand(args.handname) then
            return true
        end
    end,
    in_pool = function(self, args)
        for hand, _ in pairs(SMODS.PokerHands) do
            if is_secret_hand(hand) and G.GAME.hands[hand] and G.GAME.hands[hand].played > 0 then
                return true
            end
        end
        return false
    end,
    calculate = function(self, card, context)
        if context.before and not context.blueprint and is_secret_hand(context.scoring_name) then
            SMODS.scale_card(card, {
                ref_table = card.ability.extra,
                ref_value = "xmult", -- copied from steamodded documentation :D
                scalar_value = "gain",
                scaling_message = {
                    message = "Upgrade!",
                    colour = G.C.RED,
                },
            })
        end
        if context.before and not context.blueprint and not is_secret_hand(context.scoring_name) and card.ability.extra.xmult > card.ability.extra.startingx then
            SMODS.reset_card(card, { -- basically the reset thing. if this somehow fails then u can get infinite
                ref_table = card.ability.extra,  -- non going down xmult but i doubt that
                ref_value = "xmult", 
                reset_value = card.ability.extra.startingx,
            reset_message = {
                message = "Reset!",
                colour = G.C.RED,
            },
            })
        end
        if context.joker_main then
            if card.ability.extra.xmult > 1 then 
                return {
                    xmult = card.ability.extra.xmult
                }
            end
        end
    end,
}
