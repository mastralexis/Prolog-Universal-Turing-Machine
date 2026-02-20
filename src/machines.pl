:- module(machines, [rule/6]).

%Rule(State, H, NewState, NewSymbol, Direction)

% -------- Bitflip rules --------
rule(bitFlip, q0, 0, q0, 1, right).         % if read 0, write 1, move right, stay in q0
rule(bitFlip, q0, 1, q0, 0, right).         % if read 1, write 0, move right, stay in q0
rule(bitFlip, q0, b, halt, b, stay).        % if read blank (end of string), halt.

% ----- Incrementer rules -------
rule(incrementer, q0, 0, q0, 0, right).     % if read 0, write 0, move right, stay in start
rule(incrementer, q0, 1, q0, 1, right).     % if read 1, write 1, move right, stay in start
rule(incrementer, q0, b, q1, b, left).      % if read blank (end of string), write blank, move left, switch to add
rule(incrementer, q1, 0, halt, 1, stay).    % if read 0, write 1, stay, halt
rule(incrementer, q1, 1, q1, 0, left).      % if read 1, write 0, move left, stay in add
rule(incrementer, q1, b, halt, 1, stay).    % if read blank, write 1, stay, halt
