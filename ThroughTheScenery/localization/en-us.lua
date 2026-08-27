return {
    descriptions = {
        Joker = {
            j_clock_joker = {
                name = "Clock Tower",
                text = {
                    "Gains {C:chips}+#1#{} Chips for",
                    "each distinct rank scored",
                    "in a blind, resets when",
                    "defeating a blind",
                    "{C:inactive}(Currently {C:chips}+#2#{C:inactive} Chips)"
                },
                unlock = {
                    "Play {C:attention}10{} different",
                    "ranks within one blind"
                }
            },
            j_pyramid_joker = {
                name = "Great Pyramid",
                text = {
                    "Gains {X:mult,C:white} X#1# {} Mult",
                    "at the end of each round,",
                    "resets when buying",
                    "paid items in the shop",
                    "{C:inactive}(Currently {X:mult,C:white} X#2# {} Mult)"
                },
                unlock = {
                    "Go {C:attention}2{} rounds without",
                    "buying any paid items",
                    "in the shop"
                }
            },
            j_village_joker = {
                name = "Ancient Village",
                text = {
                    "Gains {C:chips}+#1#{} Chips when",
                    "the played hand type matches",
                    "the previous hand",
                    "{C:inactive}(Previous hand: {C:attention}#3#{C:inactive})",
                    "{C:inactive}(Currently {C:chips}+#2#{C:inactive} Chips)"
                },
                unlock = {
                    "Play the same hand type",
                    "twice in a row within",
                    "one blind"
                }
            },
            j_danxia_joker = {
                name = "Danxia",
                text = {
                    "Gains {X:mult,C:white} X#1# {} Mult for",
                    "each hand type in the",
                    "scored cards besides",
                    "{C:attention}High Card{}",
                    "{C:inactive}(Currently {X:mult,C:white} X#2# {} Mult)"
                },
                unlock = {
                    "Play a {C:attention}hidden{}",
                    "poker hand"
                }
            },
            j_lava_joker = {
                name = "Lava Lake",
                text = {
                    "Played {C:attention}Gold cards{} and",
                    "{C:attention}Steel cards{} are",
                    "treated as {C:attention}Glass{} cards"
                },
                unlock = {
                    "Transform a {C:attention}Gold{} or",
                    "{C:attention}Steel{} card into a",
                    "{C:attention}Glass{} card"
                }
            },
            j_insurance_joker = {
                name = "Flight Delay Insurance",
                text = {
                    "{C:green}#1# in #2#{} chance to",
                    "gain {C:money}$#3#{} for every",
                    "played card that does",
                    "not {C:attention}score{}"
                }
            },
            j_pastry_joker = {
                name = "In-Flight Pastry",
                text = {
                    "At end of round, gain {C:money}$#1#{}",
                    "minus {C:money}$#2#{} for every",
                    "{C:money}$1{} of interest earned"
                }
            },
            j_london_joker = {
                name = "London Eye",
                text = {
                    "Retrigger all scored and",
                    "held {V:1}#1#{} cards,",
                    "suit changes after",
                    "each hand played"
                }
            },
            j_souvenir_joker = {
                name = "Souvenir Ticket",
                text = {
                    "Booster packs have",
                    "{C:attention}+#1#{} more cards",
                    "to choose from"
                }
            },
            j_terminator_joker = {
                name = "Terminator",
                text = {
                    "On {C:attention}odd{} rounds, after",
                    "scoring, the first scored card",
                    "gains a random {C:attention}Enhancement{}",
                    "or {C:attention}Seal{}",
                    "On {C:attention}even{} rounds, create the",
                    "{C:attention}Planet card{} for",
                    "the first hand played",
                    "{C:inactive}(Must have room)"
                }
            },
            j_dome_joker = {
                name = "Flower Dome",
                text = {
                    "Gains {C:mult}+#1#{} Mult for",
                    "each {C:attention}distinct{} suit scored",
                    "in a played hand",
                    "{C:inactive}(Currently {C:mult}+#2#{C:inactive} Mult)"
                }
            },
            j_atlas_joker = {
                name = "Atlas",
                text = {
                    "{C:green}#1# in #2#{} chance to",
                    "create a {C:dark_edition}Negative{}",
                    "{C:attention}Planet card{}",
                    "when using a non-{C:dark_edition}Negative{}",
                    "{C:attention}Planet card{}"
                }
            },
            j_rainbow_joker = {
                name = "Rainbow",
                text = {
                    "If the first discard of",
                    "each round is a single",
                    "{C:attention}7{}, give it",
                    "{C:dark_edition}Polychrome{}"
                }
            },
            j_view_joker = {
                name = "Viewfinder",
                text = {
                    "Gain a {C:attention}Buffoon Tag{}",
                    "for every {C:attention}#1#{} Jokers sold",
                    "{C:inactive}(Currently {C:attention}#2#{C:inactive}/#1#)"
                }
            },
            j_merlion_joker = {
                name = "Merlion",
                text = {
                    "{C:attention}JQKA2{}, {C:attention}QKA23{},",
                    "and {C:attention}KA234{} can",
                    "also make a {C:attention}Straight{}"
                }
            }
        }
    },
    misc = {
        v_dictionary = {
            a_pastry_dollars_minus = "-$#1#"
        },
        dictionary = {
            k_viewfinder_tag = "Tag!"
        }
    }
}
