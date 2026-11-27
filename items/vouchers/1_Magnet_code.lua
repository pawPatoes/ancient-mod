local shuffle_ref = CardArea.shuffle
function CardArea:shuffle(_seed)
    shuffle_ref(self, _seed)
    if not G.GAME or not G.GAME.magnet_limit or G.GAME.magnet_limit <= 0 then return end -- juuuuuuust in case
    G.GAME.magnet_limit = math.ceil(G.GAME.magnet_limit)
    if self == G.deck and G.GAME.magnet_limit and G.GAME.magnet_limit > 0 then
        local played = {}
        for _, c in ipairs(self.cards) do
            if c.base and c.base.times_played and c.base.times_played > 0 then
                played[#played + 1] = c
            end
        end
        table.sort(played, function(a, b)
            return a.base.times_played > b.base.times_played
        end)
        local limit = math.min(G.GAME.magnet_limit, #played)
        local top = {}
        for i = 1, limit do
            top[played[i]] = true
        end
        local reordered = {}
        for _, c in ipairs(self.cards) do
            if not top[c] then
                reordered[#reordered + 1] = c
            end
        end
        for i = 1, limit do
            reordered[#reordered + 1] = played[i]
        end
        self.cards = reordered
        self:set_ranks()
    end
end