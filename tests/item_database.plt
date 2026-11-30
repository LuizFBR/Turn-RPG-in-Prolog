% empty for now

:- begin_tests(item_database). % test technique being used: Equivalence Partitioning
:- use_module('../src/item_database').

test(equipment, [ forall(member(Goal, [
    itemID(leather_cap),
    itemID_name(leather_cap, "Leather Cap"),
    itemID_type(leather_cap, equipment),
    itemID_subtype(leather_cap, helmet),
    itemID_description(leather_cap, "A leather cap."),
    itemID_health(leather_cap, 0),
    itemID_attack(leather_cap, 0),
    itemID_defense(leather_cap, 1),
    itemID_weight(leather_cap, 1),
    itemID_speed(leather_cap, 0),
    itemID_stealth(leather_cap, 0),
    itemID_buffs(leather_cap, [])]))]) :-
        call(Goal).

test(usable, forall(member(Goal, [
    itemID(health_potion),
    itemID_name(health_potion, "Health Potion"),
    itemID_type(health_potion, usable),
    itemID_subtype(health_potion, potion),
    itemID_description(health_potion, "The simplest health potion there is. Heals 2 HP."),
    itemID_weight(health_potion, 2),
    itemID_buffs(health_potion, [])]))) :-
        call(Goal).

test(null, [fail, forall(member(Goal, [
    itemID(non_existant_item) ,
    itemID_name(non_existant_item, "Leather Cap") ,
    itemID_type(non_existant_item, equipment) ,
    itemID_subtype(non_existant_item, helmet) ,
    itemID_description(non_existant_item, "A leather cap.") ,
    itemID_health(non_existant_item, 0) ,
    itemID_attack(non_existant_item, 0) ,
    itemID_defense(non_existant_item, 0) ,
    itemID_weight(non_existant_item, 2) ,
    itemID_speed(non_existant_item, 0) ,
    itemID_stealth(non_existant_item, 0) ,
    itemID_buffs(non_existant_item, [])]))]) :-
        call(Goal).


:- end_tests(item_database).