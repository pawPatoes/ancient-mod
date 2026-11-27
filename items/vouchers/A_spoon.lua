SMODS.Voucher{
    key = "spoon",
    atlas = "anc_vouchers",
    pos = {x=0,y=0},
    loc_txt = {
        name = "Silver Spoon",
        text = {
            "Start your next run",
            "with a bonus of {C:money}$#1#{}"
        },
    },
    config = {
        extra = {
            bonus = 5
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
    unlocked = true,
    cost = 10,
    redeem = function(self, card)
        if not (G.PROFILES[G.SETTINGS.profile].anc_spoon_bonus) or (G.PROFILES[G.SETTINGS.profile].anc_spoon_bonus < 5) then
            G.PROFILES[G.SETTINGS.profile].anc_spoon_bonus = card.ability.extra.bonus or 5
            G.PROFILES[G.SETTINGS.profile].anc_spoon_streak = (G.PROFILES[G.SETTINGS.profile].anc_spoon_streak or 0) + 1
        else
            sendErrorMessage("Spoon reedeemed twice/after heirloom\n(Not supposed to happen!!)")
            ease_dollars(card.cost)
        end
    end,
}
local start_run_ref = Game.start_run
function Game:start_run(args)
    start_run_ref(self, args)
    if args and args.savetext then return end
    local spoon = G.PROFILES[G.SETTINGS.profile].anc_spoon_bonus
    if not spoon then G.PROFILES[G.SETTINGS.profile].anc_spoon_streak = nil return end
    if type(spoon) ~= "number" then return sendErrorMessage((tostring(spoon) or "G.PROFILES[G.SETTINGS.profile].anc_spoon_bonus") .. "IS NOT A NUMBER!! (NOT SUPPOSED TO HAPPEN)") end
    if spoon > 0 then
        ease_dollars(spoon)
        G.PROFILES[G.SETTINGS.profile].anc_spoon_bonus = nil
    end
end