
valid_args([], _).
valid_args([ArgsH| ArgsT], World) :-
    (   var(ArgsH)          ->  throw(error(instantiation_error, context(valid_args/2, 'A proposition argument must be an atom or compound.')))
    ;   atom(ArgsH)         ->  (   exists(ArgsH, World)
                                )
    ;   ArgsH = believes(Believer, Belief)
                            ->  (   eset_world(ExistenceSet, World),
                                    exists(Believer, ExistenceSet),
                                    tset_world(TruthSet, World),
                                    memberchk(ArgsH, TruthSet),
                                    eworld_world(BelieverWorld, Believer, World),
                                    is_true(Belief, BelieverWorld)
                                )
    ;   \+ atomic(ArgsH)    ->  is_true(ArgsH, World)
    ;   atomic(ArgsH)       ->  ArgsH = ArgsH
    ),
    valid_args(ArgsT, World).

% --- World Data Type
% - TruthSet
% - ExistenceSet
% - AttributesSet
% - WorldsSet

tset_world(TruthSet, World) :-
    memberchk(ts(TruthSet), World).

% ExistenceSet has only atoms
eset_world(ExistenceSet, World) :-
    memberchk(es(ExistenceSet), World).

aset_world(AttributesSet, World) :-
    memberchk(as(AttributesSet), World).

wset_world(WorldsSet, World) :-
    memberchk(ws(WorldsSet), World).

% EntityWorld is Entity's world, who is part of World.
eworld_world(EntityWorld, Entity, World) :-
    wset_world(WorldsSet, World),
    memberchk(Entity-EntityWorld, WorldsSet).

is_true(Proposition, World) :-
    Proposition =.. [_| PropositionArgs], 
    valid_args(PropositionArgs, World),
    tset_world(TruthSet, World),
    memberchk(Proposition, TruthSet).

exists(X, World) :-
    atom(X),
    eset_world(ExistenceSet, World),
    memberchk(X, ExistenceSet).
