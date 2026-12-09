NegaNancy = SMODS.current_mod

-- Mod icon atlas
SMODS.Atlas {
    key = "modicon",
    path = "icon.png",
    px = 34,
    py = 34
}

function NegaNancy.menu_cards()
    return {
		{ key = 'j_nancy_negativenancy' },
        remove_original = true
	}
end

NegaNancy.description_loc_vars = function()
    return { background_colour = G.C.CLEAR, text_colour = G.C.WHITE, scale = 1.3 }
end

function NegaNancy.calculate(self, context)
    -- Use Booster Tags when entering shop
    if context.starting_shop and next(G.GAME.tags) then
        for _, tag in ipairs(G.GAME.tags) do
            if tag:apply_to_run{type = 'new_blind_choice'} then break end
        end
    end
    -- Use Edition Tags when exiting a booster pack
    if context.ending_booster and next(G.GAME.tags) and G.shop_jokers and G.shop_jokers.cards then
        for k, card in ipairs(G.shop_jokers.cards) do
            for kk, tag in ipairs(G.GAME.tags) do
                if tag:apply_to_run{type = 'store_joker_modify', card = card} then break end
            end
        end
    end
    -- Prevent Edition Tags from triggering if there are Booster Tags left
    if context.prevent_tag_trigger and context.prevent_tag_trigger.config.type == 'store_joker_modify' then
        for _, tag in ipairs(G.GAME.tags) do
            if tag.config.type == 'new_blind_choice' then return { prevent_trigger = true } end
        end
    end
    -- Shredder Tag
    if (context.after and (G.GAME.chips + SMODS.last_hand_score) >= G.GAME.blind.chips) and next(G.GAME.tags) then
        for _, tag in ipairs(G.GAME.tags) do
            if tag:apply_to_run{type = 'nancy_shredder'} then break end
        end
    end
    -- Velvet Dreams achievement
    if context.after and #context.scoring_hand >= 22 then check_for_unlock{type = "nancy_scoredeck"} end
    -- In a Real Bind achievement
    if context.end_of_round and not context.game_over and context.main_eval then
        local count = 0
        for _, joker in ipairs(G.jokers.cards) do
            if joker.ability.nancy_binding then count = count + 1 end
        end
        if count >= 5 then check_for_unlock{type = "nancy_inabind"} end
    end
    -- Valued Handiwork achievement
    if (context.hand_drawn or context.other_drawn) then check_for_unlock{type = "nancy_handsize"} end
end

loc_colour()
G.ARGS.LOC_COLOURS.nancy_emerald = HEX('068b54')

assert(SMODS.load_file("src/utils/functions.lua"))()
assert(SMODS.load_file("src/utils/hooks.lua"))()

assert(SMODS.load_file("src/jokers.lua"))()
assert(SMODS.load_file("src/consumables.lua"))()
assert(SMODS.load_file("src/vouchers.lua"))()
assert(SMODS.load_file("src/tags.lua"))()
assert(SMODS.load_file("src/decks.lua"))()
assert(SMODS.load_file("src/stakes.lua"))()
assert(SMODS.load_file("src/blinds.lua"))()

assert(SMODS.load_file("src/challenges.lua"))()
assert(SMODS.load_file("src/achievements.lua"))()

assert(SMODS.load_file("src/quips.lua"))()

if CardSleeves then assert(SMODS.load_file("src/sleeves.lua"))() end