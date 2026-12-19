/* Stand-in input for this bundle: the repo's two import macros (Food_Data Import
   Macro.sas, Comsumption_Data Import Macro.sas) read folders of CSV files that
   live outside the repo, so their combined results are rebuilt here from a
   sample of the repo's own food_data/ file names and nutrient rows, plus a
   few countries from the repo's Health Outcomes and population files. */
%let caps=.;
libname capstone "&caps";

data capstone.combined_food_data;
	length Namevar $50;
	input Namevar Calories Fat Protein Carbohydrate;
datalines;
alcoholic_beverage_80_proof_vodka_distilled 231.00 0.00 0.00 0.00
alcoholic_beverage_cabernet_franc_red_table_wine 83.00 0.00 0.07 2.45
alcoholic_beverage_chenin_blanc_white_table_wine 80.00 0.00 0.07 3.31
alcoholic_beverage_low_carb_light_beer 27.00 0.00 0.17 0.73
arrowroot_raw 65.00 0.20 4.24 13.39
baking_chocolate_liquid_unsweetened 472.00 47.70 12.10 36.20
barley_hulled 354.00 2.30 12.48 73.48
beef_raw_separable_fat_retail_cuts 674.00 70.89 8.21 0.00
beverages_chicory_instant_coffee 3.00 0.00 0.09 0.75
beverages_no_caffeine_lemonlime_soda_carbonated 41.00 0.00 0.09 10.42
beverages_well_tap_water 0.00 0.00 0.00 0.00
blueberries_frozen_wild 57.00 0.16 0.00 13.85
bread_rye 259.00 3.30 8.50 48.30
bread_wheat 274.00 4.53 10.67 47.54
cabbage_raw 25.00 0.10 1.28 5.80
cake_prepared_from_recipe_gingerbread 356.00 16.40 3.90 49.20
candies_preparedfromrecipe_toffee 560.00 32.75 1.07 64.72
cassava_raw 160.00 0.28 1.36 38.06
cheese_camembert 300.00 24.26 19.80 0.46
cheese_gouda 356.00 27.44 24.94 2.22
cheese_muenster 368.00 30.04 23.41 1.12
cherries_sweetened_dried_tart 333.00 0.73 1.25 80.45
chicken_spread 158.00 17.56 18.01 4.05
cocoa_unsweetened_dry_powder 228.00 13.70 19.60 57.90
corn_flour_blue_harina_de_maiz_morado_wholegrain 364.00 5.09 8.75 73.89
cream_cultured_sour 198.00 19.35 2.44 4.63
croissants_butter 406.00 21.00 8.20 45.80
durian_raw_or_frozen 147.00 5.33 1.47 27.09
egg_dried_whole 592.00 43.90 48.05 1.13
egg_raw_fresh_whole_duck 185.00 13.77 12.81 1.45
figs_raw 74.00 0.30 0.75 19.18
fish_prepared_frozen_fish_sticks 277.00 16.23 11.01 21.66
fish_regular_lox_smoked_chinook_salmon 117.00 4.32 18.28 0.00
game_meat_raw_deer 120.00 2.42 22.96 0.00
game_meat_raw_moose 102.00 0.74 22.24 0.00
goose_raw_meat_and_skin_domesticated 371.00 33.62 15.86 0.00
ham_minced 263.00 20.68 16.28 1.84
ice_creams_rich_chocolate 251.00 16.98 4.72 19.78
jams_and_preserves_any_flavor_no_sugar_with_sodium_saccharin 132.00 0.30 0.30 53.42
kale_raw 35.00 1.49 2.92 4.42
lard 902.00 100.00 0.00 0.00
mango_nectar_canned 51.00 0.06 0.11 13.12
melon_balls_frozen 33.00 0.25 0.84 7.94
milk_dessert_chocolate_milkfat_free_frozen 167.00 1.00 4.30 37.70
milk_without_added_vitamin_a_and_vitamin_d_1_fat_fluid 42.00 0.97 3.37 4.99
muffins_wholewheat_english 203.00 2.10 8.80 40.40
oil_approx_65_linoleic_sunflower 884.00 100.00 0.00 0.00
oil_salad_or_cooking_olive 884.00 100.00 0.00 0.00
onions_unprepared_whole_frozen 35.00 0.06 0.89 8.45
pasta_dry_wholewheat 352.00 2.93 13.87 73.37
peas_raw_green 81.00 0.40 5.42 14.45
pickle_relish_hot_dog 91.00 0.46 1.50 23.35
pie_prepared_from_recipe_pecan 412.00 22.20 4.90 52.20
potatoes_baked_flesh_and_skin_russet 95.00 0.13 2.63 21.44
puddings_prepared_with_2_milk_dry_mix_rice 111.00 1.63 3.29 20.81
rhubarb_uncooked_frozen 21.00 0.11 0.55 5.10
salt_table 0.00 0.00 0.00 0.00
shortening_industrial_lard_and_vegetable_oil 900.00 100.00 0.00 0.00
spices_dried_basil 233.00 4.07 22.98 47.75
spinach_raw 23.00 0.39 2.86 3.63
sugars_granulated 387.00 0.00 0.00 99.98
sweeteners_brown_granulated_sugar_substitute 347.00 0.00 2.06 84.77
tea_hohoysi_hopi_brewed_herbal 2.00 0.20 0.12 0.00
turnips_unprepared_frozen 16.00 0.16 1.04 2.94
;
run;

data capstone.combined_consump_data;
	length Country $20 Sector $100;
	array secs{12} $100 _temporary_ ('Rice' 'Bread' 'Pork' 'Poultry' 'Cheese' 'Sugar'
		'Beer' 'Wine' 'Spirits' 'Pasta Products' 'Beef and Veal' 'Fresh Milk');
	array ctry{6} $20 _temporary_ ('Afghanistan' 'Brazil' 'India' 'Kenya' 'Vietnam' 'Bolivia');
	do c=1 to 6;
		do s=1 to 12;
			Country=ctry{c};
			Sector=secs{s};
			Higher=round(40 + 7*c + 3*s, 0.1);
			Middle=round(25 + 5*c + 2*s, 0.1);
			Low=round(12 + 3*c + s, 0.1);
			Lowest=round(5 + 2*c + s/2, 0.1);
			All=round(20 + 4*c + 2*s, 0.1);
			output;
		end;
	end;
	drop c s;
run;


data capstone.food_data_cats;
	set capstone.combined_food_data;
	if INDEX(Namevar, 'rice')>0 then cat=1;
	else if INDEX(Namevar, 'pasta')>0 then cat=5;
	else if INDEX(Namevar, 'crackers')>0 then cat=4;
	else if INDEX(Namevar, 'rusk')>0 then cat=4;
	else if INDEX(Namevar, 'toast')>0 then cat=4; 
	else if INDEX(Namevar, 'biscuit')>0 then cat=4; 
	else if	INDEX(Namevar, 'wafer')>0 then cat=4; 
	else if INDEX(Namevar, 'waffle')>0 then cat=4;
	else if INDEX(Namevar, 'muffin')>0 then cat=4; 
	else if INDEX(Namevar, 'croissant')>0 then cat=4; 
	else if INDEX(Namevar, 'cake')>0 then cat=4; 
	else if INDEX(Namevar, 'tart')>0 then cat=4; 
	else if INDEX(Namevar, 'pie')>0 then cat=4;
	else if INDEX(Namevar, 'bread')>0 then cat=3;
	else if INDEX(Namevar, 'english')>0 then cat=3;
	else if INDEX(Namevar, 'bagel')>0 then cat=3;
	else if INDEX(Namevar, 'butterscotch')>0 then cat=26;
	else if INDEX(Namevar, 'goat')>0 then cat=8;
	else if INDEX(Namevar, 'maiz')>0 then cat=2;
	else if INDEX(Namevar, 'wheat')>0 then cat=2; 
	else if INDEX(Namevar, 'barley')>0 then cat=2; 
	else if INDEX(Namevar, 'oat')>0 then cat=2;
	else if INDEX(Namevar, 'grain')>0 then cat=2;
	else if INDEX(Namevar, 'beef')>0 then cat=6;
	else if INDEX(Namevar, 'veal')>0 then cat=6;
	else if INDEX(Namevar, 'pork')>0 then cat=7;
	else if INDEX(Namevar, 'egg_custard')>0 then cat=16;
	else if INDEX(Namevar, 'egg_raw')>0 then cat=16;
	else if INDEX(Namevar, 'egg_poached')>0 then cat=16;
	else if INDEX(Namevar, 'egg_pasteurized')>0 then cat=16;
	else if INDEX(Namevar, 'egg_dried')>0 then cat=16;
	else if INDEX(Namevar, 'egg_fresh')>0 then cat=16;
	else if INDEX(Namevar, 'lamb')>0 then cat=8;
	else if INDEX(Namevar, 'mutton')>0 then cat=8;
	else if INDEX(Namevar, 'chicken')>0 then cat=9;
	else if INDEX(Namevar, 'duck')>0 then cat=9;
	else if INDEX(Namevar, 'goose')>0 then cat=9;
	else if INDEX(Namevar, 'turkey')>0 then cat=9;
	else if INDEX(Namevar, 'guinea')>0 then cat=9;
	else if INDEX(Namevar, 'game')>0  then cat=10;
	else if INDEX(Namevar, 'tea')>0 then cat=28;
	else if INDEX(Namevar, 'seal')>0 then cat=10;
	else if INDEX(Namevar, 'ham')>0 then cat=10;
	else if INDEX(Namevar, 'bacon')>0 then cat=10;
	else if INDEX(Namevar, 'spam')>0 then cat=10;
	else if INDEX(Namevar, 'fish_raw')>0 then cat=11;
	else if INDEX(Namevar, 'fish_dried')>0 then cat=12; 
	else if INDEX(Namevar, 'fish_regular_lox')>0 then cat=12;
	else if INDEX(Namevar, 'fish_pickled')>0 then cat=12;
	else if INDEX(Namevar, 'fish_prepared')>0 then cat=12; 
	else if INDEX(Namevar, 'fish_smoked')>0 then cat=12;
	else if INDEX(Namevar, 'curd')>0 then cat=15;
	else if INDEX(Namevar, 'cheese')>0 then cat=15;
	else if	INDEX(Namevar, 'dessert')>0 then cat=14;
	else if INDEX(Namevar, 'chocolate')>0 then cat=26;
	else if INDEX(Namevar, 'ice_cream')>0 then cat=26;
	else if INDEX(Namevar, 'toffee')>0 then cat=26;
	else if INDEX(Namevar, 'gum')>0 then cat=26;
	else if INDEX(Namevar, 'yogurt')>0 then cat=14;
	else if INDEX(Namevar, 'cream')>0 then cat=14;
	else if INDEX(Namevar, 'evaporated') then cat=14; 
	else if INDEX(Namevar, 'milk')>0 then cat=13;	
	else if INDEX(Namevar, 'butter_salted')>0 then cat=17; 
	else if INDEX(Namevar, 'butter_without_salt')>0 then cat=17; 
	else if INDEX(Namevar, 'margarine')>0  then cat=17;
	else if INDEX(Namevar, 'oil')>0 then cat=18;
	else if INDEX(Namevar, 'lard')>0 then cat=18;
	else if INDEX(Namevar, 'melons_raw')>0 then cat=19;
	else if INDEX(Namevar, 'melon_raw')>0 then cat=19;
	else if INDEX(Namevar, 'strawberries_raw')>0 then cat=19;
	else if INDEX(Namevar, 'blueberries_raw')>0 then cat=19;
	else if INDEX(Namevar, 'blackberries_raw')>0 then cat=19;
	else if INDEX(Namevar, 'figs_raw')>0 then cat=19;
	else if INDEX(Namevar, 'plums_raw')>0 then cat=19;
	else if INDEX(Namevar, 'bananas_raw')>0 then cat=19; 
	else if INDEX(Namevar, 'pears_raw')>0 then cat=19;
	else if INDEX(Namevar, 'limes_raw')>0 then cat=19;
	else if INDEX(Namevar, 'durian_raw')>0 then cat=19;
	else if INDEX(Namevar, 'loganberries_frozen')>0 then cat=20;
	else if INDEX(Namevar, 'melon_balls_frozen')>0 then cat=20;
	else if INDEX(Namevar, 'blueberries_frozen')>0 then cat=20;
	else if INDEX(Namevar, 'nance')>0 then cat=20;
	else if INDEX(Namevar, 'persimmons')>0 then cat=20;
	else if INDEX(Namevar, 'rhubarb_uncooked_frozen')>0 then cat=20;
	else if INDEX(Namevar, 'beets_raw')>0 then cat=21;
	else if INDEX(Namevar, 'onions_raw')>0 then cat=21; 
	else if INDEX(Namevar, 'broccoli_raw')>0 then cat=21; 
	else if INDEX(Namevar, 'kale_raw')>0 then cat=21;
	else if INDEX(Namevar, 'celery_raw')>0 then cat=21;
	else if INDEX(Namevar, 'spinach_raw')>0 then cat=21; 
	else if INDEX(Namevar, 'pumpkin_raw')>0 then cat=21;
	else if INDEX(Namevar, 'cabbage_raw')>0 then cat=21;
	else if INDEX(Namevar, 'eggplant_raw')>0 then cat=21; 
	else if INDEX(Namevar, 'asparagus_raw')>0 then cat=21;
	else if INDEX(Namevar, 'peas_raw')>0 then cat=21;
	else if INDEX(Namevar, 'bamboo_shoots_raw')>0 then cat=21;
	else if INDEX(Namevar, 'potato')>0 then cat=22; 
	else if INDEX(Namevar, 'arrowroot')>0 then cat=22;
	else if INDEX(Namevar, 'cassava')>0 then cat=22;
	else if INDEX(Namevar, 'carrot_dehydrated')>0 then cat=23; 
	else if INDEX(Namevar, 'tomatoes_sundried')>0 then cat=23;
	else if INDEX(Namevar, 'seaweed_dried')>0 then cat=23;
	else if INDEX(Namevar, 'peppers_dried')>0 then cat=23;
	else if INDEX(Namevar, 'hearts_of_palm_canned')>0 then cat=23;
	else if INDEX(Namevar, 'shallots_freezedried')>0 then cat=23;
	else if INDEX(Namevar, 'pickle')>0 then cat=23; 
	else if INDEX(Namevar, 'kale_unprepared_frozen')>0 then cat=23;
	else if INDEX(Namevar, 'okra_unprepared_frozen')>0 then cat=23; 
	else if INDEX(Namevar, 'radishes_dried')>0 then cat=23;
	else if INDEX(Namevar, 'edamame_prepared_frozen')>0 then cat=23; 
	else if INDEX(Namevar, 'edamame_unprepared_frozen')>0 then cat=23;
	else if INDEX(Namevar, 'carrots_unprepared_frozen')>0 then cat=23;
	else if INDEX(Namevar, 'turnips_unprepared_frozen')>0 then cat=23;
	else if INDEX(Namevar, 'peppers_canned')>0 then cat=23;
	else if INDEX(Namevar, 'asparagus_unprepared_frozen')>0 then cat=23;
	else if INDEX(Namevar, 'cauliflower_unprepared_frozen')>0 then cat=23;
	else if INDEX(Namevar, 'onions_unprepared_whole_frozen')>0 then cat=23;
	else if INDEX(Namevar, 'jam')>0 then cat=25;
	else if INDEX(Namevar, 'sugar')>0 then cat=24;
	else if INDEX(Namevar, 'honey')>0 then cat=25;
	else if INDEX(Namevar, 'nectar')>0 then cat=25; 
	else if INDEX(Namevar, 'marmalade')>0 then cat=25;
	else if INDEX(Namevar, 'puree')>0 then cat=25;
	else if INDEX(Namevar, 'salt')>0 then cat=27;
	else if INDEX(Namevar, 'spice')>0 then cat=27;
	else if INDEX(Namevar, 'parsley')>0 then cat=27;
	else if INDEX(Namevar, 'chives')>0 then cat=27;
	else if INDEX(Namevar, 'relish')>0 then cat=27;
	else if INDEX(Namevar, 'ginger')>0 then cat=27;
	else if INDEX(Namevar, 'garlic')>0 then cat=27;
	else if INDEX(Namevar, 'coffee')>0 then cat=28;
	else if INDEX(Namevar, 'decaffeinated')>0 then cat=28;
	else if INDEX(Namevar, 'cocoa')>0 then cat=28;
	else if INDEX(Namevar, 'soda')>0 then cat=29;
	else if INDEX(Namevar, 'soft_dri')>0 then cat=29;
	else if INDEX(Namevar, 'water')>0 then cat=29;
	else if INDEX(Namevar, 'beer')>0 then cat=32;
	else if INDEX(Namevar, 'wine')>0 then cat=31;
	else if INDEX(Namevar, 'red_table')>0 then cat=31;
	else if INDEX(Namevar, 'white_table')>0 then cat=31;
	else if INDEX(Namevar, 'cabernet')>0 then cat=31;
	else cat=30;
run;

proc sort data=capstone.food_data_cats out=food_data_cats2;
	by cat; 
run; 

proc means data=food_data_cats2 median; 
	output out=capstone.food_avgs(DROP=_TYPE_ _FREQ_)
		median = /autoname;
	by cat;
run; 

data capstone.food_data_mergeable;
	set capstone.food_avgs; 
	length sector $100;
	if cat=1 then sector='Rice';
	if cat=2 then sector='Other Cereals, Flour and Other Products';
	if cat=3 then sector='Bread';
	if cat=4 then sector='Other Bakery Products';
	if cat=5 then sector='Pasta Products';
	if cat=6 then sector='Beef and Veal';
	if cat=7 then sector='Pork';
	if cat=8 then sector='Lamb, Mutton and Goat';
	if cat=9 then sector='Poultry';
	if cat=10 then sector='Other Meats and Meat Preparations';
	if cat=11 then sector='Fresh, Chilled or Frozen Fish and Seafood';
	if cat=12 then sector='Preserved or Processed Fish and Seafood';
	if cat=13 then sector='Fresh Milk';
	if cat=14 then sector='Preserved Milk and Other Milk Products';
	if cat=15 then sector='Cheese';
	if cat=16 then sector='Eggs and Egg-Based Products';
	if cat=17 then sector='Butter and Margarine';
	if cat=18 then sector='Other Edible Oil and Fats';
	if cat=19 then sector='Fresh or Chilled Fruit';
	if cat=20 then sector='Frozen, Preserved or Processed Fruit and Fruit-bas';
	if cat=21 then sector='Fresh or Chilled Vegetables Other than Potatoes'; 
	if cat=22 then sector='Fresh or Chilled Potatoes';
	if cat=23 then sector='Frozen, Preserved or Processed Vegetables and Vegetable-Based Products';
	if cat=24 then sector='Sugar';
	if cat=25 then sector='Jams, Marmalades and Honey';
	if cat=26 then sector='Confectionery, Chocolate and Ice Cream';
	if cat=27 then sector='Food Products n.e.c.';
	if cat=28 then sector='Coffee, Tea and Cocoa';
	if cat=29 then sector='Mineral Waters, Soft Drinks, Fruit and Vegetable Juices';
	if cat=30 then sector='Spirits';
	if cat=31 then sector='Wine';
	if cat=32 then sector='Beer';
run; 

data capstone.health_outcomes REPLACE;
	INFILE datalines firstobs=3 dsd truncover;
	LENGTH Country $40 Year 5. Causes $30 Deaths_both 8.;
	INPUT Country Year Causes Deaths_both;
datalines;
,,"Number of deaths attributed to non-communicable diseases, by type of disease and sex"
Country,Year,Causes,Both sexes
Afghanistan,2015,Malignant neoplasms,19290
Afghanistan,2015,Diabetes mellitus,6523
Afghanistan,2015,Cardiovascular diseases,49050
Afghanistan,2015,Chronic obstructive pulmonary disease,6440
Afghanistan,2010,Malignant neoplasms,16199
Afghanistan,2010,Diabetes mellitus,4852
Afghanistan,2010,Cardiovascular diseases,43842
Afghanistan,2010,Chronic obstructive pulmonary disease,5706
Bolivia (Plurinational State of),2015,Malignant neoplasms,7731
Bolivia (Plurinational State of),2015,Diabetes mellitus,2765
Bolivia (Plurinational State of),2015,Cardiovascular diseases,16271
Bolivia (Plurinational State of),2015,Chronic obstructive pulmonary disease,3208
Bolivia (Plurinational State of),2010,Malignant neoplasms,6626
Bolivia (Plurinational State of),2010,Diabetes mellitus,2453
Bolivia (Plurinational State of),2010,Cardiovascular diseases,15376
Bolivia (Plurinational State of),2010,Chronic obstructive pulmonary disease,2996
Brazil,2015,Malignant neoplasms,227161
Brazil,2015,Diabetes mellitus,64841
Brazil,2015,Cardiovascular diseases,366625
Brazil,2015,Chronic obstructive pulmonary disease,84077
Brazil,2010,Malignant neoplasms,202059
Brazil,2010,Diabetes mellitus,62309
Brazil,2010,Cardiovascular diseases,356660
Brazil,2010,Chronic obstructive pulmonary disease,78286
India,2015,Malignant neoplasms,795168
India,2015,Diabetes mellitus,296010
India,2015,Cardiovascular diseases,2516080
India,2015,Chronic obstructive pulmonary disease,984587
India,2010,Malignant neoplasms,683753
India,2010,Diabetes mellitus,229362
India,2010,Cardiovascular diseases,2207404
India,2010,Chronic obstructive pulmonary disease,921860
Kenya,2015,Malignant neoplasms,25872
Kenya,2015,Diabetes mellitus,2123
Kenya,2015,Cardiovascular diseases,19934
Kenya,2015,Chronic obstructive pulmonary disease,3222
Kenya,2010,Malignant neoplasms,21465
Kenya,2010,Diabetes mellitus,1776
Kenya,2010,Cardiovascular diseases,17120
Kenya,2010,Chronic obstructive pulmonary disease,2857
Viet Nam,2015,Malignant neoplasms,99589
Viet Nam,2015,Diabetes mellitus,19960
Viet Nam,2015,Cardiovascular diseases,168709
Viet Nam,2015,Chronic obstructive pulmonary disease,29951
Viet Nam,2010,Malignant neoplasms,87122
Viet Nam,2010,Diabetes mellitus,16680
Viet Nam,2010,Cardiovascular diseases,155933
Viet Nam,2010,Chronic obstructive pulmonary disease,27731
;
run;

data capstone.health_outcomes(Drop=Year) replace; 
	set capstone.health_outcomes; 
	where Year=2010;
	if Country="Viet Nam" then Country="Vietnam";
	if Country="Kyrgyzstan" then Country="Kyrgyz Republic";
	if Country="Lao People's Democratic Republic" then Country="Lao PDR";
	if Country="Côte d'Ivoire" then Country="Cote d'Ivoire";
	if Country="Congo" then Country="Congo, Rep.";
	if Country="Democratic Republic of the Congo" then Country="Congo, Dem. Rep.";
	if Country="United Republic of Tanzania" then Country="Tanzania";
	if Country="Bolivia (Plurinational State of)" then Country="Bolivia";
	if Country="Egypt" then Country="Egypt, Arab Rep.";
	if Country="Gambia" then Country="Gambia, The";
	if Country="Republic of North Macedonia" then Country="Macedonia, FYR";
	if Country="Republic of Moldova" then Country="Moldova";
	if Country="Eswatini" then Country="Swaziland";
	if Country="Timor-Leste" then Country="Timor Leste";
	if Country="Yemen" then Country="Yemen, Rep.";
run;

proc sort data=capstone.health_outcomes out=capstone.health_outcomes;
	by Country;
run;

proc transpose data=capstone.health_outcomes out=capstone.health_outcomes (DROP=_NAME_);
	ID Causes;
	BY Country;
run;

proc sort data=capstone.combined_consump_data out=combined_consump_data2; 
	by sector; 
run; 

proc sort data=capstone.food_data_mergeable out=food_data_mergeable2; 
	by sector; 
run;

data capstone.consumpandfood_merged; 
	merge combined_consump_data2(in=a)
		  food_data_mergeable2(in=b); 
	by sector;
	if a;
run;

proc sort data=capstone.health_outcomes out=capstone.health_outcomes;
	by Country;
run;

proc sort data=capstone.consumpandfood_merged out=capstone.consumpandfood_merged2;
	by Country;
run;

data capstone.consumpfoodhealth; 
	merge capstone.consumpandfood_merged2(in=a)
		  capstone.health_outcomes(in=b); 
	by Country;
	if a;
run;

/*Final Merge of population onto consumpfoodhealth */

data capstone.pop_by_country REPLACE;
	INFILE datalines firstobs=2 dsd truncover;
		LENGTH Country $20;
	INPUT Country Country_Code Year_1960-Year_2016;
datalines;
Country,Country_Code,Year_1960,Year_1961,Year_1962,Year_1963,Year_1964,Year_1965,Year_1966,Year_1967,Year_1968,Year_1969,Year_1970,Year_1971,Year_1972,Year_1973,Year_1974,Year_1975,Year_1976,Year_1977,Year_1978,Year_1979,Year_1980,Year_1981,Year_1982,Year_1983,Year_1984,Year_1985,Year_1986,Year_1987,Year_1988,Year_1989,Year_1990,Year_1991,Year_1992,Year_1993,Year_1994,Year_1995,Year_1996,Year_1997,Year_1998,Year_1999,Year_2000,Year_2001,Year_2002,Year_2003,Year_2004,Year_2005,Year_2006,Year_2007,Year_2008,Year_2009,Year_2010,Year_2011,Year_2012,Year_2013,Year_2014,Year_2015,Year_2016
Afghanistan,AFG,8996351,9166764,9345868,9533954,9731361,9938414,10152331,10372630,10604346,10854428,11126123,11417825,11721940,12027822,12321541,12590286,12840299,13067538,13237734,13306695,13248370,13053954,12749645,12389269,12047115,11783050,11601041,11502761,11540888,11777609,12249114,12993657,13981231,15095099,16172719,17099541,17822884,18381605,18863999,19403676,20093756,20966463,21979923,23064851,24118979,25070798,25893450,26616792,27294031,28004331,28803167,29708599,30696958,31731688,32758020,33736494,34656032
Bolivia,BOL,3693449,3764813,3838097,3913395,3990857,4070590,4152668,4237125,4324064,4413590,4505778,4600591,4698083,4798509,4902168,5009257,5119833,5233677,5350322,5469123,5589575,5711599,5835182,5959960,6085496,6211550,6337893,6464732,6592787,6723046,6856244,6992521,7131707,7273825,7418861,7566714,7717443,7870855,8026254,8182712,8339512,8496375,8653345,8810420,8967741,9125409,9283334,9441444,9599855,9758748,9918242,10078343,10239004,10400264,10562159,10724705,10887882
Brazil,BRA,72207554,74351763,76573248,78854019,81168654,83498020,85837799,88191378,90557064,92935072,95326793,97728961,100143598,102584278,105069367,107612100,110213082,112867867,115577669,118342626,121159761,124030908,126947365,129882321,132800684,135676281,138499464,141273488,144001542,146691981,149352145,151976577,154564278,157132682,159705123,162296612,164913306,167545164,170170640,172759243,175287587,177750670,180151021,182482149,184738458,186917361,189012412,191026637,192979029,194895996,196796269,198686688,200560983,202408632,204213133,205962108,207652865
India,IND,449480608,458494963,467852537,477527970,487484535,497702365,508161935,518889779,529967317,541505076,553578513,566224812,579411513,593058926,607050255,621301720,635771734,650485030,665502284,680915804,696783517,713118032,729868013,746949067,764245202,781666671,799181436,816792741,834489322,852270034,870133480,888054875,906021106,924057817,942204249,960482795,978893217,997405318,1015974042,1034539214,1053050912,1071477855,1089807112,1108027848,1126135777,1144118674,1161977719,1179681239,1197146906,1214270132,1230980691,1247236029,1263065852,1278562207,1293859294,1309053980,1324171354
Kenya,KEN,8105440,8361441,8628972,8908422,9200157,9504703,9822499,10154484,10502245,10867716,11252492,11657514,12083188,12529852,12997595,13486629,13996704,14528293,15082994,15662852,16268990,16901677,17559430,18239404,18937738,19651225,20378626,21119318,21871442,22633022,23402507,24179598,24963953,25754114,26548486,27346456,28147734,28954114,29769803,30600397,31450483,32321482,33214009,34130852,35074931,36048288,37052050,38085909,39148416,40237204,41350152,42486839,43646629,44826849,46024250,47236259,48461567
Vietnam,VNM,34743000,35428000,36123000,36836000,37574000,38341000,39142000,39980000,40856000,41773000,42729000,43725000,44758000,45825000,46918000,48030000,49158000,50295000,51436000,52574000,53700000,54722000,55687000,56655000,57692000,58868000,60249000,61750000,63263000,64774000,66016700,67242400,68450100,69644500,70824500,71995500,73156700,74306900,75456300,76596700,77630900,78620500,79537700,80467400,81436400,82392100,83311200,84218500,85118700,86025000,86932500,87860300,88809200,89759500,90728900,91713300,92701100
;
run;

data capstone.pop_by_country(rename=(Year_2010=Population)) replace; 
	set capstone.pop_by_country; 
	Keep Country Year_2010; 
	if Country="Timor-Leste" then Country="Timor Leste";
	if Country="St. Lucia" then Country="Saint Lucia";
run;

proc sort data=capstone.pop_by_country out=capstone.pop_by_country;
	by Country; 
run;

proc sort data=capstone.consumpfoodhealth out=capstone.consumpfoodhealth;
	by Country; 
run;

data capstone.consumpfoodhealth; 
	merge capstone.consumpfoodhealth(in=a)
		  capstone.pop_by_country(in=b); 
	by Country;
	if a;
run;

data capstone.consumpfoodhealth replace;
	set capstone.consumpfoodhealth;
	percapita_all=(all*1000000)/population;
	percapita_neoplasms=malignant_neoplasms/population; 
	percapita_diabetes=Diabetes_mellitus/population;
	percapita_cardio=Cardiovascular_diseases/population;
	percapita_pulmonary=Chronic_obstructive_pulmonary/population;
run;