SMODS.Voucher{
    key = "electromagnet",
    atlas = "anc_vouchers",
    pos = {x=5,y=0},
    loc_txt = {
        name = "Electromagnet",
        text = {
            "Your {C:attention}#1# Most Played{} card#2#",
            "Will always be drawn to hand"
        },
        unlock = {
            "Play {C:attention}one{} card {C:attention}10{} times",
            "In {C:attention}one{} run"
        }
    },
    config = {
        extra = {
            amount = 3
        },
    },
    set_ability = function(self, card)
        if card.ability.extra.amount < 0 then
            card.ability.extra.amount = math.abs(card.ability.extra.amount)
        end
    end,
    check_for_unlock = function(self, args)
        if args.type == "hand" and G.playing_cards then
            local count = 0
            for _, c in ipairs(G.playing_cards) do
                if c.base and c.base.times_played >= 10 then
                    count = count + 1
                end
            end
            if count >= 1 then
                return true
            end
        end
    end,
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.amount,
                (SMODS.Mods["ancient_mod"].config.shownil and "nil") or (card.ability.extra.amount == 1 and "") or "s",
            }
        }
    end,
    cost = 10,
    discovered = false,
    unlocked = false,
    redeem = function(self, card)
        if (G.GAME.magnet_limit or 0) >= card.ability.extra.amount then
            sendErrorMessage("ELECTROMAGNET REDEEMED WHILE G.GAME.magnet_limit\nWas higher than " .. card.ability.extra.amount .. "! not supposed to happen!!")
            ease_dollars(card.cost)
        else
            G.GAME.magnet_limit = math.ceil(card.ability.extra.amount)

        end
    end,
    in_pool = function(self, card)
        if G.GAME.selected_back.effect.center.key == "b_anc_magnet" or G.GAME.used_vouchers["v_anc_magnet"] then return true else return false end -- goofy ahh name for selected deck :sob:
    end,
}