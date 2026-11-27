SMODS.Back{
    key = "silver",
    atlas = "anc_backs",
    pos = {x=5,y=0},
    discovered = false,
    unlocked = false,
    loc_txt = {
        name = "Silver Deck",
        text = {
            "Start run with a discovered,",
            "non-{C:legendary}legendary{C:attention} Joker{}"
        },
    },
    unlock_condition = {
        type = "discover_amount",
        amount = 170, 
    }, -- stole this from vanilla balala
    apply = function(self, back)
        G.E_MANAGER:add_event(Event({
            func = function()
                local pool = {}
                for _, j in ipairs(get_current_pool("Joker", nil, nil, "anc_silver")) do
                    local joker = G.P_CENTERS[j]
                    if (joker and joker.discovered == true and joker.rarity ~= 4) then
                        table.insert(pool, joker.key)
                    end
                end
                if #pool > 0 then -- JUUUST incase
                    local pool_key = pseudorandom_element(pool, pseudoseed("anc_silver"))
                    add_joker(pool_key)
                else
                    add_joker("j_joker")
                end
            return true
            end
        }))
    end,
}