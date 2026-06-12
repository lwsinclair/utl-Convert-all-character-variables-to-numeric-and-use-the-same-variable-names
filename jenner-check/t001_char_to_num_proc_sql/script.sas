/* Convert all character variables to numeric and use the same variable names
   Source: utl-Convert-all-character-variables-to-numeric-and-use-the-same-variable-names.sas
   Technique: PROC SQL with input(var, best.) to recast char columns as numeric,
   preserving original variable names — the expanded form of the do_over macro approach.
*/

/* Input dataset: character variables a-e holding numeric strings */
data have;
    input (a b c d e) ($);
    cards4;
1 1 1 1 1
2 3 4 5 6
7 8 9 0 1
;;;;
run;

proc contents data=have;
run;

/* The do_over macro expands to this PROC SQL — convert all char vars to numeric */
proc sql;
  create table want as
  select
    input(a, best.) as a,
    input(b, best.) as b,
    input(c, best.) as c,
    input(d, best.) as d,
    input(e, best.) as e
  from have;
quit;

proc contents data=want;
run;

proc print data=want;
  title "Numeric want dataset";
run;
