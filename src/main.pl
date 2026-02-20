:- use_module(utm).
:- use_module(machines).

run_test(MachineName, Init, Finals, Blank, InputTape) :-
    format('~w~n', [MachineName]),
    % before
    write('Before: '), show_tape(InputTape),
    % run simulation
    simulate(MachineName, Init, Finals, Blank, InputTape, FinalTape),
    % after
    write('After:  '), show_tape(FinalTape),
    nl.

% demo predicate
demo :-
    % Bit Flipper on [0, 1, 1]
    run_test(bitFlip, q0, [halt], b, tape([], 0, [1, 1, b])),
    % Incrementer on Binary [1, 1]
    run_test(incrementer, q0, [halt], b, tape([], 1, [1, b])).

