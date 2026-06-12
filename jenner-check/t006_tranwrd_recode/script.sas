/* tranwrd(): recode Chinese efficacy categories (显效/痊愈 -> 有效) by
   chained substring replacement. From xioabai.sas, 第二章. */
data lx;
input id lx$;
lx1=tranwrd(lx,"显效","有效");
lx1=tranwrd(lx1,"痊愈","有效");
cards;
1 显效
2 有效
3 无效
4 痊愈
;
proc print;
run;
