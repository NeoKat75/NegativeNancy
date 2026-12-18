-- Voucher atlas
SMODS.Atlas {
    key = "vouchers",
    path = "vouchers.png",
    px = 71,
    py = 95
}

-- Dainty Scarf
SMODS.Voucher {
    key = 'scarf',
    atlas = 'vouchers',
    pos = { x = 0, y = 0 },
    discovered = false,
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = { key = 'e_negative_playing_card', set = 'Edition', config = { extra = 1 } }
    end,
    calculate = function(self, card, context)
        if context.open_booster and context.booster.draw_hand then
            local targets = {}
            for i = #G.deck.cards, 1, -1 do
                local _card = G.deck.cards[i]
                if _card.edition and _card.edition.key == 'e_negative' then
                    table.insert(targets, _card)
                    table.remove(G.deck.cards, i)
                end
            end
            for _, _card in ipairs(targets) do
                table.insert(G.deck.cards, #G.deck.cards, _card)
            end
        end
    end
}

-- Velvet Purse
SMODS.Voucher {
    key = 'purse',
    atlas = 'vouchers',
    pos = { x = 1, y = 0 },
    discovered = false,
    requires = { 'v_nancy_scarf' },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = { key = 'e_negative_playing_card', set = 'Edition', config = { extra = 1 } }
    end,
    calculate = function(self, card, context)
        if context.nancy_velvetpurse then
            local targets = {}
            for i = #G.deck.cards, 1, -1 do
                local _card = G.deck.cards[i]
                if _card.edition and _card.edition.key == 'e_negative' then
                    table.insert(targets, _card)
                    table.remove(G.deck.cards, i)
                end
            end
            for _, _card in ipairs(targets) do
                table.insert(G.deck.cards, #G.deck.cards, _card)
            end
        end
    end
}

----- UPDATE 1 -----

-- Mosh Pit
SMODS.Voucher {
    key = 'moshpit',
    atlas = 'vouchers',
    pos = { x = 0, y = 1 },
    discovered = false,
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.e_foil
        info_queue[#info_queue + 1] = G.P_CENTERS.e_holo
        info_queue[#info_queue + 1] = G.P_CENTERS.e_polychrome
    end,
    calculate = function(self, card, context)
        if context.individual and not context.end_of_round and context.cardarea == G.hand and context.other_card.edition then
            local message = 'none'
            local effects = { remove_default_message = true, message = message, colour = G.C.DARK_EDITION, sound = 'foil2', volume = 0.3, pitch = 0.8+(0.9 + 0.2*math.random())*0.2 }
            -- Look for vanilla editions
            for effect, value in pairs(context.other_card.edition) do
                if effect == 'foil' then
                    effects['chips'] = context.other_card.edition.chips
                    message = localize{type = 'variable', key = context.other_card.edition.chips > 0 and 'a_chips' or 'a_chips_minus', vars = {math.abs(context.other_card.edition.chips)}}
                    break
                elseif effect == 'holo' then
                    effects['mult'] = context.other_card.edition.mult
                    message = localize{type = 'variable', key = context.other_card.edition.mult > 0 and 'a_mult' or 'a_mult_minus', vars = {math.abs(context.other_card.edition.mult)}}
                    break
                elseif effect == 'polychrome' then
                    effects['xmult'] = context.other_card.edition.x_mult
                    message = localize{type = 'variable', key = context.other_card.edition.x_mult > 0 and 'a_xmult' or 'a_xmult_minus', vars = {math.abs(context.other_card.edition.x_mult)}}
                    break
                end
            end
            -- Failsafe message for potential other editions
            if message == 'none' then
                for effect, value in pairs(context.other_card.edition) do
                    if NegaNancy.isintable(SMODS.scoring_parameter_keys, effect) then
                        effects[effect] = value
                        message = localize('nancy_moshpit_scored')
                    end
                end
            end
            effects['message'] = message
            -- Score if effects contains something to score
            for effect, value in pairs(effects) do
                if NegaNancy.isintable(SMODS.scoring_parameter_keys, effect) then
                    return effects
                end
            end
        end
    end
}

-- Backstage Pass
SMODS.Voucher {
    key = 'backstage',
    atlas = 'vouchers',
    pos = { x = 1, y = 1 },
    discovered = false,
    requires = { 'v_nancy_moshpit' },
    calculate = function(self, card, context)
        if context.discard and context.other_card.edition then
            context.other_card.ability.nancy_discarded = true
        end
        if context.press_play and G.GAME.current_round.hands_left == 1 then
            local targets = {}
            for _, _card in ipairs(G.discard.cards) do
                if _card.ability.nancy_discarded then
                    targets[#targets+1] = _card
                end
            end
            if next(targets) then
                local hand_count = #targets
                for i=1, hand_count do
                    draw_card(G.discard, G.hand, i*100/hand_count, 'up', true, targets[i], 0.07)
                end
            end
        end
        if context.end_of_round and context.main_eval and not context.game_over then
            for _, _card in ipairs(G.playing_cards) do
                _card.ability.nancy_discarded = nil
            end
        end
    end
}