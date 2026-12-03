/* cap input rows for the captured run */
options obs=100;

/* sample stand-in for the analyses.pam_trust dataset the script reads */
libname analyses ".";
data analyses.pam_trust;
  call streaminit(7);
  do idno = 1 to 60;
    r = rand('uniform');
    if r < .45 then age_cat='<65'; else if r < .8 then age_cat='65 - 74'; else age_cat='>=75';
    if rand('uniform') < .5 then do; gendern=1; gender='Male'; end; else do; gendern=0; gender='Female'; end;
    k = ceil(rand('uniform')*3);
    race = scan('White,Black/African American,Other', k, ',');
    racen = k;
    educationn = (rand('uniform') < .6);
    education = ifc(educationn=1, 'Greater than High School', 'High School or Less');
    incomen = (rand('uniform') < .55);
    income = ifc(incomen=1, '>20,000', '<=20,000');
    married = ifc(rand('uniform') < .5, 'Yes', 'No');
    financialstrain = ifc(rand('uniform') < .4, 'Yes', 'No');
    trust = round(20 + rand('normal')*4, 1);
    pam_sum = round(60 + rand('normal')*8, 1);
    socsupport = round(30 + rand('normal')*5, 1);
    sdm = round(25 + rand('normal')*6 + 0.1*(trust-20), 1);
    output;
    if mod(idno,15)=0 then output;
  end;
  drop r k;
run;
