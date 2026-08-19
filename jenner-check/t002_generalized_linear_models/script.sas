/* Adapted from "Generalized Linear Models.sas" (repo root).
   Substitution: the original reads PARKS.FILTEREDMONTHLYDATA, an external
   LIBNAME on the author's SAS Studio server, produced upstream by
   "SAS Program Capstone.sas" filtering to Great Smoky Mountains NP and
   Yellowstone NP. Here that filtered shape is loaded directly from a small
   inline sample (same rows as the author's filter would keep). The PROC
   GENMOD step itself — CLASS, MODEL, DIST — is unchanged from the
   author's script. */

data filteredMonthlyData;
	infile datalines dsd;
	length Park $40;
	input Park $ Year Month Recreation totalvisits;
	datalines;
Great Smoky Mountains NP,2019,1,45230,46781
Great Smoky Mountains NP,2019,6,120500,125085
Great Smoky Mountains NP,2019,12,68000,70168
Great Smoky Mountains NP,2020,1,30100,31108
Great Smoky Mountains NP,2020,6,98000,101864
Great Smoky Mountains NP,2020,12,52000,53899
Great Smoky Mountains NP,2021,1,48900,50524
Great Smoky Mountains NP,2021,6,131200,136435
Great Smoky Mountains NP,2021,12,71500,73942
Yellowstone NP,2019,1,15200,16495
Yellowstone NP,2019,6,89000,93801
Yellowstone NP,2019,12,9800,10504
Yellowstone NP,2020,1,8100,8807
Yellowstone NP,2020,6,71000,74945
Yellowstone NP,2020,12,7200,7728
Yellowstone NP,2021,1,16100,17471
Yellowstone NP,2021,6,93500,98547
Yellowstone NP,2021,12,10300,11046
;
run;

ods noproctitle;
ods graphics / imagemap=on;

proc genmod data=filteredMonthlyData plots=(predicted resraw(index)
		stdreschi(index) );
	class Month Park Year totalvisits / param=glm;
	model Recreation=Month Park Year totalvisits / dist=normal;
run;
