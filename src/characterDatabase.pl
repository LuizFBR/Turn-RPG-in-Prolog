:- module(characterDatabase,[
    characterID/1,
    characterID_name/2,
    characterID_description/2,
    characterID_health/2,
    characterID_attack/2,
    characterID_defense/2,
    characterID_weightcapacity/2,
    characterID_speed/2,
    characterID_stealth/2,
    characterID_buffs/2
]).

:- discontiguous
    characterID/1,
    characterID_name/2,
    characterID_description/2,
    characterID_health/2,
    characterID_attack/2,
    characterID_defense/2,
    characterID_weightcapacity/2,
    characterID_speed/2,
    characterID_stealth/2,
    characterID_buffs/2.

% Macro expansion: Convert store_character/1 into multiple facts at compile time
term_expansion(store_character(CharacterL), ExpandedClauses) :-
    member(id(ID),CharacterL),
    member(name(Name),CharacterL),
    member(description(Descr),CharacterL),
    member(health(H),CharacterL),
    member(attack(A),CharacterL),
    member(defense(D),CharacterL),
    member(weightcapacity(W),CharacterL),
    member(speed(S),CharacterL),
    member(stealth(St),CharacterL),
    member(buffs(B),CharacterL),
    ExpandedClauses = [
        characterID(ID),
        characterID_name(ID, Name),
        characterID_description(ID, Descr),
        characterID_health(ID, H),
        characterID_attack(ID, A),
        characterID_defense(ID, D),
        characterID_weightcapacity(ID, W),
        characterID_speed(ID, S),
        characterID_stealth(ID, St),
        characterID_buffs(ID, B)
    ].


store_character([
    id(main_hero), name(_), description("The protagonist of this story."),
    health(10), attack(1), defense(1), weightcapacity(60), speed(5), stealth(5),
    buffs([])
    ]).

store_character([
    id(sheila), name("Sheila"), description("Dutiful archer of Sherwood."),
    health(10), attack(1), defense(1), weightcapacity(60), speed(8), stealth(7),
    buffs([])
    ]).

