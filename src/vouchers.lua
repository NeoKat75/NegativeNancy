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

-- Editions1
SMODS.Voucher {
    key = 'editions1',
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
            local effects = {}
            for effect, value in pairs(context.other_card.edition) do
                if NegaNancy.isintable(SMODS.scoring_parameter_keys, effect) then
                    effects[effect] = value
                end
            end
            if next(effects) then
                return effects
            end
        end
    end
}

-- Editions2
SMODS.Voucher {
    key = 'editions2',
    atlas = 'vouchers',
    pos = { x = 1, y = 1 },
    discovered = false,
    requires = { 'v_nancy_editions1' },
    calculate = function(self, card, context)
        --[[
        if context.before and G.GAME.current_round.hands_left == 0 then
            local play_count = #G.discard
            local it = 1
            for _, _card in ipairs(G.discard) do
                if _card.edition then
                    print('yay')
                    draw_card(G.discard, G.hand, it*100/play_count, 'up', false, _card)
                    it = it + 1
                end
            end
        end
        ]]--
    end
}