SMODS.Joker{
    key = "upside_down",
    atlas = "anc_jokers",
    pos = {x=2,y=0},
    blueprint_compat = false,
    eternal_compat = true, -- sure why not
    perishable_compat = true,
    rarity = 2,
    cost = 5,
    loc_txt = {
        name = "Upside-Down Joker",
        text = {
            "{C:attention}#1#es{} are also considered {C:attention}#2#s{},",
            "{C:attention}#2#s{} are also considered {C:attention}#1#es{}" -- not me using loc_vars for smth like this :D
        },
        unlock = {
            "Play 10 {C:attention}flushes{} or {C:attention}straights{}",
            "In one run."
        },
    },
    unlocked = false,
    discovered = false,
    check_for_unlock = function(self, args)
        if args.type == "hand"
        and (G.GAME.hands[self.config.extra.hands[1]].played >= 10
        or G.GAME.hands[self.config.extra.hands[2]].played >= 10) then  -- goofy ahh check
        return true
        end
    end,
    config = {
        extra = {
            hands = {"Flush", "Straight"},
        },
    },
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.hands[1],
                card.ability.extra.hands[2], -- yeahh baby
            }
        }
    end,
}
local evaluate_poker_hand_ref = evaluate_poker_hand -- random code i totatlly didnt copy >:)
function evaluate_poker_hand(hand)
    local results = evaluate_poker_hand_ref(hand)
    if next(SMODS.find_card("j_anc_upside_down")) then
        local flush = results["Flush"]
        local straight = results["Straight"]
        if next(flush) and not next(straight) then
            results["Straight"] = flush
        elseif next(straight) and not next(flush) then
            results["Flush"] = straight
        end
    end
    return results
end