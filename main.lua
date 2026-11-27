-- Atlases
-- wrote one then copied it :D
local mod = SMODS.current_mod
SMODS.Atlas({
    key = "modicon",
    path = "icon.png",
    px = 32,
    py = 32,
})

SMODS.Atlas({
    key = "anc_jokers",
    path = "jokers.png",
    px = 71,
    py = 95,
})

SMODS.Atlas({
    key = "anc_vouchers",
    path = "vouchers.png",
    px = 71,
    py = 95,
})

SMODS.Atlas({
    key = "anc_backs",
    path = "backs.png",
    px = 71,
    py = 95,
})

SMODS.Atlas({
    key = "anc_tags",
    path = "tags.png",
    px = 34,
    py = 34,
})

SMODS.Atlas({
    key = "anc_stakes",
    path = "stakes.png",
    px = 29,
    py = 29,
})

SMODS.Atlas({
    key = "anc_stake_badge",
    path = "stake_badge.png",
    px = 71,
    py = 95,
})

SMODS.Shader({
    key = "oversat",
    path = "oversat.fs",
})

SMODS.Sound({
    key = "positive",
    path = "positive.ogg",
})

-- Load all .lua files from items/
-- Stole this from my other mods
local mod_path = SMODS.current_mod.path
local function load_items(dir)
    local files = NFS.getDirectoryItems(mod_path .. dir)
    for _, file in ipairs(files) do
        local rel_path = dir .. "/" .. file
        local info = NFS.getInfo(mod_path .. rel_path)
        if info and info.type == "directory" then
            load_items(rel_path)
        elseif string.match(file, "%.lua$") then
            local f, err = SMODS.load_file(rel_path)
            if err then
                error(err)
            else
                f()
            end
        end
    end
end
load_items("items")

local config = mod.config -- wydm i copied this from smods docs?
mod.config_tab = function()
    return {
        n = G.UIT.ROOT,
        config = { align = "cm", padding = 0.1, r = 0.15, colour = G.C.BLACK },
        nodes = {
            create_toggle({
                label = "Show \"nil\" instead of \"\" or \"s\"",
                ref_table = mod.config,
                ref_value = "shownil",
                info = {
                    "On: cardnil",
                    "Off: card or cards",
                    "(Reference to a broken mod played by the unseen explosion)",
                },
            }),
        },
    }
end