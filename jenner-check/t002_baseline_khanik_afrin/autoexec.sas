/* cap input rows for the captured run */
options obs=100;

/* sample stand-in for the abc.ad3 dataset the script reads */
libname abc ".";
data abc.ad3;
  call streaminit(3);
  do idno = 1 to 60;
    if mod(idno,2)=0 then group='Khanik'; else group='Afrin';
    agec = ifc(rand('uniform')<.5, '7 - 10', '11 - 14');
    gen = ifc(rand('uniform')<.5, 'Boy', 'Girl');
    inf = ifc(rand('uniform')<.3, 'Yes', 'No');
    ging = ifc(rand('uniform')<.4, 'Yes', 'No');
    plql = ifc(rand('uniform')<.5, 'Yes', 'No');
    painl = ifc(rand('uniform')<.5, 'None', 'Mild');
    tb = ifc(rand('uniform')<.7, 'Yes', 'No');
    tbf = ifc(rand('uniform')<.5, '<= 2 Times a Week', '> 2 Times a Week');
    cs = ifc(rand('uniform')<.5, '<= 2 Times a Week', '> 2 Times a Week');
    sds = ifc(rand('uniform')<.5, '<= 2 Times a Week', '> 2 Times a Week');
    sitm = ifc(rand('uniform')<.5, 'Yes', 'No');
    dst = ifc(rand('uniform')<.5, 'Mixed', 'Primary');
    treat = ifc(rand('uniform')<.5, 'Filling', 'Extraction');
    output;
  end;
run;
