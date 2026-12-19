/* Stand-in input for this bundle: the repo's consumpfoodhealth table is built
   from CSV folders outside the repo (see Food_Data_Categorize.sas), so a small
   table with the same column names is generated here. */
%let caps=.;
libname capstone "&caps";

data capstone.consumpfoodhealth;
	length Country $20 Sector $60;
	do c=1 to 8;
		do s=1 to 12;
			cat=mod(c*5+s*3, 9) + 1;
			Country=cats('Country', c);
			Sector=cats('Sector', cat);
			Higher=40 + 7*c + 3*s;
			Middle=25 + 5*c + 2*s;
			Low=12 + 3*c + s;
			Lowest=5 + 2*c + s/2;
			All=20 + 4*c + 2*s + mod(c*s, 7);
			population=1000000*(c+2);
			Calories_Median=80 + 22*mod(cat*7, 23);
			Fat_Median=1 + mod(cat*5, 11) + s/10;
			Protein_Median=2 + mod(cat*3, 13) + c/10;
			Carbohydrate_Median=5 + mod(cat*11, 29);
			percapita_all=(All*1000000)/population;
			z=sin(c*12.9898 + s*78.233 + c*s*3.7);
			percapita_diabetes=0.00025 + 0.00012*z + 0.00001*(mod(cat,3)-1);
			percapita_neoplasms=0.0006 + 0.0002*mod(c+s,5);
			percapita_cardio=0.0015 + 0.0004*mod(c*s,5);
			percapita_pulmonary=0.0002 + 0.0001*mod(c+2*s,5);
			output;
		end;
	end;
	drop c s z;
run;

/* Stand-in for Step One: the repo's diabetes_bin definition, then every second row is "train" */
data capstone.consumpfoodhealth; 
	set capstone.consumpfoodhealth; 
	if percapita_diabetes >= 	2.52795E-04 then diabetes_bin = 1; 
	else diabetes_bin =0; 
run; 
data capstone.diabetes_train;
	set capstone.consumpfoodhealth;
	if mod(_n_,2)=1;
run;

/* Step Three: Computing Smoothed Weight of Evidence */

%global rho1; 
proc sql noprint; 
	select mean(diabetes_bin) into :rho1
	from capstone.diabetes_train; 
run; 

proc means data=capstone.diabetes_train sum nway noprint; 
	class cat; 
	var diabetes_bin; 	
	output out=work.diab_counts sum=events; 
run; 

filename brswoe "./diab_brswoe.sas";

data _null_; 
	file brswoe; 
	set work.diab_counts end=last; 
	logit=log((events + &rho1*24)/(_FREQ_ - events + (1-&rho1)*24)); 
	if _n_=1 then put "select (cat);" ; 
	put " when ('" cat +(-1)"') cat_swoe = " logit ";"; 
	if last then do; 
	logit = log(&rho1/(1-&rho1)); 
	put " otherwise cat_swoe = " logit ";" / "end;";
	end;
run; 

data work.train_imputed_swoe_diab; 
	set capstone.diabetes_train; 
	%include brswoe /source2;
run;

/* Step Four: Detecting Nonlinear Relationships */

ods select none; 
ods output spearmancorr=work.spearman
			hoeffdingcorr=work.hoeffding; 

proc corr data=work.train_imputed_swoe_diab spearman hoeffding; 
	var diabetes_bin; 
	with percapita_all calories_median fat_median protein_median carbohydrate_median cat_swoe; 
run; 

ods select all; 

proc sort data=work.spearman; 
	by variable; 
run; 

proc sort data=work.hoeffding; 
	by variable; 
run; 

data work.correlations; 
	merge work.spearman(rename=(diabetes_bin=scorr pdiabetes_bin=spvalue))
		  work.hoeffding(rename=(diabetes_bin=hcorr pdiabetes_bin=hpvalue));
	by variable; 
	scorr_abs=abs(scorr);
	hcorr_abs=abs(hcorr);
run; 

proc rank data=work.correlations out=work.correlations1 descending; 
	var scorr_abs hcorr_abs;
	ranks ranksp rankho;
run; 

proc sort data=work.correlations1; 
	by ranksp; 
run; 

title1 "Rank of Spearman Correlations and Hoeffding Correlations";
proc print data=work.correlations1 label split='*';
	var variable ranksp rankho scorr spvalue hcorr hpvalue; 
	label ranksp = 'Spearman rank*of variables'
		  scorr = 'Spearman Correlation'
		  spvalue = 'Spearman p-value'
		  rankho = 'Hoeffding rank*of variables'
		  hcorr = 'Hoeffding Correlation'
		  hpvalue = 'Hoeffding p-value';
run;
	
