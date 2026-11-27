SMODS.Voucher{
    key = "heirloom",
    atlas = "anc_vouchers",
    pos = {x=1,y=0},
    loc_txt = {
        name = "Heirloom",
        text = {
            "Start your next run",
            "with a bonus of {C:money}$#1#{}"
        },
        unlock = {
            "Use the {C:attention}Silver Spoon{}", 
            "in {C:attention}3 Consecutive{} runs"
        }
    },
    config = {
        extra = {
            bonus = 15
        },
    },
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.bonus
            }
        }
    end,
    discovered = false,
    unlocked = false,
    requires = {
        "v_anc_spoon",
    },
    check_for_unlock = function(self, card)
        if G.PROFILES[G.SETTINGS.profile].anc_spoon_streak and G.PROFILES[G.SETTINGS.profile].anc_spoon_streak >= 3 then return true end
    end,
    cost = 10,
    redeem = function(self, card)
        if not (G.PROFILES[G.SETTINGS.profile].anc_spoon_bonus) or (G.PROFILES[G.SETTINGS.profile].anc_spoon_bonus < 15) then
            G.PROFILES[G.SETTINGS.profile].anc_spoon_bonus = card.ability.extra.bonus or 15
        else
            sendErrorMessage("Heirloom reedeemed twice\n(Not supposed to happen!!)")
            ease_dollars(card.cost)
        end
    end,
}