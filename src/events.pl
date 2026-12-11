:- module(events, [eventRule/1]).

:- multifile eventRule/1.

term_expansion((H :- B), eventRule((H :- B))).


% add your events here.


% These are test events, don't change them.

c(0,5) :- a(1,_), b(1,_).
d(0,5) :- a(1,_), c(0,_).

tem_gripe(Fulano, 0, 7) :-
    teve_contato_com_alguem_com_gripe(Fulano, Ciclano, 5, _),
    tem_gripe(Ciclano, 5, _).