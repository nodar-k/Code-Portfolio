/* Simulated rows with the NHANES variable names used in Vax-Uptake-NHANES.sas.
   Age differs by vaccine status for Hep B and HPV in different ways than for Hep A. */
data mergedset;
  do i = 1 to 80;
    ridageyr = 9 + mod(i * 7, 51);
    Hep_A_Vax = (mod(i, 2) = 0);
    Hep_B_Vax = (ridageyr < 30);
    HPV_Vax   = (ridageyr >= 40);
    output;
  end;
run;

title 'As written: Hep B and HPV blocks use CLASS Hep_A_Vax';
proc ttest data=mergedset;
  class Hep_A_Vax;
  var ridageyr;
run;

title 'Hep B block with CLASS Hep_B_Vax';
proc ttest data=mergedset;
  class Hep_B_Vax;
  var ridageyr;
run;

title 'HPV block with CLASS HPV_Vax';
proc ttest data=mergedset;
  class HPV_Vax;
  var ridageyr;
run;
