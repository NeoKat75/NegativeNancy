-- Sleeve atlas
SMODS.Atlas {
    key = "sleeves",
    path = "sleeves.png",
    px = 73,
    py = 95
}

CardSleeves.Sleeve {
    key = "negative",
    atlas = "sleeves",
    pos = { x = 0, y = 0 },
    unlocked = true,
    loc_vars = function(self)
        local key, vars
        if self.get_current_deck_key() == "b_nancy_negative" then
            key = self.key.."_alt"
            self.config = { voucher = "v_nancy_scarf" }
            vars = { localize{type = 'name_text', key = self.config.voucher, set = 'Voucher'} }
        else
            key = self.key
            self.config = { extra = { joker = "j_nancy_negativenancy"} }
            vars = { localize{type = 'name_text', key = self.config.extra.joker, set = 'Joker'} }
        end
        return { key = key, vars = vars }
    end,
    apply = function(self, sleeve)
        if self.get_current_deck_key() == "b_nancy_negative" then
            CardSleeves.Sleeve.apply(sleeve)
        else
            local deck = SMODS.Back.obj_table["b_nancy_negative"]
            deck.apply(deck, sleeve)
        end
    end
}

CardSleeves.Sleeve {
    key = "tempest",
    atlas = "sleeves",
    pos = { x = 1, y = 0 },
    unlocked = false,
    unlock_condition = { deck = "b_nancy_negative", stake = "stake_white" },
    loc_vars = function(self)
        local key
        if self.get_current_deck_key() == "b_nancy_tempest" then
            key = self.key.."_alt"
        else
            key = self.key
        end
        return { key = key }
    end,
    calculate = function(self, sleeve, context)
        -- Deck+sleeve func in lovely patch
        if self.get_current_deck_key() ~= "b_nancy_tempest" then
            local deck = SMODS.Back.obj_table["b_nancy_tempest"]
            deck.calculate(deck, sleeve, context)
        end
    end
}

CardSleeves.Sleeve {
    key = "hoarder",
    atlas = "sleeves",
    pos = { x = 2, y = 0 },
    unlocked = false,
    unlock_condition = { deck = "b_nancy_negative", stake = "stake_white" },
    loc_vars = function(self)
        local key, vars
        if self.get_current_deck_key() == "b_nancy_hoarder" then
            key = self.key.."_alt"
            self.config = { extra = { value = 1 } }
            vars = { self.config.extra.value, colours = { G.C.RENTAL } }
        else
            key = self.key
            vars = { colours = { G.C.RENTAL } }
        end
        return { key = key, vars = vars }
    end,
    calculate = function(self, sleeve, context)
        if self.get_current_deck_key() == "b_nancy_hoarder" then
            if context.end_of_round and context.game_over == false and context.main_eval then
                local yes = false
                for _, joker in ipairs(G.jokers.cards) do
                    if joker.ability.rental and joker.set_cost then
                        yes = true
                        joker.ability.extra_value = (joker.ability.extra_value or 0) + sleeve.config.extra.value
                        joker:set_cost()
                    end
                end
                if yes then return { message = localize('k_val_up'), colour = G.C.MONEY } end
            end
        else
            local deck = SMODS.Back.obj_table["b_nancy_hoarder"]
            deck.calculate(deck, sleeve, context)
        end
    end
}

CardSleeves.Sleeve {
    key = "chaotic",
    atlas = "sleeves",
    pos = { x = 3, y = 0 },
    unlocked = false,
    unlock_condition = { deck = "b_nancy_hoarder", stake = "stake_white" },
    loc_vars = function(self)
        local key, vars
        if self.get_current_deck_key() == "b_nancy_chaotic" then
            key = self.key.."_alt"
        else
            key = self.key
            self.config = { ante_scaling = 2 }
            vars = { self.config.ante_scaling }
        end
        return { key = key, vars = vars }
    end,
    apply = function(self, sleeve)
        local deck = SMODS.Back.obj_table["b_nancy_chaotic"]
        deck.apply(deck, sleeve)
        if self.get_current_deck_key() ~= "b_nancy_chaotic" then
            CardSleeves.Sleeve.apply(sleeve)
        end
    end
}

CardSleeves.Sleeve {
    key = "crumpled",
    atlas = "sleeves",
    pos = { x = 4, y = 0 },
    unlocked = false,
    unlock_condition = { deck = "b_nancy_hoarder", stake = "stake_white" },
    loc_vars = function(self)
        local key, vars
        if self.get_current_deck_key() == "b_nancy_crumpled" then
            key = self.key.."_alt"
            self.config = { extra = { money = 2 } }
            vars = { self.config.extra.money }
        else
            key = self.key
            self.config = { joker_slot = -4 }
            -- self.effect for compat with the deck calculate
            self.effect = { config = { extra = { hsize = -1, jimbos = 2, penalty = 0, newpenalty = 0 } } }
            vars = { self.effect.config.extra.hsize, self.effect.config.extra.jimbos }
        end
        return { key = key, vars = vars }
    end,
    apply = function(self, sleeve)
        if self.get_current_deck_key() ~= "b_nancy_crumpled" then
            CardSleeves.Sleeve.apply(sleeve)
            local deck = SMODS.Back.obj_table["b_nancy_crumpled"]
            deck.apply(deck, sleeve)
        end
    end,
    calculate = function(self, sleeve, context)
        if self.get_current_deck_key() ~= "b_nancy_crumpled" then
            local deck = SMODS.Back.obj_table["b_nancy_crumpled"]
            deck.calculate(deck, sleeve, context)
        end
    end,
    calc_dollar_bonus = function(self, sleeve)
        if self.get_current_deck_key() == "b_nancy_crumpled" and #G.jokers.cards > 0 then
            return #G.jokers.cards * sleeve.config.extra.money
        end
    end
}