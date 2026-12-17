-- Consumable atlas
SMODS.Atlas {
    key = "consumables",
    path = "consumables.png",
    px = 71,
    py = 95
}

-- The Downpour
SMODS.Consumable {
    key = 'downpour',
    set = 'Tarot',
    discovered = false,
    atlas = "consumables",
    pos = { x = 0, y = 0 },
    config = { extra = { max_highlighted = 1 } },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = { key = 'e_negative_playing_card', set = 'Edition', config = { extra = 1 } }
        info_queue[#info_queue + 1] = { key = 'debuffed_playing_card', set = 'Other' }
        return { vars = { card.ability.extra.max_highlighted } }
    end,
    -- Mostly from Vanilla Remade's Cryptid
    use = function(self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            func = function()
                G.playing_card = (G.playing_card and G.playing_card + 1) or 1
                local _card = copy_card(G.hand.highlighted[1], nil, nil, G.playing_card)
                -- Make new card negative
                _card:set_edition('e_negative')
                _card:add_to_deck()
                G.deck.config.card_limit = G.deck.config.card_limit + 1
                table.insert(G.playing_cards, _card)
                G.hand:emplace(_card)
                _card:start_materialize()
                -- Debuff original card and play sound wombo-combo
                SMODS.debuff_card(G.hand.highlighted[1], true, "nancy")
                G.hand.highlighted[1]:juice_up()
                card:juice_up(0.3, 0.5)
                play_sound('tarot2', 1, 0.4)
                G.E_MANAGER:add_event(Event({
                    blocking = false,
                    blockable = false,
                    trigger = 'after',
                    delay = 0.06*G.SETTINGS.GAMESPEED,
                    func = function()
                        play_sound('tarot2', 0.76, 0.4)
                        return true
                    end
                }))
                G.hand:unhighlight_all()
                SMODS.calculate_context({ playing_card_added = true, cards = {_card} })
                return true
            end
        }))
        delay(0.5)
    end,
    can_use = function(self, card)
        return G.hand and #G.hand.highlighted <= card.ability.extra.max_highlighted and #G.hand.highlighted > 0
    end
}

-- The Primer
SMODS.Consumable {
    key = 'primer',
    set = 'Tarot',
    discovered = false,
    atlas = "consumables",
    pos = { x = 1, y = 0 },
    config = { extra = { max_highlighted = 2, min_highlighted = 2 } },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = { key = 'nancy_modifiers', set = 'Other' }
        info_queue[#info_queue + 1] = { key = 'debuffed_playing_card', set = 'Other' }
        return { vars = { card.ability.extra.max_highlighted } }
    end,
    -- Mostly from Vanilla Remade's Death
    use = function(self, card, area, copier)
        -- Flip cards
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))
        for i = 1, #G.hand.highlighted do
            local percent = 1.15 - (i - 0.999) / (#G.hand.highlighted - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    G.hand.highlighted[i]:flip()
                    play_sound('card1', percent)
                    G.hand.highlighted[i]:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
        delay(0.2)
        -- Do the thing
        -- Figure out rightmost card based on screen position
        local rightmost = G.hand.highlighted[1]
        for i = 1, #G.hand.highlighted do
            if G.hand.highlighted[i].T.x > rightmost.T.x then
                rightmost = G.hand.highlighted[i]
            end
        end
        -- Figure out leftmost card if it's not rightmost card
        local leftmost
        for i = 1, #G.hand.highlighted do
            if G.hand.highlighted[i] ~= rightmost then
                leftmost = G.hand.highlighted[i]
            end
        end
        -- Do the thing fr
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.1,
            func = function()
                if leftmost.config.center.key == "c_base" and rightmost.config.center.key ~= "c_base" then
                    leftmost:set_ability(rightmost.config.center.key)
                end
                if not leftmost.edition and rightmost.edition then
                    leftmost:set_edition(rightmost.edition.key, true, true)
                end
                if not leftmost.seal and rightmost.seal then
                    leftmost:set_seal(rightmost.seal, true, true)
                end
                SMODS.debuff_card(rightmost, true, "nancy")
                return true
            end
        }))
        -- Unflip cards
        for i = 1, #G.hand.highlighted do
            local percent = 0.85 + (i - 0.999) / (#G.hand.highlighted - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    G.hand.highlighted[i]:flip()
                    play_sound('tarot2', percent, 0.6)
                    G.hand.highlighted[i]:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.2,
            func = function()
                G.hand:unhighlight_all()
                return true
            end
        }))
        delay(0.5)
    end,
    can_use = function(self, card)
        if G.hand and G.hand.highlighted then
            local rightmost = G.hand.highlighted[1]
            for i = 1, #G.hand.highlighted do
                if G.hand.highlighted[i].T.x > rightmost.T.x then
                    rightmost = G.hand.highlighted[i]
                end
            end
            return G.hand and #G.hand.highlighted >= card.ability.extra.min_highlighted and
                #G.hand.highlighted <= card.ability.extra.max_highlighted and not rightmost.debuff
        end
        return false
    end
}

-- The Offering
SMODS.Consumable {
    key = 'offering',
    set = 'Tarot',
    discovered = false,
    atlas = "consumables",
    pos = { x = 2, y = 0 },
    config = { extra = { max_highlighted = 1 } },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = { key = 'debuffed_playing_card', set = 'Other' }
        info_queue[#info_queue + 1] = { key = 'nancy_boostertags', set = 'Other' }
        return { vars = { card.ability.extra.max_highlighted } }
    end,
    use = function(self, card, area, copier)
        -- Debuff card
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.1,
            func = function()
                SMODS.debuff_card(G.hand.highlighted[1], true, "nancy")
                G.hand.highlighted[1]:juice_up()
                card:juice_up(0.3, 0.5)
                play_sound('tarot2', 1, 0.4)
                G.E_MANAGER:add_event(Event({
                    blocking = false,
                    blockable = false,
                    trigger = 'after',
                    delay = 0.06*G.SETTINGS.GAMESPEED,
                    func = function()
                        play_sound('tarot2', 0.76, 0.4)
                        return true
                    end
                }))
                return true
            end
        }))
        delay(0.5)
        -- Give random tag
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.1,
            func = function()
                local tag = pseudorandom_element({"tag_charm", "tag_ethereal", "tag_meteor", "tag_standard", "tag_buffoon"}, "nancy_offering")
                card:juice_up(0.3, 0.5)
                add_tag(Tag(tag))
                play_sound('generic1')
                play_sound('holo1', 1.2 + math.random() * 0.1, 0.4)
                return true
            end
        }))
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.2,
            func = function()
                G.hand:unhighlight_all()
                return true
            end
        }))
        delay(0.5)
    end,
    -- Usable if the 1 selected card has an edition and isn't debuffed
    can_use = function(self, card)
        return G.hand and #G.hand.highlighted <= card.ability.extra.max_highlighted and #G.hand.highlighted > 0
            and G.hand.highlighted[1].edition and not G.hand.highlighted[1].debuff
    end,
    in_pool = function(self, args)
        for _, _card in ipairs(G.playing_cards or {}) do
            if _card.edition then
                return true
            end
        end
        return false
    end
}

-- Flood
SMODS.Consumable {
    key = 'flood',
    set = 'Spectral',
    discovered = false,
    atlas = "consumables",
    pos = { x = 0, y = 1 },
    config = { extra = { hsize = -1 } },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = { key = 'e_negative_playing_card', set = 'Edition', config = { extra = 1 } }
        return { vars = { (G.GAME.nancy_flood or card.ability.extra.hsize) } }
    end,
    use = function(self, card, area, copier)
        -- Scaling init
        G.GAME.nancy_flood = G.GAME.nancy_flood or card.ability.extra.hsize
        -- The thing
        local targets = {}
        for _, _card in ipairs(G.hand.cards or {}) do
            if _card.config.center.key == "c_base" and not _card.edition then
                targets[#targets+1] = _card
            end
        end
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                -- Accounting for scaling happening before event
                G.hand:change_size(G.GAME.nancy_flood + 1)
                NegaNancy.makenegatives(targets)
                return true
            end
        }))
        -- Scaling update
        G.GAME.nancy_flood = G.GAME.nancy_flood + card.ability.extra.hsize
        -- Yeah
        delay(0.5)
    end,
    can_use = function(self, card)
        for _, _card in ipairs(G.hand.cards or {}) do
            if _card.config.center.key == "c_base" and not _card.edition then
                return true
            end
        end
        return false
    end
}

-- Mastery
SMODS.Consumable {
    key = 'mastery',
    set = 'Spectral',
    discovered = false,
    atlas = "consumables",
    pos = { x = 1, y = 1 },
    -- Partially from Vanilla Remade's Sigil
    use = function(self, card, area, copier)
        local targets = {}
        for _, _card in ipairs(G.hand.cards or {}) do
            if _card.config.center.key == "c_base" then
                targets[#targets+1] = _card
            end
        end
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))
        -- Flip cards
        for i = 1, #targets do
            local percent = 1.15 - (i - 0.999) / (#targets - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    targets[i]:flip()
                    play_sound('card1', percent)
                    targets[i]:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
        -- Enhance!
        for i = 1, #targets do
            G.E_MANAGER:add_event(Event({
                func = function()
                    local _card = targets[i]
                    local enh = SMODS.poll_enhancement{guaranteed = true}
                    _card:set_ability(enh)
                    return true
                end
            }))
        end
        -- Unflip cards
        for i = 1, #targets do
            local percent = 0.85 + (i - 0.999) / (#targets - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    targets[i]:flip()
                    play_sound('tarot2', percent, 0.6)
                    targets[i]:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
        delay(0.5)
    end,
    can_use = function(self, card)
        for _, _card in ipairs(G.hand.cards or {}) do
            if _card.config.center.key == "c_base" then
                return true
            end
        end
        return false
    end
}

-- Sacrifice
SMODS.Consumable {
    key = 'sacrifice',
    set = 'Spectral',
    discovered = false,
    atlas = "consumables",
    pos = { x = 2, y = 1 },
    config = { extra = { scaling = 2 } },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = { key = 'e_negative_playing_card', set = 'Edition', config = { extra = 1 } }
        info_queue[#info_queue + 1] = { key = 'tag_negative', set = 'Tag' }
        return { vars = { (G.GAME.nancy_sacrifice or card.ability.extra.scaling) } }
    end,
    use = function(self, card, area, copier)
        -- Init setup for global variable
        G.GAME.nancy_sacrifice = G.GAME.nancy_sacrifice or card.ability.extra.scaling
        -- Pick cards to destroy
        local targets = {}
        for _, _card in ipairs(G.hand.cards or {}) do
            if _card.edition and _card.edition.key == "e_negative" then
                targets[#targets+1] = _card
            end
        end
        local finaltargets = {}
        if #targets > G.GAME.nancy_sacrifice then
            for i = 1, G.GAME.nancy_sacrifice do
                local _card, index = pseudorandom_element(targets, "nancy_sacrifice")
                finaltargets[#finaltargets+1] = _card
                table.remove(targets, tonumber(index))
            end
        else
            finaltargets = targets
        end
        -- Increment variable
        G.GAME.nancy_sacrifice = G.GAME.nancy_sacrifice + card.ability.extra.scaling
        -- Award tag
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                card:juice_up(0.3, 0.5)
                add_tag(Tag("tag_negative"))
                play_sound('generic1')
                play_sound('holo1', 1.2 + math.random() * 0.1, 0.4)
                return true
            end
        }))
        delay(0.5)
        -- Sound effect
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.1,
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))
        -- Wario smash
        SMODS.destroy_cards(finaltargets)
        check_for_unlock{type = "nancy_sacrifice"}
        delay(0.5)
    end,
    can_use = function(self, card)
        local count = 0
        for _, _card in ipairs(G.hand.cards or {}) do
            if _card.edition and _card.edition.key == "e_negative" then
                count = count + 1
            end
        end
        if count >= (G.GAME.nancy_sacrifice or card.ability.extra.scaling) then return true end
        return false
    end,
    in_pool = function(self, args)
        for _, _card in ipairs(G.playing_cards or {}) do
            if _card.edition and _card.edition.key == "e_negative" then
                return true
            end
        end
        return false
    end
}

----- UPDATE 1 -----

-- Comet
SMODS.Consumable {
    key = "comet",
    set = "Planet",
    discovered = false,
    pos = { x = 0, y = 2 },
    atlas = "consumables",
    config = { extra = { odds = 2 } },
    loc_vars = function(self, info_queue, card)
        local hand = NegaNancy.get_most_played_hand()
        local num, denom = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, 'nancy_comet')
        return { vars = {
            num, denom,
            G.GAME.hands[hand].level,
            localize(hand, 'poker_hands'),
            colours = { (G.GAME.hands[hand].level == 1 and G.C.UI.TEXT_INACTIVE or G.C.HAND_LEVELS[math.min(7, G.GAME.hands[hand].level)]) }
        } }
    end,
    use = function(self, card, area, copier)
        if SMODS.pseudorandom_probability(card, 'nancy_comet', 1, card.ability.extra.odds) then
            local hand = NegaNancy.get_most_played_hand()
            SMODS.upgrade_poker_hands{hands = {hand}, level_up = 1, from = card}
        else
            -- From VRemade Wheel of Fortune
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    attention_text({
                        text = localize('k_nope_ex'),
                        scale = 1.3,
                        hold = 1.4,
                        major = card,
                        backdrop_colour = G.C.SECONDARY_SET.Planet,
                        align = (G.STATE == G.STATES.TAROT_PACK or G.STATE == G.STATES.SPECTRAL_PACK or G.STATE == G.STATES.SMODS_BOOSTER_OPENED) and
                            'tm' or 'cm',
                        offset = { x = 0, y = (G.STATE == G.STATES.TAROT_PACK or G.STATE == G.STATES.SPECTRAL_PACK or G.STATE == G.STATES.SMODS_BOOSTER_OPENED) and -0.2 or 0 },
                        silent = true
                    })
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',
                        delay = 0.06 * G.SETTINGS.GAMESPEED,
                        blockable = false,
                        blocking = false,
                        func = function()
                            play_sound('tarot2', 0.76, 0.4)
                            return true
                        end
                    }))
                    play_sound('tarot2', 1, 0.4)
                    card:juice_up(0.3, 0.5)
                    return true
                end
            }))
        end
    end,
    can_use = function(self, card)
        return true
    end,
    set_card_type_badge = function(self, card, badges)
        badges[#badges + 1] = create_badge(localize('nancy_celestialbadge'),
        get_type_colour(card.config.center or card.config, card), SMODS.ConsumableTypes.Planet.text_colour, 1.2)
    end
}

-- Asteroid
SMODS.Consumable {
    key = "asteroid",
    set = "Planet",
    discovered = false,
    pos = { x = 1, y = 2 },
    atlas = "consumables",
    config = { extra = { money = 10 } },
    loc_vars = function(self, info_queue, card)
        local hand = NegaNancy.get_most_played_hand()
        return { vars = {
            card.ability.extra.money,
            G.GAME.hands[hand].level,
            localize(hand, 'poker_hands'),
            colours = { (G.GAME.hands[hand].level == 1 and G.C.UI.TEXT_INACTIVE or G.C.HAND_LEVELS[math.min(7, G.GAME.hands[hand].level)]) }
        } }
    end,
    use = function(self, card, area, copier)
        local hand = NegaNancy.get_most_played_hand()
        SMODS.upgrade_poker_hands{hands = {hand}, level_up = -1, from = card}
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('timpani')
                card:juice_up(0.3, 0.5)
                ease_dollars(card.ability.extra.money, true)
                return true
            end
        }))
        delay(0.6)
    end,
    can_use = function(self, card)
        local hand = NegaNancy.get_most_played_hand()
        return G.GAME.hands[hand].level > 1
    end,
    set_card_type_badge = function(self, card, badges)
        badges[#badges + 1] = create_badge(localize('nancy_celestialbadge'),
        get_type_colour(card.config.center or card.config, card), SMODS.ConsumableTypes.Planet.text_colour, 1.2)
    end
}

-- The Sinker
SMODS.Consumable {
    key = 'sinker',
    set = 'Tarot',
    discovered = false,
    atlas = "consumables",
    pos = { x = 3, y = 0 },
    config = { extra = { max_highlighted = 1, odds = 2 } },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.e_foil
        info_queue[#info_queue + 1] = G.P_CENTERS.e_holo
        info_queue[#info_queue + 1] = G.P_CENTERS.e_polychrome
        local num, denom = SMODS.get_probability_vars(card, card.ability.extra.odds, 1, 'nancy_sinker')
        local display = "i like men"
        if G.hand and #G.hand.highlighted == card.ability.extra.max_highlighted then
            if SMODS.has_no_rank(G.hand.highlighted[1]) then
                display = localize('nancy_sinker_norank')
            else
                num, denom = SMODS.get_probability_vars(card, card.ability.extra.odds, G.hand.highlighted[1]:get_id(), 'nancy_sinker')
                display = num..localize('nancy_sinker_in')..denom
            end
        else
            display = localize('nancy_sinker_nocard')
        end
        return { vars = { num, card.ability.extra.max_highlighted, display } }
    end,
    use = function(self, card, area, copier)
        if SMODS.pseudorandom_probability(card, 'nancy_sinker', card.ability.extra.odds, G.hand.highlighted[1]:get_id()) then
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    card:juice_up(0.3, 0.5)
                    local edition = SMODS.poll_edition{key = "nancy_sinker", guaranteed = true, no_negative = true, options = {'e_foil', 'e_holo', 'e_polychrome'}}
                    G.hand.highlighted[1]:set_edition(edition, true)
                    return true
                end
            }))
            delay(0.6)
        else
            -- From VRemade Wheel of Fortune
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    attention_text({
                        text = localize('k_nope_ex'),
                        scale = 1.3,
                        hold = 1.4,
                        major = card,
                        backdrop_colour = G.C.SECONDARY_SET.Tarot,
                        align = (G.STATE == G.STATES.TAROT_PACK or G.STATE == G.STATES.SPECTRAL_PACK or G.STATE == G.STATES.SMODS_BOOSTER_OPENED) and
                            'tm' or 'cm',
                        offset = { x = 0, y = (G.STATE == G.STATES.TAROT_PACK or G.STATE == G.STATES.SPECTRAL_PACK or G.STATE == G.STATES.SMODS_BOOSTER_OPENED) and -0.2 or 0 },
                        silent = true
                    })
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',
                        delay = 0.06 * G.SETTINGS.GAMESPEED,
                        blockable = false,
                        blocking = false,
                        func = function()
                            play_sound('tarot2', 0.76, 0.4)
                            return true
                        end
                    }))
                    play_sound('tarot2', 1, 0.4)
                    card:juice_up(0.3, 0.5)
                    return true
                end
            }))
        end
    end,
    can_use = function(self, card)
        return G.hand and #G.hand.highlighted <= card.ability.extra.max_highlighted and #G.hand.highlighted > 0
            and not SMODS.has_no_rank(G.hand.highlighted[1]) and not G.hand.highlighted[1].edition
    end
}

-- Siphon
SMODS.Consumable {
    key = 'siphon',
    set = 'Spectral',
    discovered = false,
    atlas = "consumables",
    pos = { x = 3, y = 1 },
    use = function(self, card, area, copier)
        local edition = G.jokers.cards[1].edition.key
        local targets = {}
        for _, _card in ipairs(G.hand.cards or {}) do
            if not _card.edition then
                targets[#targets+1] = _card
            end
        end
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('glass'..math.random(1, 6), math.random()*0.2 + 0.9,0.5)
                play_sound('generic1', math.random()*0.2 + 0.9,0.5)
                card:juice_up(0.3, 0.5)
                G.jokers.cards[1]:set_edition(nil, true)
                return true
            end
        }))
        delay(0.6)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                --
                local sound, per, vol = 'gold_seal', 1.2, 0.4
                if edition == 'e_foil' then sound, per, vol = 'foil1', 1.2, 0.4 end
                if edition == 'e_holo' then sound, per, vol = 'holo1', 1.2*1.58, 0.4 end
                if edition == 'e_polychrome' then sound, per, vol = 'polychrome1', 1.2, 0.7 end
                --
                if edition == 'e_negative' then NegaNancy.makenegatives(targets) else
                    for _, _card in ipairs(targets) do
                        _card:juice_up()
                        _card:set_edition(edition, true, true)
                    end
                    play_sound(sound, per, vol)
                end
                return true
            end
        }))
        delay(0.6)
    end,
    can_use = function(self, card)
        if G.jokers and #G.jokers.cards > 0 and G.jokers.cards[1].edition then
            for _, _card in ipairs(G.hand.cards or {}) do
                if not _card.edition then
                    return true
                end
            end
        end
        return false
    end
}