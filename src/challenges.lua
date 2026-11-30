---@diagnostic disable: undefined-field

SMODS.Challenge {
    key = 'showcase',
    button_colour = HEX('BF00BF'),
    jokers = { { id = 'j_nancy_negativenancy' }, { id = 'j_nancy_usefuljoker' } },
    rules = { custom = {
        { id = 'nancy_showcase_1' },
        { id = 'nancy_showcase_2' }
    } },
    restrictions = {
        banned_cards = { { id = 'j_luchador' }, { id = 'j_chicot' }, { id = 'v_hieroglyph' }, { id = 'v_directors_cut' } },
        banned_tags = { { id = 'tag_boss' } }
    },
    apply = function(self)
        for k, v in pairs(G.P_BLINDS) do
            if not v.original_mod and v.key ~= 'bl_small' and v.key ~= 'bl_big' then
                G.GAME.banned_keys[v.key] = true
            end
        end
    end,
    unlocked = function(self)
        return true
    end
}

SMODS.Challenge {
    key = 'stairway',
    button_colour = HEX('BF00BF'),
    jokers = {
        { id = 'j_nancy_stairwell' }, { id = 'j_nancy_stairwell' }, { id = 'j_joker' },
        { id = 'j_nancy_stairwell' }, { id = 'j_nancy_stairwell' }
    },
    rules = { custom = { { id = 'nancy_stairway' } } },
    restrictions = {
        banned_cards = {
            { id = 'j_matador' }, { id = 'j_nancy_stimuluscheque' },
            { id = 'j_nancy_decorativejoker' }, { id = 'j_nancy_consolationprize' }
        },
        banned_tags = { { id = 'tag_nancy_shredder' } },
        banned_other = {
            { id = 'bl_nancy_desert', type = 'blind' },
            { id = 'bl_nancy_filter', type = 'blind' },
            { id = 'bl_nancy_purse', type = 'blind' }
        }
    },
    apply = function(self)
        G.E_MANAGER:add_event(Event({
            func = function()
                for _, card in ipairs(G.playing_cards) do
                    SMODS.debuff_card(card, true, 'nancy_stairway')
                end
                return true
            end
        }))
    end,
    calculate = function(self, context)
        if context.playing_card_added then
            for _, card in ipairs(context.cards) do
                if not (card.edition and card.edition.key == "e_negative") then
                    SMODS.debuff_card(card, true, 'nancy_stairway')
                end
            end
        end
    end,
    unlocked = function(self)
        return G.PROFILES[G.SETTINGS.profile].challenge_progress.completed["c_nancy_showcase"]
    end
}

SMODS.Challenge {
    key = 'printing',
    button_colour = HEX('BF00BF'),
    jokers = { { id = 'j_certificate' }, { id = 'j_nancy_laminator' } },
    rules = { custom = { { id = 'nancy_printing' } } },
    restrictions = {
        banned_cards = {
            { id = 'j_midas_mask' }, { id = 'c_familiar' }, { id = 'c_grim' },
            { id = 'c_incantation' }, { id = 'v_illusion' }
        },
        banned_other = { { id = 'bl_nancy_file', type = 'blind' } }
    },
    apply = function(self)
        local pool = SMODS.get_clean_pool('Enhanced')
        for _, enh in ipairs(pool) do G.GAME.banned_keys[enh] = true end
    end,
    calculate = function(self, context)
        if context.setting_ability and context.other_card.playing_card and context.new ~= 'c_base' then
            context.other_card:set_ability('c_base')
        end
    end,
    unlocked = function(self)
        return G.PROFILES[G.SETTINGS.profile].challenge_progress.completed["c_nancy_showcase"]
    end
}

SMODS.Challenge {
    key = 'reroll',
    button_colour = HEX('BF00BF'),
    jokers = { { id = 'j_nancy_onthehouse', edition = 'negative' } },
    rules = { modifiers = { { id = 'reroll_cost', value = 50 } } },
    restrictions = {
        banned_cards = { { id = 'j_chaos' }, { id = 'v_reroll_surplus' } },
        banned_tags = { { id = 'tag_d_six' } }
    },
    unlocked = function(self)
        return G.PROFILES[G.SETTINGS.profile].challenge_progress.completed["c_nancy_showcase"]
    end
}

SMODS.Challenge {
    key = 'vandalism',
    button_colour = HEX('BF00BF'),
    jokers = { { id = 'j_nancy_streetart', eternal = true } },
    restrictions = { banned_cards = {
        { id = 'j_runner' }, { id = 'j_blue_joker' }, { id = 'j_square' }, { id = 'j_stone' }, { id = 'j_bull' },
        { id = 'j_castle' }, { id = 'j_wee' }, { id = 'j_nancy_keepsakes' }, { id = 'j_nancy_postmodernjoker' },
        { id = 'j_nancy_deepocean' },
        { id = 'j_ceremonial' }, { id = 'j_abstract' }, { id = 'j_ride_the_bus' }, { id = 'j_green_joker' },
        { id = 'j_red_card' }, { id = 'j_erosion' }, { id = 'j_fortune_teller' }, { id = 'j_flash' }, { id = 'j_trousers' },
        { id = 'j_swashbuckler' }, { id = 'j_bootstraps' }, { id = 'j_nancy_frugaljoker' }, { id = 'j_nancy_slotmachine' },
        { id = 'j_nancy_packofbuffoons' }, { id = 'j_nancy_decorativejoker' },
        { id = 'j_stencil' }, { id = 'j_steel_joker' }, { id = 'j_constellation' }, { id = 'j_madness' },
        { id = 'j_vampire' }, { id = 'j_hologram' }, { id = 'j_obelisk' }, { id = 'j_lucky_cat' },
        { id = 'j_campfire' }, { id = 'j_throwback' }, { id = 'j_glass' }, { id = 'j_hit_the_road' },
        { id = 'j_nancy_countjokula' }, { id = 'j_caino' }, { id = 'j_yorick' }
    } },
    unlocked = function(self)
        return G.PROFILES[G.SETTINGS.profile].challenge_progress.completed["c_nancy_showcase"]
    end
}

SMODS.Challenge {
    key = 'starstruck',
    button_colour = HEX('BF00BF'),
    jokers = { { id = 'j_astronomer', perishable = true } },
    vouchers = { { id = "v_planet_merchant" } },
    rules = { custom = { { id = 'nancy_starstruck_1' }, { id = 'nancy_starstruck_2' } } },
    restrictions = { banned_cards = {
        { id = 'j_constellation' }, { id = 'j_satellite' }, { id = 'j_astronomer'}, { id = 'v_telescope' }
    } },
    calculate = function(self, context)
        -- When selecting hand
        if context.debuff_hand and context.check and G.GAME.hands
            and G.GAME.hands[context.scoring_name].played >= G.GAME.hands[context.scoring_name].level
        then
            local facedown = false
            if G.hand.highlighted then
                for _, card in ipairs(G.hand.highlighted) do
                    if card.facing == "back" then facedown = true; break end
                end
            end
            if not facedown then
                local deck
                if G.deck and next(G.deck.cards) then
                    deck = G.deck.cards[1]
                else
                    deck = G.deck
                end
                return {
                    debuff = true,
                    debuff_text = context.scoring_name.." cannot be played!",
                    debuff_source = deck
                }
            end
        end
        -- When playing hand, the amount played already went up
        if context.debuff_hand and not context.check and G.GAME.hands
            and G.GAME.hands[context.scoring_name].played > G.GAME.hands[context.scoring_name].level
        then
            local deck
            if G.deck and next(G.deck.cards) then
                deck = G.deck.cards[1]
            else
                deck = G.deck
            end
            return {
                debuff = true,
                debuff_text = context.scoring_name.." cannot be played!",
                debuff_source = deck
            }
        end
    end,
    unlocked = function(self)
        return G.PROFILES[G.SETTINGS.profile].challenge_progress.completed["c_nancy_showcase"]
    end
}

SMODS.Challenge {
    key = 'lowp',
    button_colour = HEX('BF00BF'),
    rules = { custom = { { id = 'nancy_lowp_1' }, { id = 'nancy_lowp_2' } } },
    apply = function(self)
        G.GAME.nancy_lowp_score = 0
    end,
    calculate = function(self, context)
        if context.first_hand_drawn and G.GAME.nancy_lowp_score > 0 then
            G.GAME.blind.chips = math.floor(G.GAME.blind.chips + G.GAME.nancy_lowp_score)
            G.GAME.blind.chip_text = number_format(G.GAME.blind.chips)
            NegaNancy.wiggle_blind()
            if G.deck and next(G.deck.cards) then
                G.deck.cards[1]:juice_up()
            else
                G.deck:juice_up()
            end
        end
        if context.end_of_round and context.main_eval then
            G.GAME.nancy_lowp_score = G.GAME.chips - G.GAME.blind.chips
            if G.GAME.nancy_lowp_score < 0 then G.GAME.nancy_lowp_score = 0 end
            if G.deck and next(G.deck.cards) then
                SMODS.calculate_effect({message = '+'..number_format(G.GAME.nancy_lowp_score), delay = 3}, G.deck.cards[1])
            else
                SMODS.calculate_effect({message = '+'..number_format(G.GAME.nancy_lowp_score), delay = 3}, G.deck)
            end
        end
    end,
    unlocked = function(self)
        return G.PROFILES[G.SETTINGS.profile].challenge_progress.completed["c_nancy_showcase"]
    end
}

SMODS.Challenge {
    key = 'high',
    button_colour = HEX('BF00BF'),
    jokers = { { id = 'j_splash', eternal = true, edition = 'negative' }, { id = 'j_joker' }, },
    rules = { custom = { { id = 'nancy_high' } } },
    restrictions = { banned_other = {
        { id = 'bl_mouth', type = 'blind' }, { id = 'bl_nancy_crowd', type = 'blind' }
    } },
    calculate = function(self, context)
        if context.debuff_hand and context.check and context.scoring_name ~= "High Card" then
            local facedown = false
            if G.hand.highlighted then
                for _, card in ipairs(G.hand.highlighted) do
                    if card.facing == "back" then facedown = true; break end
                end
            end
            if not facedown then
                local deck
                if G.deck and next(G.deck.cards) then
                    deck = G.deck.cards[1]
                else
                    deck = G.deck
                end
                return {
                    debuff = true,
                    debuff_text = "Only High Card is allowed!",
                    debuff_source = deck
                }
            end
        end
        if context.debuff_hand and not context.check and context.scoring_name ~= "High Card" then
            local deck
            if G.deck and next(G.deck.cards) then
                deck = G.deck.cards[1]
            else
                deck = G.deck
            end
            return {
                debuff = true,
                debuff_text = "Only High Card is allowed!",
                debuff_source = deck
            }
        end
    end,
    unlocked = function(self)
        return G.PROFILES[G.SETTINGS.profile].challenge_progress.completed["c_nancy_showcase"]
    end
}

SMODS.Challenge {
    key = 'dance',
    button_colour = HEX('BF00BF'),
    jokers = { { id = 'j_joker' } },
    consumeables = { { id = 'c_world' }, { id = 'c_strength' } },
    deck = { type = 'Challenge Deck', edition = 'negative' },
    rules = { custom = { { id = 'nancy_dance' } } },
    restrictions = {
        banned_other = { { id = 'bl_mouth', type = 'blind' }, { id = 'bl_nancy_purse', type = 'blind' } },
        banned_cards = {
            { id = 'j_nancy_windowshopping' }, { id = 'j_nancy_countjokula' }, { id = 'j_nancy_frugaljoker' },
            { id = 'j_nancy_deepocean' }, { id = 'j_nancy_lackofthedraw' }
        }
    },
    config = { extra = "High Card" },
    apply = function(self)
        -- For hands to be selectable by the challenge & for secret planets to spawn
        for handname, _ in pairs(G.GAME.hands) do
            G.GAME.hands[handname].visible = true
            G.GAME.hands[handname].played = 1
        end
        G.E_MANAGER:add_event(Event({
            func = function()
                local _poker_hands = {}
                for handname, _ in pairs(G.GAME.hands) do
                    if SMODS.is_poker_hand_visible(handname) then
                        _poker_hands[#_poker_hands + 1] = handname
                    end
                end
                self.config.extra = pseudorandom_element(_poker_hands, 'nancy_dance')
                return true
            end
        }))
    end,
    calculate = function(self, context)
        if context.debuff_hand and context.check and context.scoring_name ~= self.config.extra then
            local facedown = false
            if G.hand.highlighted then
                for _, card in ipairs(G.hand.highlighted) do
                    if card.facing == "back" then facedown = true; break end
                end
            end
            if not facedown then
                local deck
                if G.deck and next(G.deck.cards) then
                    deck = G.deck.cards[1]
                else
                    deck = G.deck
                end
                return {
                    debuff = true,
                    debuff_text = "Only "..self.config.extra.." is allowed!",
                    debuff_source = deck
                }
            end
        end
        if context.debuff_hand and not context.check and context.scoring_name ~= self.config.extra then
            local deck
            if G.deck and next(G.deck.cards) then
                deck = G.deck.cards[1]
            else
                deck = G.deck
            end
            return {
                debuff = true,
                debuff_text = "Only "..self.config.extra.." is allowed!",
                debuff_source = deck
            }
        end
        if context.starting_shop then
            local _poker_hands = {}
            for handname, _ in pairs(G.GAME.hands) do
                if SMODS.is_poker_hand_visible(handname) and handname ~= self.config.extra then
                    _poker_hands[#_poker_hands + 1] = handname
                end
            end
            self.config.extra = pseudorandom_element(_poker_hands, 'nancy_dance')
            if G.deck and next(G.deck.cards) then
                SMODS.calculate_effect({message = self.config.extra, delay = 3}, G.deck.cards[1])
            else
                SMODS.calculate_effect({message = self.config.extra, delay = 3}, G.deck)
            end
        end
        if context.setting_blind then
            if G.deck and next(G.deck.cards) then
                SMODS.calculate_effect({message = self.config.extra, delay = 3}, G.deck.cards[1])
            else
                SMODS.calculate_effect({message = self.config.extra, delay = 3}, G.deck)
            end
        end
    end,
    unlocked = function(self)
        return G.PROFILES[G.SETTINGS.profile].challenge_progress.completed["c_nancy_showcase"]
    end
}

SMODS.Challenge {
    key = 'victory',
    button_colour = HEX('BF00BF'),
    jokers = { { id = 'j_nancy_exposuretherapy', eternal = true, edition = 'negative' }, { id = 'j_nancy_negativenancy' } },
    consumeables = { { id = 'c_nancy_mastery' } },
    rules = { custom = { { id = 'nancy_victory_1' }, { id = 'nancy_victory_2' } } },
    apply = function(self)
        for k, v in pairs(G.P_BLINDS) do
            if not v.original_mod and string.sub(v.key, 1, 8) == "bl_final" then
                G.GAME.banned_keys[v.key] = true
            end
        end
        if G.GAME.stake ~= G.P_STAKES.stake_nancy_emerald.order then
            G.GAME.stake = G.P_STAKES.stake_nancy_emerald.order
            SMODS.setup_stake(G.P_STAKES.stake_nancy_emerald.order)
        end
    end,
    unlocked = function(self)
        for _, ch in pairs(G.CHALLENGES) do
            if ch.original_mod and ch.original_mod.id == 'nancy' and ch.id ~= "c_nancy_victory"
                and not G.PROFILES[G.SETTINGS.profile].challenge_progress.completed[ch.id]
            then return false end
        end
        return true
    end
}