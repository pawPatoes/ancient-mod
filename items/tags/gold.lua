SMODS.Tag{
    key = "gold",
    atlas = "anc_tags",
    pos = {x=1,y=0},
    loc_txt = {
        name = "Gold Seal Tag",
        text = {
            "Next Non-Seal shop",
            "{C:attention}Playing Card{} is free and",
            "has a {C:money}Gold Seal{}"
        },
    },
    unlocked = true,
    discovered = false,
    in_pool = function(self, tag)
        return (G.GAME and G.GAME.used_vouchers and G.GAME.used_vouchers["v_magic_trick"]) or false
    end,
    -- lowk stole this from foil tag :money:
    apply = function(self, tag, context)
    if context.type == 'store_joker_modify' then
        local _applied = nil
        local v = {"Default", "Enhanced"}
        if not context.card.seal and not context.card.temp_seal and (context.card.ability.set == v[1] or context.card.ability.set == v[2]) then
            local lock = tag.ID
            G.CONTROLLER.locks[lock] = true
            context.card.temp_seal = true
            tag:yep('+', G.C.DARK_EDITION, function()
                context.card:set_seal("Gold")
                context.card.ability.couponed = true
                context.card:set_cost()
                context.card.temp_seal = nil
                G.CONTROLLER.locks[lock] = nil
                context.card:juice_up(0.3, 0.5)
                return true
            end)
            _applied = true
            tag.triggered = true
        end
        return _applied
    end
end,
}