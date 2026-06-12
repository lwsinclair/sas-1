/* proc format: custom $-informat (invalue) + numeric value format with
   Chinese labels, applied via INPUT and FORMAT. From xioabai.sas, 第二章. */
proc format;
invalue $grade 1="freshman" 2="sophomore" 3="junior" 4="senior";
value fscore low-<60="不及格" 60-<80="及格" 80-high="优秀";
data grade;
input id grade: $grade20. score;
format score fscore.;
cards;
1 1 60
2 4 59
3 3 80
4 2 79
;
proc print;
run;
