:- module(events, [eventRule/1]).

:- multifile eventRule/1.

term_expansion((H :- B), eventRule((H :- B))).


% add your events here.


% These are test events, don't change them.

c(0,5) :- a(1,_), b(1,_).
d(0,5) :- a(1,_), c(0,_).