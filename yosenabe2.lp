%% Your code here
% Question 1: move blocks into gray areas

% There are four directions that a number can move (up, down, right, left)
dir(0,1; 0,-1; 1,0; -1,0).

% visits(X, Y, DX, DY, XX, YY): start at the number (X,Y) and visits
% in direction (DX,DY), where the line passes through a cell (XX,YY).
visits(X, Y, DX, DY, X+DX, Y+DY) :- number(X,Y,_), dir(DX,DY), cell(X+DX,Y+DY).
visits(X, Y, DX, DY, XX+DX, YY+DY) :- visits(X, Y, DX, DY, XX, YY), cell(XX+DX, YY+DY).


% candidate(X, Y, DX, DY, XX, YY): (XX,YY) is a possible target with the number in (X,Y):
% first cell of area A with a direction along for it to visits.
candidate(X, Y, XX, YY) :- visits(X, Y, DX, DY, XX, YY), area(XX, YY, A),
                            not seen_area(X, Y, DX, DY, XX, YY, A).


% Every number is visitsd to exactly one candidate target.
1 { target(X, Y, XX, YY) : candidate(X, Y, XX, YY) } 1 :- number(X,Y,_).



% Question 2: there must be at least one number in every gray area.

% occupied(A): a number is moved into a cell of area A.
occupied(A) :- target(_, _, XX, YY), area(XX, YY, A).

% No area can exist and not be occupied
:- area(_, _, A), not occupied(A).


#show target/4.