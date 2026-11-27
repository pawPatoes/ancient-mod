SMODS.Stake{
    prefix_config = { 
    applied_stakes = {
    mod = false
        }, 
    above_stake = {
    mod = false 
        } 
    },
    key = "pink",
    atlas = "anc_stakes",
    pos = {x=0,y=0},
    sticker_atlas = "anc_stake_badge",
    sticker_pos = {x=0,y=0},
    applied_stakes = {
        "gold",
    },
    above_stake = "gold",
    colour = HEX("FF69B4"),
    loc_txt = {
        name = "Pink Stake",
        text = {
            "Earn {C:red}1{} less {C:money}${} from",
            "remaining {C:blue}Hands{}",
            "{s:0.8}Applies all previous Stakes"
        },
        sticker = {
            name = "Pink Sticker",
            text = {
                "Used this Joker",
                "to win on {C:attention}Pink",
                "{C:attention}Stake{} difficulty"
            },
        },
    },
    process_loc_text = function(self)
        SMODS.process_loc_text(G.localization.descriptions.Stake, self.key, self.loc_txt)
        SMODS.process_loc_text(G.localization.descriptions.Other, "anc_pink_sticker", self.loc_txt.sticker)
    end,
    
    calc_dollar_bonus = function(self)
        if G.GAME.current_round.hands_left > 0 then
            return -1,
            { text = "Pink Stake",
            text_colour = HEX("FF69B4") }
        end
    end,
}