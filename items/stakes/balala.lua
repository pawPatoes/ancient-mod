SMODS.Stake{
    key = "joker",
    atlas = "anc_stakes",
    pos = {x=1,y=0},
    sticker_atlas = "anc_stake_badge",
    sticker_pos = {x=1,y=0},
    applied_stakes = {
        "anc_pink",
    },
    above_stake = "anc_pink",
    colour = SMODS.Gradient{
        key = "joker_stake",
        colours = {
            HEX("FD5F55"),
            HEX("FDA200"),
            HEX("009CFD"),
        },
        cycle = 3,
    },
    loc_txt = {
        name = "Joker Stake",
        text = {
            "Shop can now have {C:edition}Positive{} Jokers",
            "{C:inactive,s:0.8}({C:mult,s:0.8}-1{} {C:attention,s:0.8}Joker{C:inactive,s:0.8} Slot)",
            "{s:0.8}Applies all previous Stakes"
        },
        sticker = {
            name = "Joker Sticker",
            text = {
                "Used this Joker",
                "to win on {C:attention}Joker",
                "{C:attention}Stake{} difficulty"
            },
        },
    },
    process_loc_text = function(self)
        SMODS.process_loc_text(G.localization.descriptions.Stake, self.key, self.loc_txt)
        SMODS.process_loc_text(G.localization.descriptions.Other, "anc_joker_sticker", self.loc_txt.sticker)
    end,
    modifiers = function()
        G.GAME.modifiers.anc_joker_enabled = true
    end,
}
SMODS.Edition{
    key = "positive",
    shader = "anc_oversat",
    config = {
        card_limit = -1,
    },
    loc_txt = {
        name = "Positive",
        text = {
            "{C:mult}-1{C:attention} #1# {}Slot#2#",
            "{C:inactive,s:0.8}Edition taken from {C:dark_edition,s:0.8}Cryptid{}",
            "{C:inactive,s:0.8}(Removed if card isn't a {C:attention,s:0.8}Joker{C:inactive,s:0.8})",
        },
        label = "Positive",
    },
    on_apply = function(card)
        if card and card.edition and card.edition.card_limit then
            card.edition.card_limit = math.ceil(card.edition.card_limit)
            if card.edition.card_limit > 0 then
                card.edition.card_limit = card.edition.card_limit * -1
            end
        end
    end,
    loc_vars = function(self, info_queue, card)
        local slot_type = (card and card.ability and card.ability.set == "Joker") and "Joker" or "???"
        local limit = (card and card.edition and card.edition.card_limit) or self.config.card_limit
        return {
            vars = {
            slot_type,
            (SMODS.Mods["ancient_mod"].config.shownil and "nil") or (math.abs(limit) == 1 and "") or "s"
        }
    }
    end,   
    extra_cost = -2,
    badge_colour = G.C.EDITION,
    in_shop = true,
    in_pool = function(self, args)
        if not (G.GAME and G.GAME.modifiers and G.GAME.modifiers.anc_joker_enabled) then
            return false
        end
        local src = args and args.source or ""
        if src:find("standard_edition") or src:find("aura") then
            return false
        end
        return true
    end,
    sound = { sound = "anc_positive", per = 1.0, vol = 0.5 }, -- TOTALLY not copied from smods :DDD
    weight = 300,
    get_weight = function(self, card)
        return self.weight
    end,
    calculate = function(self, card, context)
        if card.ability and card.ability.set ~= "Joker" then
            card.ability.anc_positive_tries = (card.ability.anc_positive_tries or 0) + 1
            if card.ability.anc_positive_tries <= 500 then
                card:set_edition(nil, true, true)
            end
        end
    end,
}