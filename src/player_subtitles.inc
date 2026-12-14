/* Short captions for class voice cues without an on-screen transcript. */
static const char *player_subtitle(const char *cue)
{
    static const char *const chat[] = {
        "Help!", "Follow me.", "This is for you.", "Thank you.",
        "Sorry.", "Goodbye.", "Die!", "Run!",
    };
    if (strncmp(cue, "chat_", 5) == 0 && cue[5] >= 'a' && cue[5] <= 'h')
        return chat[cue[5] - 'a'];

    static const struct { const char *cue, *text; } lines[] = {
        { "cantcarry_1", "I can't carry any more." },
        { "cantuseyet", "I can't use this yet." },
        { "impossible_1", "I can't do that." },
        { "needmana_1", "I need more mana." },
        { "needkey_1", "I need a key." },
        { "not_in_town_1", "I can't do that in town." },
        { "findheart_1", "I found something." },
        { "act1_find_wilderness", "I'm out in the wilderness." },
        { "act1_find_den", "This must be the Den of Evil." },
        { "act1_find_burial", "This must be the Burial Grounds." },
        { "act1_find_tristram", "This is Tristram." },
        { "act1_find_monastery", "I've reached the monastery." },
        { "act1_find_jail", "I've found the jail." },
        { "act1_find_catacombs", "The catacombs. Andariel must be close." },
        { "act1_find_tower", "This must be the Forgotten Tower." },
        { "act1_find_cairn", "I've found the Cairn Stones." },
        { "act1_find_tree", "This must be the Tree of Inifuss." },
        { "act1_rescue_cain", "Cain is free." },
        { "act1_complete_den", "The Den of Evil is clear." },
        { "act1_complete_burial", "Blood Raven is dead." },
        { "act1_complete_tower", "The Countess is dead." },
        { "act1_complete_tools", "I've found the Horadric Malus." },
        { "act1_complete_andariel", "Andariel is dead." },
        { "act2_find_radament", "There's Radament." },
        { "act2_find_clawviper", "This must be the Claw Viper Temple." },
        { "act2_find_arcane", "I've reached the Arcane Sanctuary." },
        { "act2_find_summoner", "That must be the Summoner." },
        { "act2_find_tomb_true", "This is the true Tomb of Tal Rasha." },
        { "act2_find_tomb_decoy", "This is the wrong tomb." },
        { "act2_near_tightspot", "I'm deep in the Maggot Lair now." },
        { "act2_begin_tainted", "What happened to the sun?" },
        { "act2_complete_tainted", "The sun has returned." },
        { "act2_complete_tightspot", "I've found the Staff of Kings." },
        { "act2_complete_radament", "Radament is dead." },
        { "act2_complete_summoner", "The Summoner is dead." },
        { "act2_complete_tombs", "I was too late. Diablo freed his brother." },
        { "act3_find_jade", "I found a jade figurine." },
        { "act3_find_lamesen", "This must be Lam Esen's Tome." },
        { "act3_find_beneath", "I've found the sewers beneath Kurast." },
        { "act3_find_blackened", "I've reached the temple in Travincal." },
        { "act3_find_guardian", "Mephisto must be nearby." },
        { "act3_complete_beneath", "The stairs are open." },
        { "act3_complete_blade", "I've returned the Gidbinn." },
        { "act3_complete_blackened", "The High Council is defeated." },
        { "act3_complete_guardian", "Mephisto is dead." },
        { "act3_complete_lamesen", "I've returned Lam Esen's Tome." },
        { "act4_free_izual", "Izual's spirit is free." },
        { "act4_kill_diablo", "Diablo is dead." },
    };
    for (unsigned i = 0; i < sizeof lines / sizeof lines[0]; i++)
        if (strcmp(cue, lines[i].cue) == 0)
            return lines[i].text;
    return NULL;
}
