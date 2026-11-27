local function is_there_space(arg)
    return #G[arg .. "s"].cards + (G.GAME[arg .. "_buffer"] or 0) < G[arg .. "s"].config.card_limit
end
SMODS.Voucher{
    key = "tesselation",
    atlas = "anc_vouchers",
    pos = {x=3,y=0},
    loc_txt = {
        name = "Tesselation",
        text = {
            "Spawns your {C:attention}All Time,", 
            "{C:attention}Most Used Joker{} card", 
            "{C:inactive}(Must have room)"
        },
        unlock = {
            "Buy the {C:dark_edition}Polychrome Edition{} of your", 
            "{C:attention}Most Used Joker{} from the {C:attention}Shop{}"
        }
    },
    cost = 10,
    discovered = false,
    unlocked = false,
    requires = { "v_anc_pattern" },
    check_for_unlock = function(self, args)
        if args.type == "anc_buy_card" and args.card and args.card.ability.set == "Joker"
            and args.card.edition and args.card.edition.polychrome then
            local best_key, best_count = nil, 0
            for k, v in pairs(G.PROFILES[G.SETTINGS.profile].joker_usage) do
                if G.P_CENTERS[k] and v.count > best_count then
                    best_key = k
                    best_count = v.count
                end
            end
            if args.card.config.center_key == best_key then
                return true
            end
        end
    end,
    in_pool = function(self, card)
        local best_key, best_count = nil, 0
        for k, v in pairs(G.PROFILES[G.SETTINGS.profile].joker_usage) do
            local centers = G.P_CENTERS[k]
            if centers and v.count > best_count then
                best_key = k
                best_count = v.count
            end
        end
        if best_key == nil then return false end
        return true
    end,
    redeem = function(self, card)
        local best_key, best_count = nil, 0
        for k, v in pairs(G.PROFILES[G.SETTINGS.profile].joker_usage) do
            local centers = G.P_CENTERS[k]
            if centers and v.count > best_count then
                best_key = k
                best_count = v.count
            end
        end
        if is_there_space("joker") and best_key ~= nil then
            G.E_MANAGER:add_event(Event({
                func = function()
                    SMODS.add_card({
                        key = best_key,
                        area = G.jokers,
                        silent = false,
                    })
                    return true
                end
            }))
        else
            G.E_MANAGER:add_event(Event({
                func = function()
                    alert_no_space(card, G.jokers)
                    return true
                end
            }))
        end
    end,
}
local buy_from_shop_ref = G.FUNCS.buy_from_shop
function G.FUNCS.buy_from_shop(e)
    local bought = e and e.config and e.config.ref_table
    local ret = buy_from_shop_ref(e)
    G.E_MANAGER:add_event(Event({
        func = function()
            if bought and bought.area == G.jokers then
                check_for_unlock({ type = "anc_buy_card", card = bought })
            end
            return true
        end
    }))
    return ret
end 