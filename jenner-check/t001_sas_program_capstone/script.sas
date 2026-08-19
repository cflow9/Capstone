/* Adapted from "SAS Program Capstone.sas" (repo root).
   Substitution: the original PROC IMPORT reads an external XLSX
   ("Monthly Data 2017_2021.xlsx") into LIBNAME Parks, which points at the
   author's SAS Studio home directory (/home/u59841240/Capstone/...). Here a
   small inline sample with the same column shape (18 rows across 3 NPS
   parks, matching the "Park,Region,State,Year,Month,..." shape of the
   author's raw workbook) replaces the PROC IMPORT, and LIBNAME Parks/
   Results point at WORK. Every data step, PROC step and option below
   (rename, drop, format, totalvisits sum, missing checks, sort, the Great
   Smoky Mountains / Yellowstone filter, PRINT, UNIVARIATE, CORR) is
   unchanged from the author's script. */

LIBNAME Parks (work);
LIBNAME Results (work);

Options VALIDVARNAME=ANY;

/*SAMPLE OF THE MONTHLY VISITATION DATA (in place of the author's PROC IMPORT)*/
data Parks.monthlyData;
	infile datalines dsd;
	length Park $40;
	input Park $ Year Month RecreationVisits NonRecreationVisits RVCampers
		TentCampers BackcountryCampers ConcessionerCamping ConcessionerLodging
		MiscOvernightStays NonRecreationOvernightStays;
	datalines;
Great Smoky Mountains NP,2019,1,45230,1200,15,80,20,5,10,3
Great Smoky Mountains NP,2019,6,120500,3400,220,650,90,40,120,15
Great Smoky Mountains NP,2019,12,68000,1800,60,200,35,10,30,5
Great Smoky Mountains NP,2020,1,30100,900,10,50,12,3,6,2
Great Smoky Mountains NP,2020,6,98000,2900,180,500,70,30,95,10
Great Smoky Mountains NP,2020,12,52000,1400,45,150,25,8,22,4
Great Smoky Mountains NP,2021,1,48900,1250,18,85,22,6,11,3
Great Smoky Mountains NP,2021,6,131200,3600,240,700,100,45,130,18
Great Smoky Mountains NP,2021,12,71500,1900,65,210,38,11,32,6
Yellowstone NP,2019,1,15200,600,90,300,40,60,150,20
Yellowstone NP,2019,6,89000,2100,410,1200,180,220,480,80
Yellowstone NP,2019,12,9800,300,25,90,15,20,45,6
Yellowstone NP,2020,1,8100,350,50,160,22,35,80,12
Yellowstone NP,2020,6,71000,1700,340,980,150,190,410,65
Yellowstone NP,2020,12,7200,250,18,70,11,15,33,4
Yellowstone NP,2021,1,16100,640,95,315,42,63,158,21
Yellowstone NP,2021,6,93500,2200,430,1260,190,230,505,84
Yellowstone NP,2021,12,10300,320,27,95,16,21,47,7
Zion NP,2019,6,45000,1100,140,410,60,70,160,25
Zion NP,2020,6,38000,950,120,350,50,60,135,20
;
run;

/*CHECKING THE DATASET WAS IMPORTED*/
PROC PRINT data=parks.monthlydata (obs=1000);
RUN;
/*CHECKING THE VARIABLES*/
PROC contents data=parks.monthlydata;
RUN;
/*CLEANING THE DATA SET*/
data Parks.MonthlySummaryData;
set Parks.monthlydata;
rename RecreationVisits = Recreation;
format RecreationVisits comma15.2 NonRecreationVisits comma15.2 RVCampers comma15.2 TentCampers comma15.2 BackcountryCampers comma15.2 ConcessionerCamping comma15.2 ConcessionerLodging comma15.2 MiscOvernightStays comma15.2 NonRecreationOvernightStays comma15.2;
totalvisits = SUM(of RecreationVisits NonRecreationVisits RVCampers TentCampers BackcountryCampers ConcessionerCamping ConcessionerLodging MiscOvernightStays NonRecreationOvernightStays);
if missing(RecreationVisits) then PUT "Recreation Visits is missing from the data set";
if missing(NonRecreationVisits) then PUT "Non Recreation Visits is missing from the data set";
if missing(RVCampers) then PUT "RV Campers is missing from the data set";
if missing(TentCampers) then PUT "Tent Campers is missing from the data set";
if missing(BackcountryCampers) then PUT "Backcountry Campers is missing from the data set";
if missing(ConcessionerLodging) then PUT "Concessioner Lodging is missing from the data set";
if missing(MiscOvernightStays) then PUT "Misc. Overnight Stays is missing from the data set";
if missing(NonRecreationOvernightStays) then PUT "Non Recreation Overnight Stays is missing from the data set";
if missing(ConcessionerCamping) then PUT "Concessioner Camping is missing from the data set";
RUN;

proc sort data = parks.MonthlySummaryData out=Parks.MonthlySorted nodup;
by Park year Month;
run;

data Parks.MonthlyClean;
set Parks.MonthlySorted;
	drop  NonRecreationVisits RVCampers TentCampers BackcountryCampers ConcessionerCamping ConcessionerLodging MiscOvernightStays NonRecreationOvernightStays;
RUN;

data Results.MonthlyCleanData;
set Parks.MonthlyClean;
RUN;

PROC print data=Results.MonthlyCleanData;
RUN;

DATA Parks.filteredMonthlyData;
set Parks.monthlyClean;
where park IN ('Great Smoky Mountains NP','Yellowstone NP');
run;

PROC PRINT DATA=parks.filteredMonthlyData;
RUN;

data Results.filteredMonthlyData;
set parks.filteredmonthlydata;
Run;

PROC PRINT DATA=Results.filteredMonthlyData;
RUN;

PROC univariate data= parks.filteredmonthlydata;
RUN;

ods graphics on;
title 'Bivariate Data';
proc corr data=Parks.filteredMonthlyData polychoric nomiss plots=matrix(histogram);
   var year recreation totalvisits month;
	by park;
run;
