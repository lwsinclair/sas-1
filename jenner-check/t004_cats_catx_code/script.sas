/* cats() and catx(): build region codes by concatenating province /
   city / county fields. From xioabai.sas, 第二章. */
data code;
input city$ county$;
prov="37";
code1=cats(prov,city,county);
code2=catx("-",prov,city,county);
cards;
05 02
03 21
06 13
06 85
;
proc print;
run;
