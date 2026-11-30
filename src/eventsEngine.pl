:- module(eventsEngine, [
    provable/2,
    deduction_step/2,
    transitive_clojure/2,
    ttl_inc/2,
    next_cycle/2,
    ttl_global/1
]).

:- use_module(events, [eventRule/1]).

ttl_global(10). % a constant - the maximum Time to Live of any event. 

% event:  EVENT - TTL.
% example: InitialState = [a(1),b(1)].

% provable(X,Y) checks if X is provable with the current states we have in Y.
provable(true, _) :- !.
provable((A, B), State) :- !,
    provable(A, State),
    provable(B, State).
provable(Fact, State) :-
    member(Fact, State).

deduction_step(CurrentState, NextState) :-
    findall(H, (
        eventRule((H :- Body)),
        provable(Body, CurrentState),
        \+ member(H, CurrentState)   % we only care for facts that we don't have yet.
    ), NewFacts),
    sort(NewFacts, NewUniqueFacts),   % Remove duplicates.
    append(CurrentState, NewUniqueFacts, NextState).

transitive_clojure(CurrentState, FinalState) :- % fixpoint algorithm to find the transitive closure.
    deduction_step(CurrentState, NextState),
    (   CurrentState == NextState
    ->  FinalState = CurrentState    % Nothing new generated - fixpoint achieved!
    ;   transitive_clojure(NextState, FinalState)
    ).

next_cycle(CurrentState,NextState) :-
    convlist(ttl_inc,CurrentState,NextState).

% increments the time to live of an event.
ttl_inc(EventIn,EventOut) :-
    EventIn =.. [Event, TimeLived, TTL| T],
    (   TimeLived = inf
    ;   ( ttl_global(TTLGlobal), TimeLived < TTL, TimeLived < TTLGlobal )
    )   -> TTLOut is TimeLived + 1, EventOut =.. [Event, TTLOut, TTL| T].
