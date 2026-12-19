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
			Diabetes_mellitus=round(percapita_diabetes*population);
			Malignant_neoplasms=round(percapita_neoplasms*population);
			Cardiovascular_diseases=round(percapita_cardio*population);
			Chronic_obstructive_pulmonary=round(percapita_pulmonary*population);
			output;
		end;
	end;
	drop c s z;
run;

%let interval =  Higher Middle Low Lowest All Calories_Median 
	Fat_Median Protein_Median Carbohydrate_Median percapita_all;

proc glm data=capstone.consumpfoodhealth plots=diagnostics;
	model diabetes_mellitus=all;
	title "One-Way ANOVA with Consumption as Predictor";
run;

proc reg data=capstone.consumpfoodhealth;
	model diabetes_mellitus=all;
	title "Simple Regression with Consumption as Regressor";
run;
proc glmselect data=capstone.consumpfoodhealth plots=all; 
	model diabetes_mellitus = &interval/ selection=stepwise select=BIC;
	title "BIC STEPWISE Selection with Diabetes"; 
run;
proc reg data=capstone.consumpfoodhealth plots(only)=(rsquare adjrsq cp); 
	model diabetes_mellitus = &interval / selection=rsquare adjrsq cp; 
	title "All Possible Model Selection for Diabetes";
run; 
