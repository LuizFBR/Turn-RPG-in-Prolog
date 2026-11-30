:- module(events, [eventRule/1]).

term_expansion((H :- B), eventRule((H :- B))).

% add your events here.


% These are test events, don't change them.

c(0) :- a(1), b(1).
d(0) :- a(1), c(0).