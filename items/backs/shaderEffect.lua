local back_shaders = {
    b_anc_foil = 'foil',
    b_anc_holo = 'holo',
    b_anc_polychrome = 'polychrome',
}

local card_draw_ref = Card.draw
function Card:draw(layer)
    card_draw_ref(self, layer)
    if (not layer or layer == 'card' or layer == 'both') and self.sprite_facing == 'back' and self.children.back then
        local viewed = self.params and self.params.viewed_back
        local back_center = viewed and G.GAME.viewed_back and G.GAME.viewed_back.effect.center
            or (not viewed and G.GAME.selected_back and G.GAME.selected_back.effect.center)
        if back_center and back_center.unlocked then
            local shader = back_shaders[back_center.key]
            if shader then
                local shader_args = self.ARGS.send_to_shader or { G.TIMERS.REAL / 28, 0 }
                local no_tilt = self.area and self.area.config.type == 'deck' or nil
                self.children.back:draw_shader(shader, nil, shader_args, no_tilt)
            end
        end
    end
end