clear
cap log close
cd "C:\Users\lcwalk3r\Box\Econ 388\Data Exercise 3"
log using dataexercise3.txt, text replace

* Year 2001 is loaded so that growth for 2000 can be calculated
local first 1970
local last  2000
local end = `last' + 1

local techs elecprod telephone vehicle_car ag_tractor tv // technologies


*------------------------------------------------------------------------------
* Part 1: CHAT technology data
*------------------------------------------------------------------------------
use country_name year `techs' using "chat.dta" if inrange(year, `first', `end'), clear
rename country_name country

* Rename CHAT countries to match PWT names
replace country = "Bosnia and Herzegovina"     if country == "Bosnia-Herzegovina"
replace country = "Myanmar"                    if country == "Burma"
replace country = "D.R. of the Congo"          if country == "Democratic Republic of the Congo"
replace country = "China, Hong Kong SAR"       if country == "Hong Kong"
replace country = "Côte d'Ivoire"              if country == "Ivory Coast"
replace country = "Lao People's DR"            if country == "Laos"
replace country = "North Macedonia"            if country == "Macedonia"
replace country = "Republic of Moldova"        if country == "Moldova"
replace country = "Congo"                      if country == "Republic of the Congo"
replace country = "Russian Federation"         if country == "Russia"
replace country = "Slovakia"                   if country == "Slovak Republic"
replace country = "Republic of Korea"          if country == "South Korea"
replace country = "Eswatini"                   if country == "Swaziland"
replace country = "Syrian Arab Republic"       if country == "Syria"
replace country = "U.R. of Tanzania: Mainland" if country == "Tanzania"
replace country = "Venezuela"                  if country == "Venezuala"
replace country = "Viet Nam"                   if country == "Vietnam"

tempfile chat
save `chat'


*------------------------------------------------------------------------------
* Part 2: Penn World Table
*------------------------------------------------------------------------------
use countrycode country year rgdpna pop hc csh_i csh_g csh_x csh_m ///
    using "pwt1001.dta" if inrange(year, `first', `end'), clear
replace country = regexr(country, " \(.*\)", "")

gen gdppc = rgdpna / pop        // GDP per capita
gen developed = inlist(country, "France", "Germany", "Italy", "Japan", ///
                       "United Kingdom", "United States")

					   
*------------------------------------------------------------------------------
* Part 3: Merge
*------------------------------------------------------------------------------
merge 1:1 country year using `chat'
drop if _merge == 2
drop _merge


*------------------------------------------------------------------------------
* Part 4: Growth rates (percent)
*------------------------------------------------------------------------------
encode country, gen(country_id)
xtset country_id year

gen g_gdppc = (F.gdppc / gdppc - 1) * 100

foreach v of local techs {
    gen pc_`v' = `v' / pop
    gen g_`v'  = (F.pc_`v' / pc_`v' - 1) * 100
}

keep if inrange(year, `first', `last')

summarize g_*

save "panel_clean.dta", replace


*------------------------------------------------------------------------------
* Part 5: Developed vs. non-developed (population-weighted)
*------------------------------------------------------------------------------
preserve
    collapse (mean) g_* [aweight = pop], by(developed)
    list
restore

preserve
    collapse (mean) g_gdppc [aweight = pop], by(developed year)
    twoway (line g_gdppc year if developed == 1) ///
           (line g_gdppc year if developed == 0), ///
           legend(order(1 "Developed" 2 "Non-developed")) ///
           ytitle("GDP per capita growth (%)")
    graph export "fig_gdp_growth.pdf", replace
restore


*------------------------------------------------------------------------------
* Part 6: Regression
*------------------------------------------------------------------------------
summarize g_* hc csh_i csh_g

reg g_gdppc g_elecprod g_telephone g_vehicle_car g_ag_tractor g_tv ///
    hc csh_i csh_g i.year i.country_id, vce(cluster country_id)
	

clear
cap log close