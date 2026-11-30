:- module(item_database,[
    itemID/1,
    itemID_name/2,
    itemID_type/2,
    itemID_subtype/2,
    itemID_description/2,
    itemID_health/2,
    itemID_defense/2,
    itemID_weight/2,
    itemID_speed/2,
    itemID_stealth/2,
    itemID_attack/2,
    itemID_buffs/2
]).

:- discontiguous
    itemID/1,
    itemID_name/2,
    itemID_type/2,
    itemID_subtype/2,
    itemID_description/2,
    itemID_health/2,
    itemID_defense/2,
    itemID_weight/2,
    itemID_speed/2,
    itemID_stealth/2,
    itemID_attack/2,
    itemID_buffs/2.

/*
    * READ THIS BEFORE MODIFYING THIS FILE;
    *
    * Items have the same arguments and arity;
    * Attributes are:
    *
    *   * name - the name of the attribute;
    *   * defense - the amount of damage blocked the item contributes to a defending character;
    *   * weight - the weight of the item;
    *   * speed - the action speed this item contributes to the character;
    *   * stealth - the stealth this item contributes to the character;
    *   * attack - the attack this item contributes to the character.
    *
    * Each predicate will be built by a term expansion store_item with the following structure:
    *   * item(name,defense(Defense),weight(Weight),speed(Speed),stealth(Stealth),attack(Attack)). 
    *
*/

% Macro expansion: Convert store_item/1 into multiple facts at compile time
user:term_expansion(store_item(ItemL), ExpandedClauses) :-
    member(type(T),ItemL),
    T \= usable,
    member(subtype(ST),ItemL),
    member(id(ID),ItemL),
    member(name(Name),ItemL),
    member(description(Descr),ItemL),
    member(health(H),ItemL),
    member(attack(A),ItemL),
    member(defense(D),ItemL),
    member(weight(W),ItemL),
    member(speed(S),ItemL),
    member(stealth(St),ItemL),
    member(buffs(B),ItemL),
    ExpandedClauses = [
        itemID(ID),
        itemID_name(ID, Name),
        itemID_type(ID,T),
        itemID_subtype(ID,ST),
        itemID_description(ID, Descr),
        itemID_health(ID, H),
        itemID_attack(ID, A),
        itemID_defense(ID, D),
        itemID_weight(ID, W),
        itemID_speed(ID, S),
        itemID_stealth(ID, St),
        itemID_buffs(ID, B)
    ].

% Macro expansion: Convert store_item/1 into multiple facts at compile time
user:term_expansion(store_item(ItemL), ExpandedClauses) :-
    member(type(T),ItemL),
    T = usable,
    member(subtype(ST),ItemL),
    member(id(ID),ItemL),
    member(name(Name),ItemL),
    member(description(Descr),ItemL),
    member(weight(W),ItemL),
    member(buffs(B),ItemL),
    ExpandedClauses = [
        itemID(ID),
        itemID_name(ID, Name),
        itemID_type(ID,T),
        itemID_subtype(ID,ST),
        itemID_description(ID, Descr),
        itemID_weight(ID, W),
        itemID_buffs(ID, B)
    ].

% helmets
store_item([
    type(equipment), subtype(helmet), id(leather_cap), name("Leather Cap"), description("A leather cap."),
    health(0), attack(0), defense(1), weight(1), speed(0), stealth(0),
    buffs([])
    ]).
% armors
store_item([
    type(equipment), subtype(armor), id(leather_vest), name("Leather Vest"), description("A leather vest."),
    health(0), attack(0), defense(3), weight(2), speed(0), stealth(0),
    buffs([])
    ]).
% leggings
store_item([
    type(equipment), subtype(leggings), id(leather_leggings), name("Leather Leggings"), description("Leather leggings."),
    health(0), attack(0), defense(2), weight(2), speed(0), stealth(0),
    buffs([])
    ]).

% rings - add future rings here

% weapons
store_item([
    type(equipment), subtype(weapon), id(stick), name("Stick"), description("A stick."),
    health(0), attack(1), defense(0), weight(1), speed(0), stealth(0),
    buffs([])
    ]).

% inventory
store_item([
    type(usable), subtype(potion), id(health_potion), name("Health Potion"), description("The simplest health potion there is. Heals 2 HP."),
    weight(2),
    buffs([])
    ]).
