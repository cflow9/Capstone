/* Adapted from "Month Park Recreation.sas" (repo root).
   Substitution: the original reads PARKS.FILTEREDMONTHLYDATA, an external
   LIBNAME on the author's SAS Studio server. Here that filtered shape is
   loaded directly from a small inline sample. The three PROC SGPLOT steps —
   clustered vbar grouped by Month, one per response variable — are
   unchanged from the author's script. */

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

ods graphics / reset width=6.4in height=4.8in imagemap;

proc sgplot data=filteredMonthlyData;
	title height=14pt "Month Park Recreation";
	vbar Park / response=Recreation group=Month groupdisplay=cluster;
	yaxis grid;
run;

ods graphics / reset;
title;

ods graphics / reset width=6.4in height=4.8in imagemap;

proc sgplot data=filteredMonthlyData;
	title height=14pt "Month Park Total Visits";
	vbar Park / response=totalvisits group=Month groupdisplay=cluster;
	yaxis grid;
run;

ods graphics / reset;
title;

ods graphics / reset width=6.4in height=4.8in imagemap;

proc sgplot data=filteredMonthlyData;
	title height=14pt "Month Park Total Visits";
	vbar Park / response=year group=Month groupdisplay=cluster;
	yaxis grid;
run;

ods graphics / reset;
title;
