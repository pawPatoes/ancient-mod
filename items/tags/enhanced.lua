SMODS.Tag{
    key = "enhanced",
    atlas = "anc_tags",
    pos = {x=0,y=0},
    loc_txt = {
        name = "Enhanced Tag",
        text = {
            "Next base edition shop",
            "{C:attention}Playing Card{} is free and",
            "becomes {C:attention}Enhanced{}"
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
        if not context.card.edition and not context.card.temp_edition and context.card.ability.set == 'Default' then
            local lock = tag.ID
            G.CONTROLLER.locks[lock] = true
            context.card.temp_edition = true
            tag:yep('+', G.C.DARK_EDITION, function()
                context.card:set_ability(G.P_CENTERS[SMODS.poll_enhancement({ guaranteed = true, key = "anc_enhanced"})], true)
                context.card.ability.couponed = true
                context.card:set_cost()
                context.card.temp_enhancement = nil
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