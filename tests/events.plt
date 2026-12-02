:- begin_tests(events). % test technique being used: Equivalence Partitioning
:- use_module('../src/events.pl', [eventRule/1]).

test(event) :-
    eventRule((c(0,5) :- a(1,_), b(1,_))).

test(non_existent_rule, [fail]) :-
    eventRule((thisrule(_,_) :- doesnot(_,_), exist(_,_))).

:- end_tests(events).

:- begin_tests(eventsEngine).
:- use_module('../src/eventsEngine').


test(smokeTest) :-
    transitive_clojure([a(1,4),b(1,4)], [a(1,4), b(1,4), c(0,5), d(0,5)]),
    next_cycle([a(1,4), b(1,4), c(0,5), d(0,5)],[a(2,4),b(2,4),c(1,5),d(1,5)]).

:- end_tests(eventsEngine).