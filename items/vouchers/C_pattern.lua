local function is_there_space(arg)
    return #G[arg .. "s"].cards + (G.GAME[arg .. "_buffer"] or 0) < G[arg .. "s"].config.card_limit
end
SMODS.Voucher{
    key = "pattern",
    atlas = "anc_vouchers",
    pos = {x=2,y=0},
    loc_txt = {
        name = "Pattern",
        text = {
            "Spawns your {C:attention}All Time Most Used", 
            "{C:purple}Tarot{}/{C:planet}Planet{} card", 
            "{C:inactive}(Must have room)"
        },
    },
    in_pool = function(self, card)
        local best_key, best_count = nil, 0
        for k, v in pairs(G.PROFILES[G.SETTINGS.profile].consumeable_usage) do
            local centers = G.P_CENTERS[k]
            if centers and v.count > best_count and (centers.set == "Tarot" or centers.set == "Planet") then
                best_key = k
                best_count = v.count
            end
        end
        if best_key == nil then return false end
        return true
    end,
    cost = 10,
    discovered = false,
    unlocked = true,
    redeem = function(self, card)
        local best_key, best_count = nil, 0
        for k, v in pairs(G.PROFILES[G.SETTINGS.profile].consumeable_usage) do
            local centers = G.P_CENTERS[k]
            if centers and v.count > best_count and (centers.set == "Tarot" or centers.set == "Planet") then
                best_key = k
                best_count = v.count
            end
        end
        if is_there_space("consumeable") and best_key ~= nil then
            G.E_MANAGER:add_event(Event({
                func = function()
                    SMODS.add_card({
                        key = best_key,
                        area = G.consumeables,
                        silent = false,
                    })
                    return true
                end
            }))
        else
            G.E_MANAGER:add_event(Event({
                func = function()
                    alert_no_space(card, G.consumeables)
                    return true
                end
            }))
        end
    end,
}