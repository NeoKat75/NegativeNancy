return {
    descriptions = {
        Back = {
            b_nancy_negative = {
                name = "Negative Deck",
                text = {
                    "Start run with",
                    "{C:dark_edition,T:j_nancy_negativenancy}#1#"
                }
            },
            b_nancy_tempest = {
                name = "Tempest Deck",
                text = {
                    "Unscored cards are",
                    "{C:red}discarded{} when played"
                },
                unlock = {
                    "Win a run with",
                    "{C:enhanced}#1#",
                    "on any difficulty"
                }
            },
            b_nancy_chaotic = {
                name = "Chaotic Deck",
                text = {
                    "All card {C:enhanced,T:nancy_modifiers}modifiers{} in",
                    "deck are {C:green}randomized",
                    "{C:red}X#1#{} base Blind size"
                },
                unlock = {
                    "Win a run with",
                    "{C:enhanced}#1#",
                    "on any difficulty"
                }
            },
            b_nancy_crumpled = {
                name = "Crumpled Deck",
                text = {
                    "{C:legendary,E:1}Unlimited{} Joker slots",
                    "{C:red}#1#{} hand size for",
                    "every {C:attention}#2#{} Jokers owned"
                },
                unlock = {
                    "Win a run with",
                    "{C:enhanced}#1#",
                    "on any difficulty"
                }
            },
            b_nancy_hoarder = {
                name = "Hoarder Deck",
                text = {
                    "After defeating",
                    "each {C:attention}Boss Blind{}, a",
                    "random Joker becomes",
                    "{C:dark_edition,T_set:Edition,T:e_negative}Negative{} & {V:1,T_set:Other,T_vars:3,T:rental}Rental"
                },
                unlock = {
                    "Win a run with",
                    "{C:enhanced}#1#",
                    "on any difficulty"
                }
            },
        },
        Blind = {
            bl_nancy_desert = {
                name = "The Desert",
                text = {
                    "Editioned playing",
                    "cards are debuffed"
                }
            },
            bl_nancy_filter = {
                name = "The Filter",
                text = {
                    "Editioned cards are",
                    "drawn face down"
                }
            },
            bl_nancy_purse = {
                name = "The Purse",
                text = {
                    "Editioned cards",
                    "are shuffled to",
                    "bottom of deck"
                }
            },
            bl_nancy_dam = {
                name = "The Dam",
                text = {
                    "Score requirement",
                    "increases by 2%",
                    "per card drawn"
                }
            },
            bl_nancy_crowd = {
                name = "The Crowd",
                text = {
                    "Unscored cards are",
                    "returned to hand",
                    "after played"
                }
            },
            bl_nancy_wrench = {
                name = "The Wrench",
                text = {
                    "#1# in #2# chance for",
                    "each scored card",
                    "to be destroyed",
                    "after played"
                }
            },
            bl_nancy_file = {
                name = "The File",
                text = {
                    "All scored cards",
                    "lose enhancements",
                    "after played"
                }
            },
            bl_nancy_final_sun = {
                name = "Tourmaline Sun",
                text = {
                    "All cards not",
                    "in scoring hand",
                    "are debuffed",
                    "after hand is played"
                }
            }
        },
        Edition={},
        Enhanced={},
        Joker = {
            j_nancy_exposuretherapy_notip = {
                name = "Exposure Therapy",
                text = {
                    "All {C:attention}played{} and held {C:attention}in hand",
                    "{C:dark_edition}Negative{} cards count in scoring"
                }
            },
            j_nancy_exposuretherapy_yestip = {
                name = "Exposure Therapy",
                text = {
                    {
                        "All {C:attention}played{} and held {C:attention}in hand",
                        "{C:dark_edition}Negative{} cards count in scoring",
                    },
                    {
                        "{C:inactive}(Try it in the {C:nancy_emerald}#1# {C:inactive}challenge!)"
                    }
                }
            },
            j_nancy_streetart = {
                name = "Street Art",
                text = {
                    {
                        "This Joker gains Chips & Mult {C:red}lost",
                        "from {C:attention}poker hand{} downgrades",
                        "{C:inactive}(Currently {C:chips}+#1# {C:inactive}Chips & {C:mult}+#2# {C:inactive}Mult)"
                    },
                    {
                        "{C:red}Downgrades{} played {C:attention}poker hands"
                    }
                }
            },
            j_nancy_cutoffcard = {
                name = "Cutoff Card",
                text = {
                    "Once per round,",
                    "sell a {C:attention}consumable",
                    "to {C:red}destroy{} a random",
                    "card held {C:attention}in hand"
                }
            },
            j_nancy_qualityoflife = {
                name = "Quality of Life",
                text = {
                    "When drawing a hand of cards",
                    "inside a {C:red}Booster Pack{},",
                    "upgrade the {C:attention}highest{} ranking",
                    "{C:attention}poker hand{} present"
                }
            },
            j_nancy_returnpolicy = {
                name = "Return Policy",
                text = {
                    {
                        "Sell {C:attention}#1#{} Jokers to create a",
                        "free {C:attention}Rarity Tag{} based on",
                        "{C:attention}last sold{} Joker's rarity",
                        "{C:inactive}(Currently {C:attention}#2#{C:inactive}/#1#)"
                    },
                    {
                        "Requirement increases",
                        "by {C:attention}#3#{} after each use"
                    }
                }
            },
            j_nancy_expiredcoupon = {
                name = "Expired Coupon",
                text = {
                    "While in a round, sell",
                    "this Joker to {C:attention}reduce",
                    "the current Blind's",
                    "requirement by {C:attention}#1#%"
                }
            },
            j_nancy_packofbuffoons = {
                name = "Pack of Buffoons",
                text = {
                    "{C:mult}+#1#{} Mult per {C:attention}unique{} Joker",
                    "obtained during this run",
                    "{C:inactive}(Currently {C:mult}+#2# {C:inactive}Mult)"
                }
            },
            j_nancy_consolationprize = {
                name = "Consolation Prize",
                text = {
                    "Create a random {C:tarot}Tarot",
                    "card if {C:attention}poker hand",
                    "contains a {C:red}debuffed{} card",
                    "{C:inactive}(Must have room)"
                }
            },
            j_nancy_exorcist = {
                name = "Exorcist",
                text = {
                    "{X:mult,C:white}X#1#{} Mult if a {C:dark_edition}Negative",
                    "playing card has been",
                    "{C:red}destroyed{} this Ante",
                    "{C:inactive}#2#"
                }
            },
            j_nancy_pumpdump = {
                name = "Pump & Dump",
                text = {
                    {
                        "Earn {C:money}$#2#{} at",
                        "end of round"
                    },
                    {
                        "Payout increases",
                        "by {C:money}$#1#{} when a",
                        "{C:dark_edition}Negative{} playing card",
                        "is {C:red}destroyed"
                    }
                }
            },
            j_nancy_deepocean = {
                name = "Deep Ocean",
                text = {
                    "This Joker gains {C:chips}+#1#{} Chips",
                    "per {C:attention}consecutive{} hand played",
                    "with a scoring {C:dark_edition}Negative{} card",
                    "{C:inactive}(Currently {C:chips}+#2# {C:inactive}Chips)"
                }
            },
            j_nancy_doubletake = {
                name = "Double Take",
                text = {
                    "{C:green}#1# in #2#{} chance to",
                    "retrigger each",
                    "{C:dark_edition}Negative{} card {C:attention}played",
                    "and held {C:attention}in hand"
                }
            },
            j_nancy_lackofthedraw = {
                name = "#2# of the Draw",
                text = {
                    "If {C:red}discard{} contains {C:attention}#1#",
                    "{C:dark_edition}Negative{} cards, create a",
                    "random {C:spectral}Spectral{} card",
                    "{C:inactive}(Must have room)"
                }
            },
            j_nancy_initiation = {
                name = "Initiation",
                text = {
                    "{C:legendary}Permanently{} gain {C:attention}+#1#{} hand size",
                    "after hand is played if all",
                    "cards held {C:attention}in hand{} are {C:dark_edition}Negative",
                    "{C:red,E:2}self-destructs"
                }
            },
            j_nancy_decorativejoker = {
                name = "Decorative Joker",
                text = {
                    "{C:mult}+#1#{} Mult for each {C:red}debuffed",
                    "card in your {C:attention}full deck",
                    "{C:inactive}(Currently {C:mult}+#2#{C:inactive} Mult)"
                }
            },
            j_nancy_stimuluscheque = {
                name = "Stimulus Cheque",
                text = {
                    "This Joker gives {C:money}$#1#{} per",
                    "{C:red}debuffed{} card {C:attention}in hand",
                    "when hand is played"
                }
            },
            j_nancy_slotmachine = {
                name = "Slot Machine",
                text = {
                    {
                        "This Joker gains {C:mult}+#1#{} Mult",
                        "if played hand contains",
                        "{C:attention}any{} scoring {C:attention}7{}s",
                        "{C:inactive}(Currently {C:mult}+#2#{C:inactive} Mult)"
                    },
                    {
                        "Permanently {C:red}debuffs",
                        "scored {C:attention}7{}s after played"
                    }
                }
            },
            j_nancy_frugaljoker = {
                name = "Frugal Joker",
                text = {
                    "This Joker gains {C:mult}+#1#{} Mult when",
                    "a {C:dark_edition}Negative{} card is {C:red}discarded",
                    "{C:inactive}(Currently {C:mult}+#2#{C:inactive} Mult)"
                }
            },
            j_nancy_keepsakes = {
                name = "Keepsakes",
                text = {
                    "{C:chips}+#1#{} Chip for each {C:attention}unique{} card in",
                    "your {C:attention}full deck{}, including {C:enhanced}modifiers",
                    "{C:inactive}(Currently {C:chips}+#2#{C:inactive} Chips)"
                }
            },
            j_nancy_postmodernjoker = {
                name = "Post-Modern Joker",
                text = {
                    "{C:chips}+#1#{} Chips for each remaining",
                    "{C:dark_edition}Negative{} card in {C:attention}deck",
                    "{C:inactive}(Currently {C:chips}+#2#{C:inactive} Chips)"
                }
            },
            j_nancy_laminator = {
                name = "Laminator",
                text = {
                    "When round ends,",
                    "apply a random {C:enhanced}Edition{} to",
                    "a random card {C:attention}in hand"
                }
            },
            j_nancy_goldenfingers = {
                name = "Golden Fingers",
                text = {
                    "Earn {C:money}$#1#{} per held {C:attention}consumable",
                    "when hand is played"
                }
            },
            j_nancy_stairwell = {
                name = "Stairwell",
                text = {
                    {
                        "Sell this Joker to apply",
                        "{C:dark_edition}Negative{} {C:enhanced}Edition{} to {C:attention}#1#{} random",
                        "{C:attention}unenhanced{} cards {C:attention}in hand"
                    },
                    {
                        "Amount increases",
                        "by {C:attention}#2#{} each round"
                    }
                }
            },
            j_nancy_negativenancy = {
                name = "Negative Nancy",
                text = {
                    "Sell this Joker to apply",
                    "{C:dark_edition}Negative{} {C:enhanced}Edition{} to all",
                    "{C:attention}unenhanced{} cards {C:attention}in hand"
                }
            },
            j_nancy_usefuljoker = {
                name = "Useful Joker",
                text = {
                    "This Joker gains {X:chips,C:white}X0.5{} Chips",
                    "when {C:attention}pigs fly",
                    "{C:inactive}(Currently {X:chips,C:white}X1{C:inactive} Chips)"
                }
            },
            j_nancy_countjokula = {
                name = "Count Jokula",
                text = {
                    "Gains {X:mult,C:white}X#2#{} Mult per card {C:attention}drawn",
                    "Loses {X:mult,C:white}X#3#{} Mult per card {C:attention}scored",
                    "{C:inactive}(Currently {X:mult,C:white}X#1#{C:inactive} Mult)"
                }
            },
            j_nancy_snacktray = {
                name = "Snack Tray",
                text = {
                    {
                        "{C:attention}+#1#{} consumable slots"
                    },
                    {
                        "{C:green}#2# in #3#{} chance this",
                        "gets eaten when",
                        "entering {C:attention}shop"
                    }
                }
            },
            j_nancy_onthehouse = {
                name = "On the House",
                text = {
                    "Create a free {C:attention}D6 Tag{} if",
                    "{C:attention}final{} played hand of round",
                    "contains a {C:attention}Full House"
                }
            },
            j_nancy_windowshopping = {
                name = "Window Shopping",
                text = {
                    "Adds your current",
                    "{C:attention}hand size{} to Mult"
                }
            },
            j_nancy_junkiejoker = {
                name = "Junkie Joker",
                text = {
                    "Earn {C:money}$#1#{} if played hand",
                    "contains exactly {C:attention}one",
                    "{C:attention}unscored{} card"
                }
            },
            -- Can't really patch it to consider debuff sources so this'll do...
            --[[
            j_matador = {
                name = "Matador",
                text = {
                    "Earn {C:money}$#1#{} if played",
                    "hand triggers the",
                    "{C:attention}Boss Blind{} ability",
                    "{s:0.85}or has a {C:red,s:0.85}debuffed {s:0.85}card"
                },
                unlock = {
                    "Defeat a Boss Blind",
                    "in {E:1,C:attention}1 hand{} without",
                    "using any discards",
                }
            }
            ]]--
        },
        Other = {
            nancy_boostertags = {
                name = "Booster Tags",
                text = {
                    "{C:attention}Standard{} Tag",
                    "{C:tarot}Charm{} Tag",
                    "{C:planet}Meteor{} Tag",
                    "{C:spectral}Ethereal{} Tag",
                    "{C:attention}Buffoon{} Tag"
                }
            },
            nancy_modifiers = {
                name = "Modifiers",
                text = {
                    "{C:enhanced}Enhancement",
                    "{C:enhanced}Edition",
                    "{C:enhanced}Seal"
                }
            },
            nancy_raritytags = {
                name = "Rarity Tags",
                text = {
                    "{C:common}Top-up{} Tag",
                    "{C:uncommon}Uncommon{} Tag",
                    "{C:rare}Rare{} Tag",
                    "{C:legendary,E:1}?????"
                }
            },
            nancy_raritytags_nolegend = {
                name = "Rarity Tags",
                text = {
                    "{C:common}Top-up{} Tag",
                    "{C:uncommon}Uncommon{} Tag",
                    "{C:rare}Rare{} Tag"
                }
            },
            nancy_emerald_sticker = {
                name = "Emerald Sticker",
                text = {
                    "Used this Joker",
                    "to win on {C:nancy_emerald}Emerald",
                    "{C:nancy_emerald}Stake{} difficulty",
                }
            },
            nancy_binding = {
                name = "Binding",
                text = {
                    "{C:red}-1{} hand size"
                }
            }
        },
        Mod = {
            nancy = {
                name = "Negative Nancy",
                text = {
                    "The {C:edition}Negative Nancy{} mod integrates {C:edition}negative {C:attention}playing cards",
                    "into the game, adding a whole bunch of {C:green}new content",
                    "revolving around those very cards!",
                    "{C:inactive}-----",
                    "Play around with new {C:blue}jokers{s}, {C:attention}decks{} and {C:red}consumables{};",
                    "take on the new {C:tarot}Challenges{} and the devilish {C:nancy_emerald}Emerald Stake{};",
                    "and hunt for the new {C:planet}Achievements{}.",
                    "{C:inactive}-----",
                    "Special thanks for playtesting to:",
                    "{C:tarot}harmonywoods{}, {C:tarot}RadiationV2{}, {C:tarot}lushabun{}, {C:tarot}Dajko{} and {C:tarot}stupid{}!",
                    "And of course, {C:tarot,E:1}thank you{} for playing my mod {C:red}<3"
                }
            }
        },
        Planet = {
            c_nancy_comet = {
                name = "Comet",
                text = {
                    "{C:green}#1# in #2#{} chance to level up",
                    "your most played {C:attention}poker hand",
                    "{C:inactive}(Currently {V:1}lvl.#3# {C:attention}#4#{C:inactive})"
                }
            },
            c_nancy_asteroid = {
                name = "Asteroid",
                text = {
                    "Earn {C:money}$#1#{} and level {C:red}down",
                    "your most played {C:attention}poker hand",
                    "{C:inactive}(Currently {V:1}lvl.#2# {C:attention}#3#{C:inactive})"
                }
            }
        },
        Sleeve = {
            sleeve_nancy_negative = {
                name = "Negative Sleeve",
                text = {
                    "Start run with",
                    "{C:dark_edition,T:j_nancy_negativenancy}#1#"
                }
            },
            sleeve_nancy_negative_alt = {
                name = "Negative Sleeve",
                text = {
                    "Start run with the",
                    "{C:dark_edition,T:v_nancy_scarf}#1#{} voucher"
                }
            },
            sleeve_nancy_tempest = {
                name = "Tempest Sleeve",
                text = {
                    "Unscored cards are",
                    "{C:red}discarded{} when played"
                }
            },
            sleeve_nancy_tempest_alt = {
                name = "Tempest Sleeve",
                text = {
                    "Scored cards are",
                    "{C:red}discarded{} after played"
                }
            },
            sleeve_nancy_hoarder = {
                name = "Hoarder Sleeve",
                text = {
                    "After defeating",
                    "each {C:attention}Boss Blind{}, a",
                    "random Joker becomes",
                    "{C:dark_edition,T_set:Edition,T:e_negative}Negative{} & {V:1,T_set:Other,T_vars:3,T:rental}Rental"
                }
            },
            sleeve_nancy_hoarder_alt = {
                name = "Hoarder Sleeve",
                text = {
                    "Add {C:money}$#1#{} of {C:attention}sell value",
                    "to all {V:1,T_set:Other,T_vars:3,T:rental}Rental{} {C:attention}Jokers",
                    "at end of round"
                }
            },
            sleeve_nancy_chaotic = {
                name = "Chaotic Sleeve",
                text = {
                    "All card {C:enhanced,T:nancy_modifiers}modifiers{} in",
                    "deck are {C:green}randomized",
                    "{C:red}X#1#{} base Blind size"
                }
            },
            sleeve_nancy_chaotic_alt = {
                name = "Chaotic Sleeve",
                text = {
                    "Start with {C:green}twice{} as",
                    "many card {C:enhanced,T:nancy_modifiers}modifiers"
                }
            },
            sleeve_nancy_crumpled = {
                name = "Crumpled Sleeve",
                text = {
                    "{C:legendary,E:1}Unlimited{} Joker slots",
                    "{C:red}#1#{} hand size for",
                    "every {C:attention}#2#{} Jokers owned"
                }
            },
            sleeve_nancy_crumpled_alt = {
                name = "Crumpled Sleeve",
                text = {
                    "Earn {C:money}$#1#{} for",
                    "each owned {C:attention}Joker",
                    "at end of round"
                }
            }
        },
        Spectral = {
            c_nancy_flood = {
                name = "Flood",
                text = {
                    {
                        "Apply {C:dark_edition}Negative{} {C:enhanced}Edition",
                        "to all {C:attention}unenhanced",
                        "cards in your hand"
                    },
                    {
                        "{C:red}#1#{} hand size"
                    }
                }
            },
            c_nancy_mastery = {
                name = "Mastery",
                text = {
                    "Apply a random",
                    "{C:enhanced}Enhancement{} to",
                    "each {C:attention}unenhanced",
                    "card in hand"
                }
            },
            c_nancy_sacrifice = {
                name = "Sacrifice",
                text = {
                    {
                        "{C:red}Destroy {C:attention}#1#{} random",
                        "{C:dark_edition}Negative{} cards",
                        "held {C:attention}in hand"
                    },
                    {
                        "Creates a free",
                        "{C:dark_edition}Negative Tag"
                    }
                }
            },
            c_nancy_siphon = {
                name = "Siphon",
                text = {
                    "{C:red}Strip {C:dark_edition}Edition{} from",
                    "{C:attention}leftmost{} Joker",
                    "and apply it to all",
                    "cards held {C:attention}in hand"
                }
            },
        },
        Stake = {
            stake_nancy_emerald = {
                name = "Emerald Stake",
                text = {
                    "Shop can have {C:nancy_emerald}Binding{} Jokers",
                    "{C:inactive,s:0.8}({C:red,s:0.8}-1 {C:inactive,s:0.8}hand size)",
                    "{s:0.8}Applies all previous Stakes"
                }
            }
        },
        Tag = {
            tag_nancy_secret = {
                name = "Secret Tag",
                text = {
                    "{C:legendary,E:1}Why would you do this?"
                }
            },
            tag_nancy_accolades = {
                name = "Accolades Tag",
                text = {
                    "Gives {C:money}$#1#{} per {C:enhanced}Editioned",
                    "card in your {C:attention}full deck",
                    "{C:inactive}(Will give {C:money}$#2#{C:inactive})"
                }
            },
            tag_nancy_priority = {
                name = "Priority Tag",
                text = {
                    "All {C:dark_edition}Negative{} cards in",
                    "{C:attention}deck{} are drawn first",
                    "in the next round"
                }
            },
            tag_nancy_shredder = {
                name = "Shredder Tag",
                text = {
                    "{C:red}Destroys{} all {C:red}debuffed",
                    "cards held {C:attention}in hand",
                    "at end of next round"
                }
            }
        },
        Tarot = {
            c_nancy_downpour = {
                name = "The Downpour",
                text = {
                    {
                        "Create a {C:dark_edition}Negative{}",
                        "copy of {C:attention}#1#{} selected",
                        "card in your hand"
                    },
                    {
                        "Permanently {C:red}debuffs",
                        "the selected card"
                    }
                }
            },
            c_nancy_primer = {
                name = "The Primer",
                text = {
                    {
                        "Select {C:attention}#1#{} cards, give the {C:attention}left",
                        "card the {C:attention}right{} card's",
                        "{C:enhanced}modifiers{} without override"
                    },
                    {
                        "Permanently {C:red}debuffs",
                        "the {C:attention}right{} card"
                    }
                }
            },
            c_nancy_offering = {
                name = "The Offering",
                text = {
                    {
                        "Permanently {C:red}debuff",
                        "{C:attention}#1#{} selected {C:enhanced}Editioned",
                        "card in your hand"
                    },
                    {
                        "Creates a random",
                        "free {C:attention}Booster Tag"
                    }
                }
            },
            c_nancy_sinker = {
                name = "The Sinker",
                text = {
                    "{C:green}#1# in Rank{} chance to apply",
                    "{C:dark_edition}Foil{}, {C:dark_edition}Holographic{} or {C:dark_edition}Polychrome",
                    "to {C:attention}#2#{} selected card in hand",
                    "{C:inactive}(Currently: {C:green}#3#{C:inactive})"
                }
            }
        },
        Voucher = {
            v_nancy_scarf = {
                name = "Dainty Scarf",
                text = {
                    "{C:dark_edition}Negative{} cards in {C:attention}deck",
                    "are drawn first",
                    "in {C:red}Booster Packs"
                }
            },
            v_nancy_purse = {
                name = "Velvet Purse",
                text = {
                    "{C:dark_edition}Negative{} cards in {C:attention}deck",
                    "are {C:attention}always{} drawn first"
                }
            },
            v_nancy_moshpit = {
                name = "Mosh Pit",
                text = {
                    "{C:enhanced}Editions{} on cards",
                    "held {C:attention}in hand{} are",
                    "added to {C:blue}score"
                }
            },
            v_nancy_backstage = {
                name = "Backstage Pass",
                text = {
                    "{C:red}Discarded {C:enhanced}Editioned{} cards",
                    "are drawn {C:attention}back to hand",
                    "on {C:attention}final hand{} of round"
                }
            }
        }
    },
    misc = {
        achievement_descriptions = {
            ach_nancy_secrettag = "Obtain the Secret Tag",
            ach_nancy_lowerreq = { "Defeat a Blind by lowering", "the score requirement" },
            ach_nancy_scoredeck = { "Score at least 22 cards", "in one hand" },
            ach_nancy_qolstrush = "Upgrade the Straight Flush with Quality of Life",
            ach_nancy_inabind = { "Win against a Blind while", "having 5 Binding Jokers" },
            ach_nancy_initiation = "Become worthy of Initiation",
            ach_nancy_handsize = "Reach hand size 22",
            ach_nancy_negativewin = { "Win a run with", "the Negative Deck" },
            ach_nancy_emeraldwin = { "Win a run on", "Emerald Stake difficulty" },
            ach_nancy_challengewin = { "Win a run in a", "Negative Nancy challenge" },
            ach_nancy_alldeckswin = { "Win a run with every", "Negative Nancy deck" },
            ach_nancy_allchallengeswin = { "Win a run in every", "Negative Nancy challenge" }
        },
        achievement_names = {
            ach_nancy_secrettag = "Point-of-Sale Error",
            ach_nancy_lowerreq = "Ego Check",
            ach_nancy_scoredeck = "Velvet Dreams",
            ach_nancy_qolstrush = "Ultra Comfort Deluxe",
            ach_nancy_inabind = "In a Real Bind",
            ach_nancy_initiation = "The Elite Circles",
            ach_nancy_handsize = "Valued Handiwork",
            ach_nancy_negativewin = "Nancy's Warm Welcome!",
            ach_nancy_emeraldwin = "The Crown Jewel",
            ach_nancy_challengewin = "Nancy's Rising Star",
            ach_nancy_alldeckswin = "Nancy's Pride and Joy",
            ach_nancy_allchallengeswin = "Nancy's Big Favorite!"
        },
        blind_states={},
        challenge_names = {
            c_nancy_showcase = "Nancy's Showcase",
            c_nancy_groceries = "Jimbo Gets Groceries",
            c_nancy_vandalism = "Vandalism",
            c_nancy_stairway = "Stairway to Heaven",
            c_nancy_printing = "Printing Factory",
            c_nancy_victory = "Victory Lap",
            c_nancy_lowp = "Low% Run",
            c_nancy_dance = "Dance Floor",
            c_nancy_high = "High Waves",
            c_nancy_reroll = "Coupon Fraud",
            c_nancy_starstruck = "Star-struck"
        },
        collabs={},
        dictionary = {
            nancy_moshpit_scored = "Scored!",
            nancy_sinker_in = " in ",
            nancy_sinker_nocard = "No card",
            nancy_sinker_norank = "No rank",
            nancy_celestialbadge = "Celestial",
            nancy_notarget = "No Target!",
            nancy_exposed = "Exposed!",
            nancy_raritytag = "+1 Rarity Tag",
            nancy_downgrade = "Downgrade!",
            nancy_d6tag = "+1 D6 Tag",
            nancy_twisted = "Twisted!",
            nancy_luck = "Luck",
            nancy_lack = "Lack",
            -- When cloned???
            nancy_usefuljoker_clone = "My clone???",
            -- When scoring
            nancy_usefuljoker_1 = "I'm helping!",
            nancy_usefuljoker_2 = "Yum!",
            nancy_usefuljoker_3 = "Keep me...!",
            nancy_usefuljoker_4 = "Am I doing it?",
            nancy_usefuljoker_5 = "Yippee!",
            nancy_usefuljoker_6 = "Yippee?",
            nancy_usefuljoker_7 = "X4 Chips!!!",
            nancy_usefuljoker_8 = "+naneinf",
            nancy_usefuljoker_9 = "Ship it!",
            nancy_usefuljoker_10 = "Pokerissimo!",
            -- When obtained
            nancy_usefuljoker_11 = "Hewwo!",
            nancy_usefuljoker_12 = "Win time!",
            nancy_usefuljoker_13 = "I'm useful!",
            nancy_usefuljoker_14 = "Count me in!",
            nancy_usefuljoker_15 = "Go XChips!!!",
            -- When boss triggers
            nancy_usefuljoker_16 = "Ouch!!",
            nancy_usefuljoker_17 = "Careful!",
            nancy_usefuljoker_18 = "Stinky...",
            nancy_usefuljoker_19 = "Unfair!!",
            nancy_usefuljoker_20 = "Bummer!",
            -- When starting blind
            nancy_usefuljoker_21 = "You got this!",
            nancy_usefuljoker_22 = "Let's go!!",
            nancy_usefuljoker_23 = "Breathe...",
            nancy_usefuljoker_24 = "Go time!",
            nancy_usefuljoker_25 = "I'll help!",
            -- When winning blind
            nancy_usefuljoker_26 = "Go Bulls!!",
            nancy_usefuljoker_27 = "Take that!",
            nancy_usefuljoker_28 = "We did it!",
            nancy_usefuljoker_29 = "I did it!!",
            nancy_usefuljoker_30 = "Calculated!",
            -- When entering shop
            nancy_usefuljoker_31 = "Whatcha got?",
            nancy_usefuljoker_32 = "Let's see...",
            nancy_usefuljoker_33 = "Gamba time!!",
            nancy_usefuljoker_34 = "My brethren...",
            nancy_usefuljoker_35 = "Take that one!",
            -- When leaving shop
            nancy_usefuljoker_36 = "Go next!",
            nancy_usefuljoker_37 = "Moving on!",
            nancy_usefuljoker_38 = "My groceries...",
            nancy_usefuljoker_39 = "I wanted more...",
            nancy_usefuljoker_40 = "Savings!",
            -- When getting sold :(
            nancy_usefuljoker_41 = "Whyyy...",
            nancy_usefuljoker_42 = "Was I bad?",
            nancy_usefuljoker_43 = "Betrayer...",
            nancy_usefuljoker_44 = "I'm upset.",
            nancy_usefuljoker_45 = "I'm the fool..."
        },
        high_scores={},
        labels = {
            nancy_binding = "Binding"
        },
        poker_hand_descriptions={},
        poker_hands={},
        quips = {
            nancy_quips_win_1 = {
                "Excellent",
                "performance,",
                "young one!"
            },
            nancy_quips_win_2 = {
                "Oh, you just",
                "make me so proud!"
            },
            nancy_quips_win_3 = {
                "Brings a tear to",
                "my wrinkly eye..."
            },
            nancy_quips_win_4 = {
                "And wouldn't",
                "you know it?",
                "Just as planned!"
            },
            nancy_quips_win_5 = {
                "They call me",
                "'Negative', but",
                "I'm a believer",
                "at heart!"
            },
            nancy_quips_loss_1 = {
                "Dubious plays,",
                "and at your grade?",
                "Unacceptable!"
            },
            nancy_quips_loss_2 = {
                "The national",
                "pride and shame,",
                "everyone!"
            },
            nancy_quips_loss_3 = {
                "These wrinkles",
                "under my eyes?",
                "Your fault."
            },
            nancy_quips_loss_4 = {
                "Were you planning",
                "your moves on a",
                "piece of toilet paper?",
                "Ho ho ho!"
            },
            nancy_quips_loss_5 = {
                "They call me",
                "'Negative', and",
                "I see I'm right",
                "to be so!"
            },
        },
        ranks={},
        suits_plural={},
        suits_singular={},
        tutorial={},
        v_dictionary={},
        v_text = {
            ch_m_reroll_cost = { "Rerolls start at {C:money}$#1#" },
            ch_c_nancy_showcase_1 = { "Fight {C:attention}only{} the new {C:attention}Boss Blinds" },
            ch_c_nancy_showcase_2 = { "introduced in the {C:dark_edition}Negative Nancy{} mod!" },
            ch_c_nancy_groceries = { "Only {C:attention}shopping{}-adjacent Jokers can spawn" },
            ch_c_nancy_stairway = { "Non-{C:dark_edition}Negative{} playing cards are {C:red}debuffed" },
            ch_c_nancy_printing = { "Cards cannot have {C:enhanced}Enhancements" },
            ch_c_nancy_victory_1 = { "{C:nancy_emerald,T_set:Stake,T:stake_nancy_emerald}Emerald Stake{} and below are applied" },
            ch_c_nancy_victory_2 = { "{C:blind,T_set:Blind,T:bl_nancy_final_sun}Tourmaline Sun{} will be the {C:attention}Showdown Blind" },
            ch_c_nancy_lowp_1 = { "Chips scored {C:attention}above{} the score requirement" },
            ch_c_nancy_lowp_2 = { "are {C:attention}added{} to the next Blind's score requirement" },
            ch_c_nancy_dance = { "Only one {C:green}random {C:attention}poker hand{} is allowed each round" },
            ch_c_nancy_high = { "Only {C:attention}High Card{} is allowed" },
            ch_c_nancy_starstruck_1 = { "The amount of times each {C:attention}poker hand{} can be played" },
            ch_c_nancy_starstruck_2 = { "is {C:red}capped{} at the {C:attention}poker hand{}'s current level" }
        }
    }
}