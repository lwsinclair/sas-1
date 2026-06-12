/* proc format PICTURE: a currency picture with a ￥ prefix and a percent
   picture, applied to profit data. From xioabai.sas, 第二章. */
proc format;
picture pft low-high="0,000,000"(prefix="￥");
picture pro low-high="09.99%";
run;
data profit;
input profit prop;
format profit pft. prop pro.;
cards;
298630 16.72
365800 21.30
;
proc print;
run;
