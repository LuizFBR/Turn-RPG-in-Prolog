:- begin_tests(events). % test technique being used: Equivalence Partitioning
:- use_module('../src/events.pl', [eventRule/1]).

test(event) :-
    eventRule((c(0) :- a(1), b(1))).

test(non_existent_rule, [fail]) :-
    eventRule((thisrule(0) :- doesnot(1), exist(1))).

:- end_tests(events).

:- begin_tests(eventsEngine).
:- use_module('../src/eventsEngine').

test(smokeTest) :-
    fix_point([a(1),b(1)], NextState),
    NextState = [a(1), b(1), c(0), d(0)].

:- end_tests(eventsEngine).