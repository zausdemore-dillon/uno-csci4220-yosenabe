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



% Question 3: make sure that two moved numbers do not cross or meet at any cell in the grid.

% path(X, Y, C, D): cell(C, D) is on the line of the number (X, Y)
% including start and target cells

% Horizontal move (same row Y): C lies between X and TX.
path(X, Y, C, Y) :- target(X, Y, TX, Y), cell(C, Y), (C-X)*(C-TX) <= 0.

% Vertical move (same column X): D lies between Y and TY.
path(X, Y, X, D) :- target(X, Y, X, TY), cell(X, D), (D-Y)*(D-TY) <= 0.

% Two different numbers cannot have a cell in common in their paths.
:- path(X1, Y1, C, D), path(X2, Y2, C, D), (X1, Y1) < (X2, Y2).



% Question 4: numbers that move to an area with an attached goal must sum to the goal.

% Not allowed for a number in area A that has goal G to move into the area if they don't sum to G.
:- goal(A,G), #sum{ N, X, Y: target(X, Y, XX, YY), area(XX, YY, A), number(X, Y, N) } != G.

#show target/4.