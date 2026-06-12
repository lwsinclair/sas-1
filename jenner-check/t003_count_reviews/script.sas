/* count(): tally a Chinese substring ("漂亮" = pretty) across product
   reviews read with the & modifier. From xioabai.sas, 第二章. */
data cloth;
input pj&:$20.;
beauty=count(pj,"漂亮");
cards;
裙子很漂亮，穿起来有仙女的感觉
裙子很喜欢，很漂亮，不知道面料牢固不牢固
裙子很漂亮
裙子很飘逸
;
proc print;
run;
