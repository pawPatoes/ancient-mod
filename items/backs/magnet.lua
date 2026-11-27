SMODS.Back{
    key = "magnet",
    atlas = "anc_backs",
    pos = {x=0,y=0},
    unlocked = false,
    discovered = false,
    config = {
        extra = {}
    },
    check_for_unlock = function(self, args)
        if args.type == "hand" and G.playing_cards then
            local count = 0
            for _, c in ipairs(G.playing_cards) do
                if c.base and c.base.times_played >= 10 then
                    count = count + 1
                end
            end
            if count >= 2 then
                return true
            end
        end
    end,
    loc_txt = {
        name = "Magnet Deck",
        text = {
            "Your {C:attention}2{} most played cards",
            "will {C:attention}always{} be drawn."
        },
        unlock = {
            "Play {C:attention}2{} cards {C:attention}10{} times",
            "In {C:attention}one{} run"
        }
    },
    apply = function(self, back)
        G.GAME.magnet_limit = 2
    end,
}
