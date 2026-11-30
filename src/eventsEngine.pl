:- module(eventsEngine, [
    provable/2,
    deduction_step/2,
    fix_point/2
]).

:- use_module(events, [eventRule/1]).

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

fix_point(CurrentState, FinalState) :-
    deduction_step(CurrentState, NextState),
    (   CurrentState == NextState
    ->  FinalState = CurrentState    % Nothing new generated - fixpoint achieved!
    ;   fix_point(NextState, FinalState)
    ).
