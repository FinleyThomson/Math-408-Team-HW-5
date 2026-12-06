set X;

param b {X} >= 10;
param a1 {X} >= 10;
param a2 {X} >= 10;
param a3 {X} >= 10;
param a4 {X} >= 10;

var x {j in X} >= 0, <= 1;

maximize z: sum {j in X} b[j] * x[j];

subject to monem:  sum {j in X} a1[j] * x[j] <= sum {j in X} a1[j] / 2;
subject to sofie:  sum {j in X} a2[j] * x[j] <= sum {j in X} a2[j] / 2;
subject to sun:  sum {j in X} a3[j] * x[j] <= sum {j in X} a3[j] / 2;
subject to finley:  sum {j in X} a4[j] * x[j] <= sum {j in X} a4[j] / 2;



### GOMORY CUTS (THW3 Q2)

# Capacity slacks used in Team Homework 3.
# The first capacity constraint was multiplied by 2.
var s1 = sum {j in X} a1[j] * (1 - 2*x[j]);
var s2 = sum {j in X} a2[j] * (0.5 - x[j]);
var s3 = sum {j in X} a3[j] * (0.5 - x[j]);

# Upper-bound slacks
var u {j in X} = 1 - x[j];

# Slack of the first Gomory cut: left side minus right side
var s5 =
      0.08184143*x['x4'] + 0.77493606*x['x7']
    + 0.98337596*s1 + 0.86445013*s2 + 0.18670077*s3
    + 0.76726343*u['x1'] + 0.82097187*u['x2']
    + 0.80306905*u['x3'] + 0.86956522*u['x6']
    - 0.55882353;

# First Gomory cut
subject to Gomory_1:
    s5 >= 0;

# Second Gomory cut
subject to Gomory_2:
      0.09467456*x['x4'] + 0.89644970*x['x7']
    + 0.13757396*s1 + 0.21597633*s3
    + 0.88757396*u['x1'] + 0.94970414*u['x2']
    + 0.92899408*u['x3'] + 0.00591716*u['x6']
    + 0.84319527*s5
    >= 0.71562830;


### COVER INEQUALITIES (THW4 Q1)

# Monem's three cover inequalities

subject to Monem_C1:
    x['x1'] + x['x5'] + x['x8'] + x['x9'] <= 3;

subject to Monem_C2:
    x['x3'] + x['x5'] + x['x8'] + x['x9'] <= 3;

subject to Monem_C3:
    x['x4'] + x['x5'] + x['x8'] + x['x9'] <= 3;


# Sofie's three confirmed cover inequalities

subject to Sofie_C1:
    x['x5'] + x['x6'] + x['x7'] + x['x8'] <= 3;

subject to Sofie_C2:
    x['x4'] + x['x6'] + x['x7'] + x['x8'] <= 3;

subject to Sofie_C3:
    x['x4'] + x['x5'] + x['x7'] + x['x8'] <= 3;


# Sun's three cover inequalities

subject to Sun_C1:
    x['x1'] + x['x3'] + x['x5'] + x['x6'] + x['x8'] <= 4;

subject to Sun_C2:
    x['x1'] + x['x2'] + x['x3'] + x['x6'] + x['x9'] <= 4;

subject to Sun_C3:
    x['x2'] + x['x3'] + x['x5'] + x['x6'] + x['x8'] <= 4;


# Finley's three cover inequalities 

subject to Finley_C1:
    x['x1'] + x['x4'] + x['x5'] + x['x8'] <= 3;

subject to Finley_C2:
    x['x4'] + x['x5'] + x['x7'] + x['x8'] <= 3;

subject to Finley_C3:
    x['x1'] + x['x2'] + x['x3'] + x['x6'] + x['x7'] + x['x9'] <= 5;


### LIFTED COVER INEQUALITIES (THW4 Q4)

# Monem's lifted cover inequality
subject to Monem_Lifted:
    x['x2'] + x['x3'] + x['x5'] + x['x8'] + x['x9'] <= 3;


# Sofie's lifted cover inequality
subject to Sofie_Lifted:
    x['x1'] + x['x5'] + x['x6'] + x['x7'] + x['x8'] <= 3;


# Sun's lifted cover inequality
subject to Sun_Lifted:
    x['x2'] + x['x3'] + x['x5'] + x['x6'] + x['x8'] + x['x9'] <= 4;


# Finley's lifted cover inequality
subject to Finley_Lifted:
    x['x1'] + x['x2'] + x['x3'] + 2*x['x4'] + x['x6'] + x['x7'] + x['x9'] <= 5;


### TARGETED COVER INEQUALITIES (HW5)

## subject to Finley_Targeted:
    ## x['x1'] + x['x2'] + x['x3'] + x['x4'] + x['x5'] + x['x6'] + x['x7'] + x['x8'] + x['x9'] <= 5;

subject to Finley_Targeted:
    x['x2'] + x['x3'] + x['x4'] + 2*x['x5'] + x['x6'] + x['x7'] + x['x8'] + x['x9'] <= 5;

subject to Monem_Targeted:
    x['x1'] + x['x2'] + x['x3'] + x['x4'] + x['x5'] + x['x6'] + x['x7'] + x['x8'] + x['x9'] <= 5;

## subject to Sun_Targeted:
    ## x['x1'] + x['x2'] + x['x3'] + x['x4'] + x['x5'] + x['x6'] + x['x7'] + x['x8'] + x['x9'] <= 5;

subject to Sun_Targeted:
    x['x1'] + x['x2'] + x['x3'] + x['x5'] + x['x6'] + 2*x['x7'] + x['x8'] + x['x9'] <= 5;

## subject to Sofie_Targeted:
    ## x['x1'] + x['x2'] + x['x3'] + x['x4'] + x['x5'] + x['x6'] + x['x7'] + x['x8'] + x['x9'] <= 5;

subject to Sofie_Targeted:
    x['x1'] + x['x2'] + x['x3'] + x['x4'] + x['x5'] + x['x6'] + x['x7'] + x['x9'] <= 5;