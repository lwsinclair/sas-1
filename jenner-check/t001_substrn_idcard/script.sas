/* substrn / mod / length: extract gender + birthdate digits from a
   Chinese national ID number (身份证). From xioabai.sas, 第二章. */
data iden;
input sfz: $18.;
if length(sfz)=18
then tq=substrn(sfz,17,1);
else tq=substrn(sfz,15,1);
if mod(tq,2)=1 then gender="男";
else gender="女";
if length(sfz)=18 then bir=substrn(sfz,7,8);
else bir=substrn(sfz,4,8);
cards;
142703199601083018
360533801215792
;
proc print;
run;
