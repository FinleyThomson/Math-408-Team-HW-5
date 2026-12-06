set V;
set S;
set T;
set U;
set P;
set Q;

param d {V,V};

var x {i in V, j in V: i!=j} binary;

minimize obj_fun: sum{i in V, j in V: i!=j} d[i,j]*x[i,j];

subject to incoming {j in V}: sum{i in V: i!=j} x[i,j] == 1;
subject to outgoing {i in V}: sum{j in V: i!=j} x[i,j] == 1;

subject to edgeweight {i in V, j in V: i!=j}: x[i,j] + x[j,i] <=1;

subject to subtour1: sum{i in S, j in V diff S} x[i,j] >=1;
subject to subtour2: sum{i in T, j in V diff T} x[i,j] >=1;
subject to subtour3: sum{i in U, j in V diff U} x[i,j] >=1;
subject to subtour4: sum{i in P, j in V diff P} x[i,j] >=1;

