/* anyalpha / anydigit / substrn: split an alphanumeric model code into
   its letter prefix and numeric suffix. From xioabai.sas, 第二章. */
data computer;
input type$@@;
alpha=anyalpha(type);
digit=anydigit(type);
xl=substrn(type,alpha,digit-alpha);
xh=substrn(type,digit,length(type)-digit+1);
cards;
TP340 KS320 B3510 C560 H430
;
PROC PRINT;
run;
