male(charles).
male(edward).
male(george).
male(harry).
male(james).
male(philip).
male(william).

female(camilla).
female(diana).
female(elizabeth).
female(louise).
female(sophie).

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
