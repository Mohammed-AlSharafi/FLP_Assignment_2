male(charles).
male(edward).
male(george).
male(harry).
male(james).
male(philip).
male(william).

male(x_22104531).

female(camilla).
female(diana).
female(elizabeth).
female(louise).
female(sophie).

female(y_22104531).

parent(george, elizabeth).
parent(elizabeth, charles).
parent(philip, charles).
parent(elizabeth, edward).
parent(philip, edward).
parent(charles, william).
parent(diana, william).
parent(charles, harry).
parent(diana, harry).
parent(edward, louise).
parent(sophie, louise).
parent(edward, james).
parent(sophie, james).

parent(edward, x_22104531).
parent(sophie, x_22104531).
parent(edward, y_22104531).
parent(sophie, y_22104531).

wife(diana, charles).
wife(camilla, charles).
wife(elizabeth, philip).
wife(sophie, edward).

husband(Man, Woman) :-
    wife(Woman, Man).

person(P) :-
    male(P).
person(P) :-
    female(P).

mother(Mother, Child) :-
    parent(Mother, Child),
    female(Mother).

father(Father, Child) :-
    parent(Father, Child),
    male(Father).

sibling(S1, S2, P) :-
    parent(P, S1),
    parent(P, S2),
    S1 \= S2.

brother(B, P) :-
    male(B),
    sibling(B, P, _).

ancestor(A, D) :-
    parent(A, D).
ancestor(A, D) :-
    parent(A, X),
    ancestor(X, D).
