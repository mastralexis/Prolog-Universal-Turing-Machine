:- module(utm, [simulate/6, move/4, show_tape/1]).
% --------- Tape ------------- 
% L is the list before the current position (Head)
% H is the Head (current)
% R is the list right of the head
% tape(L, H, R).

% ------------ Movement logic ----------------
% move(Direction, BlankSymbol, OldTape, NewTape)

% this is true if head is pushed into the left stack and the first element of the right stack becomes the head 
move(right, _, tape(L, H, [RHead|RTail]), tape([H|L], RHead, RTail)).
% if right list is empty Blank becomes the head and again the old head is pushed to the left stack 
move(right, Blank, tape(L, H, []), tape([H|L], Blank, [])).
move(left, _, tape([LHead|LTail], H, R), tape(LTail, LHead, [H|R])).
move(left, Blank, tape([], H, R), tape([], Blank, [H|R])).
move(stay, _, Tape, Tape).

% simulate(Rules, State, FinalStates, Blank, Tape, FinalTape)
% base case: the machine stops when it reaches a state that belongs to the set of Final States
simulate(_, State, FinalStates, _, Tape, Tape) :- member(State, FinalStates).
% rec case:
simulate(Machine, State, FinalStates, Blank, tape(L, H, R), FinalTape) :-
    % check to find the corresponding rule from out current State
    rule(Machine, State, H, NextState, NewSymbol, Direction),
    % place the NewSymbol into the tape
    TempTape = tape(L, NewSymbol, R),
    % move head
    move(Direction, Blank, TempTape, NextTape),
    % rec call
    simulate(Machine, NextState, FinalStates, Blank, NextTape, FinalTape).


% show the tape (with the left stack reversed)
show_tape(tape(Left, Head, Right)) :-
    reverse(Left, NormalLeft),
    format('Tape: ~w [~w] ~w ~n', [NormalLeft, Head, Right]).

