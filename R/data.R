#' Data sets associated with Statistics for Ecologists
#'
#' This package contains data sets accompanying the book,
#' Statistics for ecologists.
#' @docType _PACKAGE
#' @name Data4Ecologists
NULL

#' @title CovidMN
#' @description Data on covid 19 testing and results from Minnesota, downloaded on January 15, 2021.
#' @format A data frame with 315 rows and 17 variables:
#' \describe{
#'   \item{\code{date}}{character Date on which data was collected by The COVID Tracking Project.}
#'   \item{\code{death}}{integer Total fatalities with confirmed OR probable COVID-19 case diagnosis}
#'   \item{\code{deathConfirmed}}{integer Total fatalities with confirmed COVID-19 case diagnosis}
#'   \item{\code{deathProbable}}{integer Total fatalities with probable COVID-19 case diagnosis }
#'   \item{\code{hospitalizedCumulative}}{integer Total number of individuals who have ever been hospitalized under advanced ventilation with COVID-19. }
#'   \item{\code{hospitalizedCurrently}}{integer Individuals who are currently hospitalized with COVID-19}
#'   \item{\code{inIcuCumulative}}{integer Total number of individuals who have ever been hospitalized in the Intensive Care Unit with COVID-19.}
#'   \item{\code{inIcuCurrently}}{integer Individuals who are currently hospitalized in the Intensive Care Unit with COVID-19.}
#'   \item{\code{negative}}{integer Total number of unique people with a completed PCR test that returns negative. }
#'   \item{\code{negativeTestsViral}}{integer Total number of completed PCR tests (or specimens tested) that return negative as reported by the state or territory. }
#'   \item{\code{positive}}{integer Total number of confirmed plus probable cases of COVID-19 reported by the state}
#'   \item{\code{positiveCasesViral}}{integer Total number of unique people with a positive PCR or other approved nucleic acid amplification test (NAAT), as reported by the state or territory. }
#'   \item{\code{positiveIncrease}}{integer The daily increase in API field positive, which measures Cases (confirmed plus probable) calculated based on the previous day’s value.}
#'   \item{\code{recovered}}{integer Total number of people that are identified as recovered from COVID-19.}
#'   \item{\code{totalTestEncountersViral}}{integer Total number of people tested per day via PCR testing as reported by the state or territory.}
#'   \item{\code{totalTestResults}}{integer at best an estimate of US viral (PCR) testing}
#'   \item{\code{totalTestsAntigen}}{integer Total number of completed antigen tests, as reported by the state or territory.}
#'}
#' @source \url{https://covidtracking.com/about-data/data-definitions}
"CovidMN"

#' @title meadowPlots
#' @description A simulated dataset created for teaching regression modeling concepts, specifically categorical variable coding, interactions, and comparing polynomials with natural cubic splines.
#' @format A data frame with 120 rows and 5 variables:
#' \describe{
#'   \item{richness}{Plant species count per plot (numeric, ranging from 4 to 38).}
#'   \item{elevation_m}{Elevation of the monitoring plot in meters (numeric, 1200--2400).}
#'   \item{moisture_idx}{Centered soil moisture index (numeric, -2 to 2).}
#'   \item{habitat}{Habitat type (factor with 3 levels: \code{"Alpine"}, \code{"Meadow"}, \code{"Shrubland"}).}
#'   \item{transect_id}{Numeric identifier for the sampling elevation band (integer, 1 to 4).}
#' }
#'
#' @details
#' This dataset was simulated to support a peer-review exam exercise covering:
#' \itemize{
#'   \item Treating discrete numeric identifiers (\code{transect_id}) as factors rather than continuous linear predictors.
#'   \item Interpreting main effects and reference (treatment) coding in the presence of a \code{habitat * moisture_idx} interaction.
#'   \item Comparing raw vs. orthogonal polynomials and natural cubic splines (\code{\link[splines]{ns}}) for nonlinear effects of elevation.
#' }
#'
#' The true data-generating process includes a non-monotonic transect effect,
#' differing soil moisture slopes across habitats (positive in \code{Alpine},
#' near zero in \code{Meadow}, negative in \code{Shrubland}), and a smooth
#' unimodal elevation curve peaking near 1750 m.
#'
#' @source Simulated data generated for the \emph{Statistics for Ecologists} course exercises.
#'
#' @examples
#' data(meadowPlots)
#' head(meadowPlots)
#'
#' # Explore the habitat by moisture interaction
#' plot(richness ~ moisture_idx, col = habitat, data = meadowPlots,
#'      pch = 16, xlab = "Soil Moisture Index", ylab = "Species Richness")
#' legend("topleft", legend = levels(meadowPlots$habitat),
#'        col = 1:3, pch = 16, bty = "n")
"meadowPlots"


#' @title treefrogPhoto
#' @description  Data from a randomized complete block mesocosm experiment investigating how
#' larval photoperiod regimes (day length) influence metamorphic traits,
#' post-metamorphic growth, and thermal tolerance in gray treefrogs. Eighteen
#' outdoor larval mesocosms were arranged across three spatial blocks, with two
#' replicate mesocosms assigned to each of three photoperiod treatments
#' (\code{Early}, \code{Average}, or \code{Late}).
#'
#' @format A data frame (tibble) with 183 rows and 14 variables:
#' \describe{
#'   \item{meso}{Factor or integer. Larval mesocosm number (1--18).}
#'   \item{ind}{Integer. Individual treefrog ID within a mesocosm.}
#'   \item{photo}{Factor or character. Photoperiod treatment (\code{Early}, \code{Average}, or \code{Late}).}
#'   \item{block}{Factor or character. Larval spatial block ID (\code{A}, \code{B}, or \code{C}).}
#'   \item{shelf}{Factor or character. Shelf ID where juveniles were housed (\code{T} = top, \code{B} = bottom).}
#'   \item{age.meta}{Numeric. Age at which the individual completed metamorphosis, in days.}
#'   \item{mass.meta}{Numeric. Mass at which the individual completed metamorphosis, in grams.}
#'   \item{growth.15}{Numeric. Growth rate of the juvenile over 15 days post-metamorphosis, in grams/day.}
#'   \item{trial.order}{Numeric/factor. Order of the CTmin and CTmax trials (1 = CTmax first, 2 = CTmin first).}
#'   \item{ctmin}{Numeric. Critical thermal minimum of the juvenile, in degrees Celsius.}
#'   \item{min.mass}{Numeric. Mass of the juvenile on the day of the CTmin trial, in grams.}
#'   \item{ctmax}{Numeric. Critical thermal maximum of the juvenile, in degrees Celsius.}
#'   \item{max.mass}{Numeric. Mass of the juvenile on the day of the CTmax trial, in grams.}
#'   \item{final.growth}{Numeric. Growth rate during the entire post-metamorphic period, in grams/day.}
#' }
#'
#' @details
#'  All 183 observations are complete for
#' \code{meso}, \code{ind}, \code{photo}, \code{block}, \code{shelf},
#' \code{age.meta}, and \code{mass.meta}. Post-metamorphic growth and thermal
#' tolerance variables (\code{growth.15}, \code{trial.order}, \code{ctmin},
#' \code{min.mass}, \code{ctmax}, \code{max.mass}, and \code{final.growth})
#' contain missing values because not all metamorphs were included in the
#' juvenile trials.
#'
#' @source
#' Data archived on Dryad:
#' (\url{https://datadryad.org/dataset/doi:10.5061/dryad.ffbg79d2n}) .This dataset corresponds to the \code{Data} sheet of
#' \code{2023_Photo-Gray_Amphibian.xlsx}.
#'
#' @references Neptune, T. C., Koester, D. C., & Benard, M. F. (2025). Freeze‐tolerant frogs accumulate cryoprotectants using photoperiod: A potential ecological trap. Journal of Animal Ecology, 94(11), 2255-2266.
#'
#' @examples
#' data(treefrogPhoto)
#' str(treefrogPhoto)
#'
#' if (requireNamespace("lme4", quietly = TRUE)) {
#'   library(lme4)
#'   # Random-intercept model accounting for mesocosm grouping
#'   m <- lmer(mass.meta ~ photo + age.meta + block + (1 | meso),
#'             data = treefrogPhoto)
#'   summary(m)
#' }
"treefrogPhoto"

#' @title copepod
#' @description Simulated data set containing measurements of copepod oxygen consumption rates at different ambient water temperatures
#' @format A data frame with 120 rows and 2 variables:
#' \describe{
#'   \item{\code{Temp}}{double Ambient water temperature (C), ranging from 5C to 30C.}
#'   \item{\code{Oxygen}}{double Mass-specific oxygen consumption rate (\eqn{\mu g} \eqn{O_2} / mg / hour).}
#'}
#' @source Data were simulated to represent an often observed non-linear relationship between temperature and metabolic rates.
"copepod"

#' @title WolfPathogen
#' @description Pathogen and parasite exposure data collected on gray wolves by Brandell et al. (2021).
#' @format A data frame with 1986 rows and 23 variables:
#' \describe{
#'   \item{\code{pop}}{character Wolf population/study area abbreviation. Alaska Peninsula (AK PEN), Denali National Park (DENALI), central-eastern Alaska (INT AK), Yukon-Charley National Preserve (YUCH), Ellesmere Island (ELLESMERE), North Slave Northwest Territories (N NWT), South Slave Northwest Territories (SS NWT), British Columbia (BC), southeastern Alaska (SE AK), Banff & Jasper National Parks (BAN JAS), Montana (MT), Yellowstone National Park (YNP), Grand Teton National Park (GTNP), Mexican wolves (MEXICAN), Ontario (ONT), Superior National Forest (SNF), and the Upper Peninsula of Michigan (MI).}
#'   \item{\code{year}}{integer Biological year, birth month = first month. April = British Columbia/Banff/Jasper National Parks and south, May = SE Alaska and north).}
#'   \item{\code{age.cat}}{character Estimate of wolf age class. P = Pup (<1 year old), S = subadult (1-2 years old), and A = adult (great than or equal to 3 years old).}
#'   \item{\code{sex}}{character F = Female, M = Male}
#'   \item{\code{color}}{character B = black, G = gray}
#'   \item{\code{lat}}{double latitude of study area centroid}
#'   \item{\code{long}}{double longitude of study area centroid}
#'   \item{\code{habitat}}{double index of habitat quality}
#'   \item{\code{human}}{double Number of people per 1000-km2}
#'   \item{\code{pop.density}}{double Mean estimate of the number of wolves per 1000-km2 in each study area}
#'   \item{\code{pack.size}}{double Mean annual pack size in each study area}
#'   \item{\code{standard.habitat}}{double standardized habitat}
#'   \item{\code{standard.human}}{double standardized human density}
#'   \item{\code{standard.pop}}{double standardized wolf population density}
#'   \item{\code{standard.packsize}}{double standardized packsize}
#'   \item{\code{standard.latitude}}{double standardized latitude}
#'   \item{\code{standard.longitude}}{double standardized longitude}
#'   \item{\code{cav.binary}}{integer Presence of canine adenovirus (coded as a 1, 0 otherwise)}
#'   \item{\code{cdv.binary}}{integer Presence of canine distemper virus (coded as a 1, 0 otherwise)}
#'   \item{\code{cpv.binary}}{integer Presence of canine parvovirus-2 (coded as a 1, 0 otherwise)}
#'   \item{\code{chv.binary}}{integer Presence of canine herpesvirus (coded as a 1, 0 otherwise)}
#'   \item{\code{neo.binary}}{integer Presence of Neospora caninum (coded as a 1, 0 otherwise)}
#'   \item{\code{toxo.binary}}{integer Presence of Toxoplasma gondii (coded as a 1, 0 otherwise)}
#'}
#' @source  Data were downloaded from the following dryad data repository:
#'
#' Brandell, Ellen E (2021). Serological dataset and R code for: Patterns and processes of pathogen exposure in gray wolves across North America [Dataset]. Dryad. https://doi.org/10.5061/dryad.5hqbzkh51.
#'
#' The data were analyzed in the following paper:
#'
#' Brandell, Ellen E. et al. (2021), Patterns and processes of pathogen exposure in gray wolves across North America, Scientific Reports, Journal-article, https://doi.org/10.1038/s41598-021-81192-w.
"WolfPathogen"


#' @title fishmorph
#' @description Morphometric measurements of prickleback fishes contributed by RC Hoover and Dr. Kassandra Ford
#' @format A data frame with 45 rows and 13 variables:
#' \describe{
#'   \item{\code{Specimen}}{character Specimen ID}
#'   \item{\code{Species}}{character Species of fish}
#'   \item{\code{Diet_sp}}{character Diet = C (carnivore), H (herbivore), or O (omnivore)}
#'   \item{\code{TL}}{integer Total Length (in mm)}
#'   \item{\code{skull_length}}{double Skull length (in mm)}
#'   \item{\code{lj_length}}{double Lower jaw length (in mm)}
#'   \item{\code{lj_closing}}{double Lower jaw length when closed (in mm)}
#'   \item{\code{lj_opening}}{double Lower jaw length when open (in mm)}
#'   \item{\code{jaw_width}}{double Jaw width (in mm)}
#'   \item{\code{premaxilla_height}}{double Height of premaxilla  (in mm)}
#'   \item{\code{premaxilla_length}}{double Length of premaxilla (in mm)}
#'   \item{\code{maxilla_length}}{double Length of maxilla  (in mm)}
#'   \item{\code{UJ_length}}{double Upper jaw length (in mm)}
#'}
#' @source These data were contributed by [Richard Hoover](https://www.bellmuseum.umn.edu/grad-awards/2024-graduate-award-and-fellowship-recipients/richard-rc-hoover/) and [Dr. Kassandra Ford](https://www.kassandraford.com/)
"fishmorph"

#' @title PolikSST
#' @description  Sea-surface temperature (SST) data reconstructed using two different molecular signatures
#' @format A data frame with 139 rows and 8 variables:
#' \describe{
#'   \item{\code{Site}}{integer Location where the core was taken during Leg 160 of the Ocean Drilling Program}
#'   \item{\code{Sapropel}}{character Three sapropels sampled: S3 (81 ka), S5 (124 ka), and i-282 (2.943 Ma)}
#'   \item{\code{mbsf}}{double Meters below seafloor, i.e. the depth of the sample}
#'   \item{\code{d15N.TN}}{double The nitrogen isotopic value of the bulk sediment, in permil}
#'   \item{\code{TEX86.SST}}{double SST reconsctructed using the TEX86 method, in degrees C}
#'   \item{\code{Uk37.SST}}{double SST reconsctructed using the Uk37 method, in degrees C}
#'   \item{\code{Temp.Anomaly}}{double The difference between TEX86 and Uk37 SST reconstructions}
#'   \item{\code{Sediment}}{character Whether the sample comes from inside the sapropel or from the surrounding, carbon-poor marl sediment}
#'}
#' @source These data come from the following publication:
#'
#' Polik, C. A., Elling, F. J., and Pearson, A. (2018). Impacts of paleoecology on the TEX86 sea surface temperature proxy in the Pliocene‐Pleistocene Mediterranean Sea. Paleoceanography and Paleoclimatology, 33(12), 1472-1489.
#'
"PolikSST"


#' @title Swallowtail
#' @description  Swallowtail butterfly wing and tail measurements
#' @format A data frame with 194 rows and 5 variables:
#' \describe{
#'   \item{\code{Species}}{character Subspecies of Swallowtail}
#'   \item{\code{Sex}}{character Sex of the individual}
#'   \item{\code{Forewing_area}}{double  area (cm$^2$) associated with the individual's forewing}
#'   \item{\code{Hindwing_area}}{double area (cm$^2$) associated with the individual's hindwing}
#'   \item{\code{Tail_length}}{double length (cm) associated with the individual's tail length}
#'}
#' @source Data downloaded from:
#'
#' Nudds, Robert; Koutrouditsou, Lydia (2022). Swallowtail butterfly wing and tail measurements [Dataset]. Dryad. https://doi.org/10.5061/dryad.ffbg79ctn
#'
#' These data come from the following paper:
#'
#' Koutrouditsou, L. K., & Nudds, R. L. (2021). No evidence of sexual dimorphism in the tails of the swallowtail butterflies Papilio machaon gorganus and P. m. britannicus. Ecology and Evolution, 11(9), 4744-4749.
#'
"Swallowtail"


#' @title SoilChem
#' @description Estimates of phosphorus concentration in the sediment measured in two different ways.
#' @format A data frame with 69 rows and 4 variables:
#' \describe{
#'   \item{\code{SampleID}}{character Sample Identifier}
#'   \item{\code{Type}}{character Type of sediment/erosional source}
#'   \item{\code{P}}{double Sediment phosphorus concentration, in milligrams per kilogram of sieved fine sediment}
#'   \item{\code{SRP}}{double Water extractable soluble reactive phosphorus concentration, in milligrams per kilogram of sieved fine sediment}
#'}
#' @source These data are an edited subset of the data in this [data repository](https://conservancy.umn.edu/items/1dab3397-c604-4f4b-a9c0-93487d50d43d) (see Barker et al. 2019).
#' Cases with missing values for either phosphorus measurement have been dropped, and the
#' varaibles have been renamed so that they can be read into R.
#'
#' Types:
#'
#' - Ag = Agricultural Topsoil
#' - Bl = Bluff
#' - CH = Channel Substrate (channel bed material)
#' - PB = Point Bar
#' - RV = Ravine
#' - SB = Streambank
#' - SS = Suspended Sediment
#'
#' **Reference**
#'
#' Baker, Anna; Finlay, Jacques; Gran, Karen; Rorer, Michelle; Belo, Tessa; Atkins, Walter; Muramoto-Mathieu, Megumi; Yetter, Kara; Katherine, Kemmitt. (2019). Le Sueur River Basin Sediment Characterization - chemical and physical properties of sediments collected 2015-2018. Retrieved from the Data Repository for the University of Minnesota (DRUM), https://doi.org/10.13020/zbm3-9d68.
"SoilChem"




#' @title trombone
#' @description Comparison of 5 experimental practice conditions for 30 trombonists from 3 colleges. Pre-test and post-test scores.
#' @format A data frame with 30 rows and 3 variables:
#' \describe{
#'   \item{\code{Condition}}{integer 1=All Physical Practice  (PP), 2=All mental practice  (MP), 3=Combination of physical and mental (CP), 4=Mental Practice with simulated slide movement (MPS), 5= No Practice Control  (NP)}
#'   \item{\code{Pre.Practice}}{integer Pre-practice test score}
#'   \item{\code{Post.Practice}}{integer Post-practice test score}
#'}
#' @source S.L. Ross(1985). "The Effectiveness of Mental Practice in Improving the Performance of College Trombonists," Journal of Research in Music Education, Vol.33, 4, pp.221-230. \url{http://users.stat.ufl.edu/~winner/datasets.html}
"trombone"


#' @title RIKZdat
#' @description Marine benthic data from nine inter-tidal areas along the Dutch coast. The data were collected by the Dutch institute RIKZ in the summer of 2002. In each inter-tidal area (denoted by ‘beach’), five samples were taken, and the macro-fauna and abiotic variables were measured.
#' @format A data frame with 45 rows and 6 variables:
#' \describe{
#'   \item{\code{week}}{integer  week of sampling (1 through 4)}
#'   \item{\code{exposure}}{integer index of exposure determined by the surf, slope, grain size, and depth of anearobic layer}
#'   \item{\code{NAP}}{double height of sampling station compared to mean tidal level}
#'   \item{\code{humus}}{double fraction of organic material.}
#'   \item{\code{Beach}}{integer unique identifier for each beach that was sampled}
#'   \item{\code{Richness}}{integer  species richness (number of species observed)}
#'}
#' @source Zuur, A., Ieno, E.N. and Smith, G.M., 2007. Analyzing ecological data. Springer Science & Business Media.
"RIKZdat"


#' @title longnosedace
#' @description Abundance data of longnose dace (*Rhinichthys cataractae*) and in-stream variables collected from the Maryland Biological Stream Survey.
#' @format A data frame with 68 rows and 8 variables:
#' \describe{
#'   \item{\code{stream}}{character name of surveyed stream}
#'   \item{\code{longnosedace}}{integer number of longnose dace (*Rhinichthys cataractae*) in each 75-meter surveyed stream section}
#'   \item{\code{acreage}}{integer acreage drained by the stream}
#'   \item{\code{do2}}{double dissolved oxygen (mg/liter)}
#'   \item{\code{maxdepth}}{integer maximum depth of the 75-meter surveyed section (cm)}
#'   \item{\code{no3}}{double nitrate concentration (mg/liter)}
#'   \item{\code{so4}}{double sulfate concentration (mg/liter)}
#'   \item{\code{temp}}{double water temperature on the data the stream was surveyed (degrees C).}
#'}
#' @source Maryland Biological Stream Survey. Downloaded from \url{http://www.biostathandbook.com/multipleregression.html}
"longnosedace"

#' @title clutch
#' @description Data set containing Mallard (*Anas platyhynchos*) clutch sizes in two types of nest structures and cropland area within a 3.2-km radius circular buffer
#'  of each structure in the landscape in western Minnesota during 1997–1999.
#' @format A data frame with 139 rows and 9 variables:
#' \describe{
#'   \item{\code{year}}{integer year of observation}
#'   \item{\code{strtno}}{integer unique identifier associated with each nesting structure}
#'   \item{\code{pairs}}{double estimated number of Mallard pairs with access to the structure}
#'   \item{\code{agr_area}}{double cropland area within a 32.2 km^2 cirucular buffur of the nest}
#'   \item{\code{DEPLY}}{integer structure type (equal to 1 for single-cylinder structures and 2 for double-cylinder structures)}
#'   \item{\code{CYLDR}}{integer cylinder number (1 or 2 for double-cylinder structures)}
#'   \item{\code{CLUTCH}}{integer clutch size}
#'   \item{\code{prcnt_area}}{double percent of the 32.2 km^2 cirucular buffur associated with crops}
#'   \item{\code{date}}{integer Julian date (number of days since January 1 of the current year)}
#'}
#' @source Zicus, M. C., Fieberg, J., & Rave, D. P. (2003). Does mallard clutch size vary with landscape composition: a different view. The Wilson Journal of Ornithology, 115(4), 409-413.
"clutch"

#' @title partialr
#' @description Simulated data set used to demonstrate added-variable and component + residual plots
#' @format A data frame with 100 rows and 4 variables:
#' \describe{
#'   \item{\code{x1}}{predictor simulated using `x1 = runif(100, -5, 5)`}
#'   \item{\code{x2}}{predictor simulated using `x2 = 0.5*x1 + rnorm(100, 0, 2)`}
#'   \item{\code{x3}}{predictor simulated using `x3= rnorm(100, 0, 3)`}
#'   \item{\code{x4}}{predictor simulated using `x4 = x1*0.7 + rnorm(100, 0, 4)`}
#'   \item{\code{y}}{response variable simulated using `y =  x1*1.5 - 1.2*x2 + 0.5*x3 -0.8*x3^2 + rnorm(100, 0, 5)`}
#'}
#' @source Data were simulated so that y has a linear relationship with x1, a quadratic relationship with x2, and a spurious relationship
#' with x3 (due to its correlation with x1).
"partialr"

#' @title Kelp
#' @description Data from a study of the effect of various environmental factors (wave orbital displacement, wave breaking depth,
#' wind velocity, and mean tidal height) on the shallow (upper) distributional limit of the subtidal kelp *Macrocystis pyrifera*.
#' @format A data frame with 38 rows and 5 variables:
#' \describe{
#'   \item{\code{Resposne}}{double shallow (upper) distributional limit of the subtidal kelp *Macrocystis pyrifera*}
#'   \item{\code{OD}}{double wave orbital displacement (in meters)}
#'   \item{\code{BD}}{double wave breaking depth (in meters)}
#'   \item{\code{LTD}}{double average tidal height (in meters)}
#'   \item{\code{W}}{double wind velocity (in meters/s)}
#'}
#' @source Graham, M. H. (2003). Confronting multicollinearity in ecological multiple regression. Ecology, 84(11), 2809-2815. \url{https://esapubs.org/archive/ecol/E084/073/suppl-1.htm}
"Kelp"

#' @title slugs
#' @description Number of slugs found beneath 40 tiles in each of two permanent grasslands.
#' @format A data frame with 80 rows and 2 variables:
#' \describe{
#'   \item{\code{slugs}}{integer count of the number of slugs under a tile}
#'   \item{\code{field}}{character unique indicator for each grassland field (Nursery or Rookery)}
#'}
#' @source Crawley, M. J. (2012). The R book. John Wiley & Sons.\url{http://www.bio.ic.ac.uk/research/mjcraw/statcomp/data/slugsurvey.txt}
"slugs"


#' @title beargrowth
#' @description Size and weigth measurements for 390 black bears monitored in Minnesota by the MN Department of Natural Resources.
#' @format A data frame with 835 rows and 4 variables:
#' \describe{
#'   \item{\code{sex}}{character sex of the individual}
#'   \item{\code{age}}{integer age of the individual in years}
#'   \item{\code{wtkg}}{double weight in kilograms}
#'}
#' #@source
"beargrowth"


#' @title elephant move
#' @description Movement data from 35 African elephants between 2008 and 2015 from Abrahms et al. (2017), Tsalyuk et al. (2019), Hertel et al. (2020).
#' @format A data frame with 3766 rows and 9 variables:
#' \describe{
#'   \item{\code{animal_id}}{integer unique identifier associated with each individual elephant}
#'   \item{\code{Week_id}}{integer unique identifier for each week in the data set}
#'   \item{\code{meanDailyDisplacement}}{double mean daily movement distance (km)}
#'   \item{\code{meanRT}}{double mean residence time}
#'   \item{\code{tac}}{double turn angle correlation}
#'   \item{\code{week}}{double week of obsevation}
#'   \item{\code{month}}{double month of observation}
#'   \item{\code{year}}{double year of observation}
#'   \item{\code{Sex}}{integer sex of the individual}
#'}
#' @source Abrahms, B., Seidel, D. P., Dougherty, E., Hazen, E. L., Bograd, S. J., Wilson, A. M., ... & Getz, W. M. (2017). Suite of simple metrics reveals common movement syndromes across vertebrate taxa. Movement ecology, 5(1), 1-11.
#'
#' Tsalyuk, M., Kilian, W., Reineking, B., & Getz, W. M. (2019). Temporal variation in resource selection of African elephants follows long‐term variability in resource availability. Ecological Monographs, 89(2), e01348.
#'
#' Hertel, A. G., Niemelä, P. T., Dingemanse, N. J., & Mueller, T. (2020). A guide for studying among-individual behavioral variation from movement data in the wild. Movement ecology, 8(1), 1-18.
"elephantmove"


#' @title Selake
#' @description A fictitious (but realistic) data set from Schwarz (2014) based on an environmental review of a coal mining project.
#' @format A data frame with 83 rows and 3 variables:
#' \describe{
#'   \item{\code{Lake}}{character unique lake identifier}
#'   \item{\code{Log_Water_Se}}{double concentration of Selenium in the water}
#'   \item{\code{Log_fish_Se}}{double concentration of Selenium in a fish}
#'}
#' @source Data from Schwarz, C. J. (2014). Ch 16: Regression with pseudo-replication. In Course Notes for Beginning and Intermediate Statistics. Available at http://www.stat.sfu.ca/~cschwarz/CourseNotes. Retrieved 2015-03-1 and http://people.stat.sfu.ca/~cschwarz/Stat-650/Notes/MyPrograms/Reg-pseudo/Se-Lake/Se-lake.html
"Selake"



#' @title pines
#' @description Data on lifespan on maximum diameter at breast height for Mountain Pines (*Pinus montana*) in Switzerland from Bigler (2016).
#' @format A data frame with 160 rows and 4 variables:
#' \describe{
#'   \item{\code{site}}{character site of data collection}
#'   \item{\code{Aspect}}{character main aspect of the study site}
#'   \item{\code{age}}{double lifespan of a tree (in years). This variable corresponds to the variable `longest.core.age` in the file Data1.txt located here: \url{https://datadryad.org/stash/dataset/doi:10.5061/dryad.d2680}.}
#'   \item{\code{dbh}}{double the DBH (diameter at breast height) inside bark (unit: cm). The variable corresponds to the maximum DBH value measured for a core in the variable "DBH" in the file Data1.txt located here: \url{https://datadryad.org/stash/dataset/doi:10.5061/dryad.d2680}.}
#'}
#' @source Bigler, C. (2016). Trade-offs between growth rate, tree size and lifespan of mountain pine (Pinus montana) in the Swiss National Park. PloS one, 11(3), e0150402.
"pines"





#' @title nestocc
#' @description Data from a study of mallard nesting structures in Minnesota.
#' @format A data frame with 1236 rows and 7 variables:
#' \describe{
#'   \item{\code{strtno}}{integer unique id for each nesting structure}
#'   \item{\code{year}}{integer year of observation}
#'   \item{\code{period}}{integer obsevation period: 1 = 15 March–20 April, 2= 21 April–30 April, 3= 1 May–20May, and 4= 21 May–30 June.}
#'   \item{\code{vom}}{double visual obstruction measurements describing chronological changes in cover height and density throughout the nesting period }
#'   \item{\code{deply}}{integer type of nest structure; deply = 1 if the structure had a single cylinder and deply = 2 if the structure had 2 cylinders}
#'   \item{\code{nest}}{integer indicator variable equal to 1 if the structure was used during the year and observation period and 0 otherwise}
#'   \item{\code{wetsize}}{double size of the wetland associated with the nest structure}
#'}
#' @source Zicus, M. C., Rave, D. P., Das, A., Riggs, M. R., and Buitenwerf, M. L. (2006). Influence of land use on mallard nest-structure occupancy. The Journal of wildlife management, 70(5), 1325-1333.
#'
#' Zicus, M. C., D. P. Rave, and J. Fieberg. (2006). Cost effectiveness of single vs. double-cylinder over-water nest structures. Wildlife Society Bulletin 34:647-655.
"nestocc"


#' @title gala
#' @description  Plant species richness for 29 islands in the Galapagos Islands archipelago
#' @format A data frame with 29 rows and 8 variables:
#' \describe{
#'   \item{\code{Island}}{character island where the observation was taken}
#'   \item{\code{Species}}{integer Number of species found on the island}
#'   \item{\code{Endemics}}{integer Number of endemic species found on the island}
#'   \item{\code{Area}}{double Area of the island (km^2)}
#'   \item{\code{Elevation}}{integer Elevation of island peak (m)}
#'   \item{\code{Nearest.dist}}{double Distance to nearest other island (km)}
#'   \item{\code{Santacruz.dist}}{double Distance to Santa Cruz island (km)}
#'   \item{\code{Adjacent.isl.area}}{double Area of nearest other island (km^2)}
#'}
#' @source Johnson, M.P., and Raven, P.H. (1973). Species number and endemism: The Galapagos Archipelago revisited. Science, 179, 893-895.
"gala"


#' @title trunkfl
#' @description  Data set containing measurements of trunk flare diameter and diameter at breast height for different species of trees in Minnesota cities. The data were collected for the purpose of developing predictive models
#' to inform management planning for city streets trees with the goal of reducing sidewalk damage.
#' @format A data frame with 619 rows and 8 variables:
#' \describe{
#'   \item{\code{City}}{integer City code: 1 = Crookston, 2 = Hendricks, 3 = Hibbing, 4 = Hutchinson, 5 = Morris, 6 = Rochester}
#'   \item{\code{Species}}{integer Species code: 2 = Acer platanoides, 3 = Acer rubrum, 4 = Acer saccharinum, 5 = Acer saccarum, 6 = Fraxinus americana, 7 = Fraxinus pennslyvanica}
#'   \item{\code{DBH}}{integer Diameter at breast height (in)}
#'   \item{\code{TF}}{double Trunk flare circumference (ft)}
#'   \item{\code{BLVD}}{double Planting space width between sidewalk and street (ft)}
#'   \item{\code{SidewalkDamage}}{integer 1 if there was sidewalk damage and 0 otherwise}
#'   \item{\code{SGR}}{integer 100 = Observed stem girdling roots, 110 = not }
#'   \item{\code{trunk_shape}}{character Trunk flare shape}
#'}
#' @source  North, E. A., Johnson, G. R., & Burk, T. E. (2015). Trunk flare diameter predictions as an infrastructure planning tool to reduce tree and sidewalk conflicts. Urban Forestry & Urban Greening, 14(1), 65-71.
"trunkfl"



#' @title parasitoidlifespan
#' @description Survival data collected for a parasitoid (*Aphelinus certus*) of the soybean aphid (*Aphis glycines*) over a range of host densities using a laboratory assay.
#' @format A data frame with 55 rows and 6 variables:
#' \describe{
#'   \item{\code{treatment}}{double aphid density (0.5 = one aphid every other day)}
#'   \item{\code{replicate}}{integer Number assigned to each individual replicated for a treatment.}
#'   \item{\code{start_date}}{character Start date formatted by MM/DD/YYYY}
#'   \item{\code{end_date}}{character End date formatted by MM/DD/YYYY}
#'   \item{\code{age_at_death}}{integer age of parasitoid at death (in days)}
#'   \item{\code{status}}{integer 1 = no issues; 0 = parasitoid lost during assay, censor data; -1 = parasitoid lost at start, replacement replicate added}
#'}
#' @source  Miksanek, James Rudolph; Heimpel, George E. (2019). Soybean Aphid and Aphelinus certus Development (2017–2019). Retrieved from the Data Repository for the University of Minnesota, https://doi.org/10.13020/rhbq-rc90.
#'
#' See also Miksanek, J. R., & Heimpel, G. E. (2020). Density-dependent lifespan and estimation of life expectancy for a parasitoid with implications for population dynamics. Oecologia, 194(3), 311–320.
"parasitoidlifespan"



#' @title willowtits
#' @description Ddetection/non-detection and count data of willow tits (*Poecile montanus*) during the Swiss Survey of Common Breeding Birds.
#' @format A data frame with 237 rows and 16 variables:
#' \describe{
#'   \item{\code{c.1}}{integer count of willow tits on the first of three survey occassions}
#'   \item{\code{c.2}}{integer count of willow tits on the second of three survey occassions}
#'   \item{\code{c.3}}{integer count of willow tits on the third of three survey occassions}
#'   \item{\code{day.1}}{integer Julian date of the first survey occassion}
#'   \item{\code{day.2}}{integer Julian date of the second survey occassion}
#'   \item{\code{day.3}}{integer Julian date of the third survey occassion}
#'   \item{\code{dur.1}}{integer duration of the first survey occassion (min)}
#'   \item{\code{dur.2}}{integer duration of the second survey occassion (min)}
#'   \item{\code{dur.3}}{integer duration of the third survey occassion (min)}
#'   \item{\code{elev}}{integer elevation (m)}
#'   \item{\code{forest}}{integer percent forest cover}
#'   \item{\code{length}}{double transect length (km)}
#'   \item{\code{y}}{double indicator variable equal to 1 if at least 1 willow tit was observed in one of the three surveys and 0 otherwise}
#'   \item{\code{y.1}}{integer indicator variable equal to 1 if at least 1 willow tit was observed in the first of three surveys and 0 otherwise}
#'   \item{\code{y.2}}{integer indicator variable equal to 1 if at least 1 willow tit was observed in seconed of three surveys and 0 otherwise}
#'   \item{\code{y.3}}{integer indicator variable equal to 1 if at least 1 willow tit was observed in third of three surveys and 0 otherwise}
#'}
#'
"willowtits"



#' @title birds
#' @description Bird species richness in different habitat patches sampled in Jamaica.
#' @format A data frame with 306 rows and 5 variables:
#' \describe{
#'   \item{\code{patch}}{character identifier for each habitat patch}
#'   \item{\code{S}}{integer species richness (number of unique species observed)}
#'   \item{\code{landscape}}{character landscape type (Agriculture, Bauxite, Forest, or Urban )}
#'   \item{\code{area}}{double area of the habitat patch (ha)}
#'   \item{\code{log.area.}}{double log area of the habitat patch}
#'   \item{\code{year}}{integer year of observation}
#'}
#' @source These data were used by Jack Weiss in his ecological statistics course (site no longer available). The data almost surely come from Kennedy, C. M., Marra, P. P., Fagan, W. F., & Neel, M. C. (2010). Landscape matrix and species traits mediate responses of Neotropical resident birds to forest fragmentation in Jamaica. Ecological Monographs, 80(4), 651-669.
"birds"



#' @title plantherb
#' @description Data set containing information on plant-herbivore interactions
#' @format A data frame with 476 rows and 6 variables:
#' \describe{
#'   \item{\code{Subject}}{character number that identifies the individual plant}
#'   \item{\code{Location}}{character factor that indentifies each location. There are 6 locations.	}
#'   \item{\code{Species}}{character  that identifies each species. There are 4 species.}
#'   \item{\code{Damaged}}{integer number of damaged heads in an individual plant}
#'   \item{\code{Dissected}}{integer  number of dissected heads in an individual plant}
#'   \item{\code{Total_heads}}{integer  number of total heads produced in an individual plant}
#'}
#' @source  Data are from Blasco‐Moreno, A., Pérez‐Casany, M., Puig, P., Morante, M., & Castells, E. (2019). What does a zero mean? Understanding false, random and structural zeros in ecology. Methods in Ecology and Evolution, 10(7), 949-959 and can also be accessed here:  https://ddd.uab.cat/record/194390
"plantherb"


#' @title youtubewages
#' @description Randomly selected wages from a search of "How much do I make on YouTube" adapted from the *Skew The Script curriculum* (skewthescript.org).
#' @format A data frame with 35 rows and 2 variables:
#' \describe{
#'   \item{\code{VideoLink}}{character link to video of randomly selected youtuber}
#'   \item{\code{Amount}}{character wage}
#'}
#' @source https://skewthescript.org/8-1
"youtubewages"


#' @title carppassage
#' @description Data from experimental trials aimed at blocking passage of carp in lock and dams along the Missippi River.
#' @format A data frame with 143 rows and 7 variables:
#' \describe{
#'   \item{\code{Pass}}{integer equal to 1 if the fish entered the lock and 0 otherwise}
#'   \item{\code{Approaches}}{integer nubmer of 15-min intervals the fish was detected near the lock entrance}
#'   \item{\code{Qave}}{double daily discharge in cubic meters per second }
#'   \item{\code{Tave}}{double average daily water temperature in Celsius}
#'   \item{\code{Sound}}{integer sound treatment equal to 1 if sound was on and 0 otherwise}
#'   \item{\code{FishID}}{character Tag ID code unique to each individual fish}
#'   \item{\code{Date}}{character COLUMN_DESCRIPTION}
#'}
#' @source Data were downloaded from \url{https://conservancy.umn.edu/handle/11299/226079} and are described in
#' Riesgraf AT, Finger JS, Zielinski DP, Dennis III CE, Whitty JM, Sorensen PW (2022) Evaluation of a broadband sound projected from the gates of a navigation lock in the Mississippi River shows it to be a weak deterrent for common carp and unable to block passage. Management of Biological Invasions 13
"carppassage"


#' @title fish
#' @description Data used to predict the number of fish caught by groups of visitors of a state park.
#' @format A data frame with 250 rows and 6 variables:
#' \describe{
#'   \item{\code{count}}{integer number of fish caught}
#'   \item{\code{livebait}}{integer equal to 1 if live bait was used and 0 otherwise}
#'   \item{\code{camper}}{integer equal to 1 if the group had a camper and 0 otherwise}
#'   \item{\code{persons}}{integer the number of visitors in each group}
#'   \item{\code{child}}{integer the number of children in each group}
#'}
#' @source \url{https://stats.idre.ucla.edu/stat/data/fish.dat} and \url{https://stats.oarc.ucla.edu/r/dae/zip/}
"fish"


#' @title wells
#' @description  Data from a water quality study of land on Long Island, New York (Eckhardt et al., 1989).
#' @format A data frame with 20 rows and 6 variables:
#' \describe{
#'   \item{\code{y}}{integer number of wells where TCE was detected, out of n sampled wells in total}
#'   \item{\code{n}}{integer number of wells sampled}
#'   \item{\code{land.use}}{character land use type associated with the well locations}
#'   \item{\code{sewer}}{character whether or not sewers were used in the area around the wells}
#'   \item{\code{nitrate}}{double  median concentration (mg/L) of nitrate at the n well sites}
#'   \item{\code{chloride}}{integer median concentration (mg/L) of chloride at the n well sites}
#'}
#' @source Data were from Piegorsch and Bailer (2005) and come from a water quality study (Eckhard et al. 1989).
#' Eckhardt, D. A. Flipse, W. J., and Oaksford, E. T. 1989. Relation between land use and ground-quality in the upper glacial aquifer in Nassau and Suffolk Counties, Long Island. Water-Resources Investigations Report no. 86-4142. US Geological Survey, Syosset, NY.
#'
#' Piegorsch, Walter W. and A. John Bailer. 2005. Analyzing Environmental Data. Wiley.
"wells"

#' @title bearmove
#' @description Data set containing observed movement rates and associated average heart rates of 7 black bears in Minnesota.
#' @format A data frame with 2768 rows and 10 variables:
#' \describe{
#'   \item{\code{log.move}}{double log movement rate, where movement rate is calculated using the distance between successive telemetry obsevartions divided by the time between observations in meters/hour.}
#'   \item{\code{hr}}{integer heart rate measured using implanted transmitters}
#'   \item{\code{Season}}{character Season of the observation (Fall, Spring, or Summer)}
#'   \item{\code{DayNight}}{character Timing of the observation (Day or Night)}
#'   \item{\code{Sex}}{character sex of the bear (Male or Female)}
#'   \item{\code{Stage}}{character categorical variable equal to Male, Female without cubs (Fem)), or Female with Cubs (CubPrep) Pre}
#'   \item{\code{julian}}{integer Julian day of the observation}
#'   \item{\code{BearID}}{integer unique identifier associated with each bear}
#'   \item{\code{Year}}{integer Year of the observation}
#'   \item{\code{BearIDYear}}{integer unique label assigned to each combination of bear + year}
#'}
#' @source Cardiac biologgers made by Medtronic, plc (Reveal XT Model 9529) were surgically implanted into wild American black bears (Ursus americanus) in northern Minnesota by medical professionals. The biologger data collected from these individual bears measured the heart rate ("hr") of each animal continuously but only saved one average value during each day time (collected from 08:00–20:00) and night time (collected from 00:00–04:00) period on each date ("DayNight"). The associated GPS-locations were collected using both store-on-board GPS units and Iridium satellite collars. We calculated the movement rate (meters/hour) by dividing measured step lengths (i.e., straight-line distances between consecutive GPS observations) by the length of time between locations. We only included locations collected within six hours of one another and reported the log of the mean movement rates ("log.move") occurring during each of the associated daytime and nighttime heart rate interval collection periods. See Ditmer et al. 2015 for further information on this study.
#'
#' Ditmer, M.A., Garshelis, D.L., Noyce, K.V., Laske, T.G., Iaizzo, P.A., Burk, T.E., Forester, J.D. and Fieberg, J.R., 2015. Behavioral and physiological responses of American black bears to landscape features within an agricultural region. Ecosphere, 6(3), pp.1-21.
"bearmove"

#' @title HRdata
#' @description Data containing the size of wolf home ranges, extent of linear features, and primary productivity (from Dickie et al. 2022)
#' @format A data frame with 359 rows and 8 variables:
#' \describe{
#'   \item{\code{AnimalId}}{character unique ID for each wolf}
#'   \item{\code{PackID}}{character unique pack ID for each wolf}
#'   \item{\code{StudyArea}}{character Study Area (BC = northeastern British Columbia, WHEC = northern Alberta, RICC = northeastern Alberta, and SK = Saskatchewan)}
#'   \item{\code{PackSize}}{integer size of the pack}
#'   \item{\code{Sex}}{character Sex of the individual}
#'   \item{\code{Season}}{character Season = snow (Nov-April) or snow-free (May-October)}
#'   \item{\code{EVIScaled}}{double primary productivity (ΔEVI, scaled between 0 and 1)}
#'   \item{\code{LFD}}{double Density of linear features in the individual's home range}
#'   \item{\code{Year}}{integer year of study}
#'   \item{\code{HRsize}}{double seasonal wolf home range area (km$^2$)}
#'   \item{\code{DiffDTScaled}}{double number of days monitored, scaled between 0 and 1}
#'}
#' @source Dickie, M., Serrouya, R., Avgar, T., McLoughlin, P., McNay, R.S., DeMars, C., Boutin, S. and Ford, A.T., Resource exploitation efficiency collapses the home range of an apex predator. Ecology, p.e3642.
#'
#' Data were downloaded from https://zenodo.org/record/5643218.
"HRData"


#' @title reeffish
#' @description Catch-effort data for black sea bass from the Southeast Reef Fish Survey.
#' @format A data frame with 21039 rows and 7 variables:
#' \describe{
#'   \item{\code{Year}}{integer Year of survey}
#'   \item{\code{Date}}{character Date of survey}
#'   \item{\code{Time}}{character Time of survey}
#'   \item{\code{Doy}}{double Julian date}
#'   \item{\code{Hour}}{integer Hour of day (rounded)}
#'   \item{\code{Duration}}{integer Sampling duration (min)}
#'   \item{\code{Temperature}}{double Water temperature (degrees C)}
#'   \item{\code{Depth}}{integer Water depth (m)}
#'   \item{\code{Seabass}}{integer Number of sea bass, *Centropristis striata*, caught in Chevron traps}
#'}
#' @source  Southeast Reef Fish Survey data provided by Nathan Bacheler, National Marine Fisheries Service, Southeast Fisheries Science Center, 101 Pivers Island Road, Beaufort NC.
#'
#' See also: Bacheler, N. M., & Ballenger, J. C. (2015). Spatial and temporal patterns of black sea bass sizes and catches in the southeastern United States inferred from spatially explicit nonlinear models. Marine and Coastal Fisheries, 7(1), 523-536.
"reeffish"



#' @title birdmalariaLFS
#' @description  Data set containing lifetime reproductive success, sex, year of birth, and lifespan for great reed warblers from Asghar et al. 2015. Science 347:436-438.
#' @format A data frame with 100 rows and 6 variables:
#' \describe{
#'   \item{\code{Ind}}{character individual bird identifier}
#'   \item{\code{LFS}}{double lifetime reproductive success (number of offspring produced) }
#'   \item{\code{Sex}}{double sex of the individual, 0 if male, 1 if female}
#'   \item{\code{year}}{double year of birth}
#'   \item{\code{infected}}{double infection status = 0 if uninfected, 1 if infected}
#'   \item{\code{Tlifespan}}{double total lifespan (in years)}
#'   \item{\code{BTL}}{double telomere length in birth year}
#'}
#' Data are from:
#'
#' @source  Asghar, M., Hasselquist, D., Hansson, B., Zehtindjiev, P., Westerdahl, H., & Bensch, S. (2015). Hidden costs of infection: chronic malaria accelerates telomere degradation and senescence in wild birds. Science, 347(6220), 436-438.
#'
#' Orinal (pre-processed data) can be downloaded from: https://datadryad.org/stash/dataset/doi:10.5061/dryad.d04h0
"birdmalariaLFS"



#' @title birdmalariaTL
#' @description Observations of telomere length as well as demographics and infection status of great reed warblers from Asghar et al. 2015. Science 347:436-438.
#' @format A data frame with 174 rows and 5 variables:
#' \describe{
#'   \item{\code{Ind}}{character individual bird identifier}
#'   \item{\code{Sex}}{double sex of the individual, 0 if male, 1 if female}
#'   \item{\code{year}}{double  year of birth}
#'   \item{\code{Age}}{double age of the bird}
#'   \item{\code{infected}}{infection status = 0 if uninfected, 1 if infected}
#'   \item{\code{TL}}{double telomere length}
#'}
#'
#'Data are from:
#'
#' @source Asghar, M., Hasselquist, D., Hansson, B., Zehtindjiev, P., Westerdahl, H., & Bensch, S. (2015). Hidden costs of infection: chronic malaria accelerates telomere degradation and senescence in wild birds. Science, 347(6220), 436-438.
#'
#' Orinal (pre-processed data) can be downloaded from: https://datadryad.org/stash/dataset/doi:10.5061/dryad.d04h0
"birdmalariaTL"


#' @title birdmalariaO
#' @description  Great reed warbler observations of offspring telomere length and mothers infection status (infected with malaria or not) from Asghar et al. 2015. Science 347:436-438.
#' @format A data frame with 207 rows and 10 variables:
#' \describe{
#'   \item{\code{ID}}{double  individual bird (offspring) identity at birth}
#'   \item{\code{brood}}{double brood identifier}
#'   \item{\code{broodyear}}{double year of birth}
#'   \item{\code{Sex}}{double Sex of the offspring (0 if male, 1 if female)}
#'   \item{\code{OffBTL}}{double  Offspring ealy-life telomere length (at 9 day age)}
#'   \item{\code{mmal}}{double Mother malaria status at the time of breeding (1 if infected and 0 otherwise)}
#'   \item{\code{mage}}{double Mother age at the time of breeding}
#'   \item{\code{dam}}{character Unique identifier for each mother}
#'   \item{\code{Sire}}{character Unique identifier for each father}
#'   \item{\code{fmal}}{double Father malaria status at time of breeding (1 if infected and 0 otherwise)}
#'   \item{\code{fage}}{double Father's age at time of breeding}
#'}
#'  Asghar, M., Hasselquist, D., Hansson, B., Zehtindjiev, P., Westerdahl, H., & Bensch, S. (2015). Hidden costs of infection: chronic malaria accelerates telomere degradation and senescence in wild birds. Science, 347(6220), 436-438.
#'
#' Orinal (pre-processed data) can be downloaded from: https://datadryad.org/stash/dataset/doi:10.5061/dryad.d04h0
"birdmalariaO"


#' @title WolfPackSize
#' @description  annual pack sizes associated with wolves in Montana. Data are from Sells et al. 2022.
#' @format A data frame with 660 rows and 16 variables:
#' \describe{
#'   \item{\code{Year}}{integer Year of observation}
#'   \item{\code{Pack}}{character Pack identifier}
#'   \item{\code{Size}}{integer Pack size}
#'   \item{\code{pack.density}}{double Density of packs per 1000 km2, w/in local vicinity (defined as 12.41 km around the territory centroid, based on the 484-km2 geometric mean territory size for wolves in MT)}
#'   \item{\code{ungulate.summer}}{double Prey summer density index, w/in local vicinity}
#'   \item{\code{ungulate.winter}}{double Prey winter density index, w/in local vicinity}
#'   \item{\code{ruggedness}}{double Terrain ruggedness (vector ruggedness measure, VRM), w/in local vicinity}
#'   \item{\code{harvest.density}}{double Harvest mortalities per 1000 km2, w/in local vicinity}
#'   \item{\code{control.removals}}{integer Wolves removed in this pack via control removal}
#'   \item{\code{harvest.intensity}}{character Annual harvest intensity level}
#'   \item{\code{human.density}}{double Human density per mi$^2$, w/in local vicinity}
#'   \item{\code{roads.lowuse}}{double Density of low-use roads, w/in local vicinity}
#'   \item{\code{grid.removals}}{integer Wolves removed via control removal in the POM grid cell (state of MT is divided into 600km$^2$ cells, see Inman et al. 2019)}
#'   \item{\code{mean.pack.density}}{double Mean pack density in the POM grid cell for 2005 - 2018}
#'   \item{\code{Ecoregion}}{integer Ecoregion; 15 = Northern Rockies, 16 = Idaho Batholith, 17 = Middle Rockies, 41 = Canadian Rockies, 42 = Northwestern Glaciated Plains, 43 = Northwestern Great Plains}
#'   \item{\code{GRID_ID}}{integer POM grid ID number}
#'}
#' @source  Sells, S. N., Mitchell, M. S., Podruzny, K. M., Ausband, D. E., Emlen, D. J., Gude, J. A., ... & Loonam, K. E. (2022). Competition, prey, and mortalities influence gray wolf group size. The Journal of Wildlife Management, 86(3), e22193.
#'
#' Data were originally downloaded from:  https://zenodo.org/record/5838722/export/schemaorg_jsonld
"WolfPackSize"

#' @title d.grassall
#' @description  Counts of grassland birds on 14 waterfowl production areas subjected to one of two treatments (cut or control). Cuts occurred after an initial observation year. Data are from Thompson et al. 2016.
#' @format A data frame with 1755 rows and 7 variables:
#' \describe{
#'   \item{\code{stn.unit.year}}{character unique ID (station, waterfowl production area, year of survey)}
#'   \item{\code{total}}{double  total count of grassland bird species within 100 m of the surveyer}
#'   \item{\code{wpa}}{character site (waterfowl production area)}
#'   \item{\code{year}}{double year of survey}
#'   \item{\code{trt}}{character identifying if the site was originally cut (=1) or served as a control (=0)}
#'   \item{\code{observer}}{character observer }
#'   \item{\code{I.trt}}{character equal to 1 if observation was after cutting and 0 otherwise}
#'}
#' @source Thompson, S. J., Arnold, T. W., Fieberg, J., Granfors, D. A., Vacek, S., & Palaia, N. (2016). Grassland birds demonstrate delayed response to large‐scale tree removal in central North America. Journal of Applied Ecology, 53(1), 284-294.
#'
#' Data were originally downloaded from: Thompson, Sarah, J. (2015). Data and R Code for Analyses in "Grassland birds demonstrate delayed response to large-scale tree removal in central North America". Retrieved from the Data Repository for the University of Minnesota, http://dx.doi.org/10.13020/D6C88M.
"d.grassall"

#' @title d.woodall
#' @description Counts of woodland/parkland birds  in waterfowl production areas subjected to one of two treatments (cut or control). Data are from Thompson et al. 2016.
#' @format A data frame with 1755 rows and 8 variables:
#' \describe{
#'   \item{\code{stn.unit.year}}{character unique ID (station, waterfowl production area, year of survey)}
#'   \item{\code{total}}{double  total count of grassland bird species within 100 m of the surveyer}
#'   \item{\code{wpa}}{character site (waterfowl production area)}
#'   \item{\code{year}}{double year of survey}
#'   \item{\code{trt}}{character identifying if the site was originally cut (=1) or served as a control (=0)}
#'   \item{\code{observer}}{character observer }
#'   \item{\code{I.trt}}{character equal to 1 if observation was after cutting and 0 otherwise}
#'}
#' @source Thompson, S. J., Arnold, T. W., Fieberg, J., Granfors, D. A., Vacek, S., & Palaia, N. (2016). Grassland birds demonstrate delayed response to large‐scale tree removal in central North America. Journal of Applied Ecology, 53(1), 284-294.
#'
#' Data were originally downloaded from: Thompson, Sarah, J. (2015). Data and R Code for Analyses in "Grassland birds demonstrate delayed response to large-scale tree removal in central North America". Retrieved from the Data Repository for the University of Minnesota, http://dx.doi.org/10.13020/D6C88M.
"d.woodall"





#' @title beedat
#' @description  Data set containing choices made by bees during experiments used to evaluate whether they could learn to select for odd or even numbers and transfer that learning to new situations.  Data are from Howard et al. (2022)
#' @format A data frame with 1040 rows and 6 variables:
#' \describe{
#'   \item{\code{Bee}}{integer ID of the individual bee}
#'   \item{\code{Trial}}{integer Choice number ranging from 1-20 for each test}
#'   \item{\code{Choice}}{integer Individual choices made by each bee. Choice = 1 if a correct choice was made and 0 otherwise.}
#'   \item{\code{Test}}{integer The learning test for even trained bees is marked as ‘1’, the learning test for odd trained bees is marked as ‘2’, the transfer test for even trained bees is marked as ‘3’, and the transfer test for odd trained bees is marked ‘4’.}
#'   \item{\code{Ieven}}{double Indicator variable equal to 1 for even trained bees and 0 for odd trained bees}
#'   \item{\code{Itransfer}}{double Indicator variable equal to 1 if the observation was from a learning test and 0 for a transfer test}
#'}
#' @source  Howard, S. R., Greentree, J., Avarguès-Weber, A., Garcia, J. E., Greentree, A. D., & Dyer, A. G. (2022). Numerosity Categorization by Parity in an Insect and Simple Neural Network. Frontiers in Ecology and Evolution, 252.
#'
#' Data were downloaded from supplemental material associated with the above paper.
"beedat"




#' @title peacock
#' @description Observations of female presence before and after peacock solo hoot calls from Roslyn and Montgomerie (2013).
#' @format A data frame with 131 rows and 8 variables:
#' \describe{
#'   \item{\code{Place}}{character Site of observation = TZ, WZ, or CA}
#'   \item{\code{DayofYear}}{integer Julian date}
#'   \item{\code{Year}}{integer Year of observation}
#'   \item{\code{Lek}}{character Lek associated with the observation}
#'   \item{\code{MaleID}}{character Male ID}
#'   \item{\code{TimeofHoot}}{character Time of hoot}
#'   \item{\code{AudienceMales}}{character Indicator of whether there was  at least one other male present on the lek}
#'   \item{\code{FemaleVisit.5m}}{integer The number of females within 5 m of each male }
#'}
#' @source  Data are from Dakin, R., & Montgomerie, R. (2014). Deceptive copulation calls attract female visitors to peacock leks. The American Naturalist, 183(4), 558-564.
#'
#' They were downloaded from Dryad here: https://datadryad.org/stash/dataset/doi:10.5061/dryad.vt562
"peacock"


#' @title beepollen
#' @description Data from Harder and Thompson 1989 quantifying the amount of pollen removed by bumblebee queens and honeybee workers as a function of time spent at flowers.
#' @format A data frame with 47 rows and 3 variables:
#' \describe{
#'   \item{\code{removed}}{double proportion of pollen removed}
#'   \item{\code{duration}}{integer duration of visits in seconds}
#'   \item{\code{queen}}{double indicator variable equal to 1 if the bee is a queen and 0 if it is a worker bee}
#'}
#' @source  Harder, L. D., & Thomson, J. D. (1989). Evolutionary options for maximizing pollen dispersal of animal-pollinated plants. The American Naturalist, 133(3), 323-344.
#'
#'
"beepollen"


#' @title sockeye
#' @description estimates of Sockeye salmon in the Fraser River that pass through a monitoring station at Mission and that eventually spawn or are caught up river.
#' @format A data frame with 111 rows and 4 variables:
#' \describe{
#'   \item{\code{Run}}{character Group of salmon characterized by the timing of their migration.}
#'   \item{\code{Year}}{integer Year of observation}
#'   \item{\code{MisEsc}}{integer Estimated number of salmon passing through the monitoring station at Mission.}
#'   \item{\code{SpnEsc}}{double Estimated number of salmon that spawn or are caught up river from Mission.}
#'}
#' @source John Fieberg
"sockeye"


#' @title hgdat
#' @description Mercury and log mercury concentrations from  hooded mergansers eggs collected in Minnesota in 1981 and 2004.
#' @format A data frame with 79 rows and 3 variables:
#' \describe{
#'   \item{\code{year}}{integer Year egg was collected}
#'   \item{\code{Hg}}{double Mercury concentration (parts per million)}
#'   \item{\code{log.Hg}}{double Natural log mercury concentation}
#'}
#' @source Rave, D. P., Zicus, M. C., Fieberg, J. R., Savoy, L., & Regan, K. (2014). Trends in eggshell thickness and mercury in common goldeneye and hooded merganser eggs. Wildlife Society Bulletin, 38(1), 9-13.
"hgdat"

#' @title predPom
#' @description A data file with paired mortality estimates of humans and non-human predators on shared prey.
#' @format A data frame with 99 rows and 22 variables:
#' \describe{
#'   \item{\code{CaseID}}{integer  Indicates exploitation rates of a particular prey from the same study. Rows with the same CaseID represent exploitation rates by different predators from the same study.}
#'   \item{\code{Ecosystem}}{logical  Indicates Marine or Terrestrial Ecosystem}
#'   \item{\code{SystemID}}{integer Indicates predator-prey interactions from the same ecosystem/location and the same study. In cases where studies provided data from more than one ecosystem, different system identifiers were provided. }
#'   \item{\code{Citation}}{character  Publication from which exploitation rates were obtained}
#'   \item{\code{DataSource}}{character Page number and/or table from which exploitation rates were obtained within the original publication}
#'   \item{\code{StudyType}}{character The type of study (e.g., EwE ecosystem model, survivorship, etc)  }
#'   \item{\code{PubYear}}{integer  Year in which the study was published}
#'   \item{\code{Region}}{character  Ocean for marine studies or continent for terrestrial studies}
#'   \item{\code{Lat}}{double Latitude of the study}
#'   \item{\code{NS}}{character North or South Hemisphere for Latitude}
#'   \item{\code{Long}}{double CLongitude of the study}
#'   \item{\code{EW}}{character East or West Hemisphere for longitude}
#'   \item{\code{SpeciesID}}{integer nique identifier for prey species (numeric)}
#'   \item{\code{Order}}{character  Order of prey species}
#'   \item{\code{Family}}{character Family of prey species}
#'   \item{\code{Genus}}{character Genus of prey species}
#'   \item{\code{Species}}{character Prey species}
#'   \item{\code{Paired}}{character "P" indicates studies that have exploitation estimates for both humans and non-human predators, "U" indicates exploitation estimates that are unpaired (in this file all cases are paired, "P")}
#'   \item{\code{HumanPoM}}{double Proportion of mortality on a prey species attributed to humans}
#'   \item{\code{MaxPOM}}{double Maximum proportion of mortality; Proportion of mortality on a prey species attributed to the highest-exploiting non-human predator in a terrestrial system}
#'   \item{\code{CumPOM}}{double Cumulative proportion of mortality; Proportion of mortality on a prey species attributed to all non-human predators in a terrestrial system}
#'   \item{\code{NPredPOM}}{integer Number of non-human predators in the system}
#'}
#' @source \url{https://datadryad.org/stash/dataset/doi:10.5061/dryad.238b2}
#'
#' Darimont, C. T., Fox, C. H., Bryan, H. M., and Reimchen, T. E. (2015). The unique ecology of human predators. Science, 349(6250), 858-860.
"predPom"


#' @title Fish_Mercury
#' @description Mercury concentrations in various fish species collected across a number of states from 2018 to 2019.
#' @format A data frame with 378 rows and 4 variables:
#' \describe{
#'   \item{\code{species}}{integer species common name}
#'   \item{\code{length}}{double length of the fish (mm)}
#'   \item{\code{Hg}}{double mercury concentration (ug/wet g)}
#'   \item{\code{state}}{integer State where fish was sampled}
#'}
#' @source
#' U.S. Environmental Protection Agency. (2021). National Aquatic Resource Surveys. Rivers and Streams, Fish Tissue (Plugs) - Mercury 2018/2019 (data and metadata files). Available from U.S. EPA website: http://www.epa.gov/national-aquatic-resource-surveys/data-national-aquatic-resource-surveys. Date accessed: 2024-02-24.
"Fish_Mercury"


#' @title EggReject
#' @description Experiment to evaluate differential responses to nest parasitism for bold and shy individuals
#' @format A data frame with 57 rows and 7 variables:
#' \describe{
#'   \item{\code{nest.ID}}{character nest id}
#'   \item{\code{site}}{character site either Dongzhai, Henan or  Zuojia, Jilin}
#'   \item{\code{clutch.size}}{integer number of eggs in the clutch}
#'   \item{\code{exp.date}}{double indicates the date when a painted blue white-rumped munia egg was added to the nest}
#'   \item{\code{Julian.date}}{integer Julian date corresponding to exp.date}
#'   \item{\code{Result}}{character response of female tits to the addition of the painted blue white-rumped munia egg（“rejected” if the egg was rejected and “not” if the egg was accepted)}
#'   \item{\code{Behavioral.Type}}{character response of incubating female tits to the approaching humans (“shy” individuals left the nest whereas "bold" individuals did not)}
#'}
#' @source
#' Shen, C., Yu, J., Yin, D., Liu, Q., Wang, H., and Liang, W. (2023). Bold–shy continuum does not account for egg rejection behaviour in the Japanese tit. Biological Journal of the Linnean Society, 140(1), 33-40.
#'
#' Shen, Chao et al. (2023). Data for: Shy-boldness cannot predict egg rejection in the Japanese tit. Dryad. https://doi.org/10.5061/dryad.vt4b8gtx4
#'
#' Data names modified from the original form contained on Dryad via the following link:
#' https://datadryad.org/stash/dataset/doi:10.5061/dryad.vt4b8gtx4
"EggReject"




#' @title ButterflyCounts
#' @description Counts of the baltimore checkerspot butterfly from 2012-2020.
#' @format A data frame with 118 rows and 4 variables:
#' \describe{
#'   \item{\code{year}}{integer year of data collection}
#'   \item{\code{date}}{character date of data collection}
#'   \item{\code{count}}{integer count of butterflies}
#'   \item{\code{DOY}}{double day of year associated with the count}
#'}
#' @source
#' Edwards, C. B., & Crone, E. E. (2021). Estimating abundance and phenology from transect count data with GLMs. Oikos, 130(8), 1335-1345.
#'
#' Edwards, Collin; Crone, Elizxabeth (2021). Estimating abundance and phenology from transect count data with GLMs [Dataset]. Dryad. https://doi.org/10.5061/dryad.rn8pk0p9h
"ButterflyCounts"


#' @title HatcheryObs
#' @description Sightings of humpback whales at hatchery release sites in Southeast Alaska
#' @format A data frame with 2252 rows and 7 variables:
#' \describe{
#'   \item{\code{Date}}{character Date of observation}
#'   \item{\code{Year}}{double Year of observation}
#'   \item{\code{Hatchery}}{integer Hatchery where observation was made}
#'   \item{\code{DOY}}{integer Day of year}
#'   \item{\code{Timing}}{integer Before, during, or after salmon were released from the hatchery}
#'   \item{\code{Observed}}{integer 1 if humpback whales were observed and 0 otherwise}
#'   \item{\code{duration}}{double  the total duration of observation effort (min)}
#'}
#' @source Chenoweth, Ellen M. et al. (2017). Data from: Humpback whales feed on hatchery-released juvenile salmon [Dataset]. Dryad. https://doi.org/10.5061/dryad.ms75s
#'
#' Chenoweth, E. M., Straley, J. M., McPhee, M. V., Atkinson, S., & Reifenstuhl, S. (2017). Humpback whales feed on hatchery-released juvenile salmon. Royal Society Open Science, 4(7), 170180.
"HatcheryObs"

#' @title CarnivoreScat
#' @description Measures of biomass consumption relative to collectable scat
#' @format A data frame with 68 rows and 4 variables:
#' \describe{
#'   \item{\code{Predator}}{character Predator consuming prey}
#'   \item{\code{Prey.number}}{character Type of prey and number of prey consumed in feeding trial}
#'   \item{\code{Mean_prey_wt}}{double Mean wt of prey offered during feeding trial (kg)}
#'   \item{\code{Biomass.per.scat}}{double Biomass (kg) consumed per collectable scat}
#'}
#' @source Chakrabarti, S., Jhala, Y. V., Dutta, S., Qureshi, Q., Kadivar, R. F., & Rana, V. J. (2016). Adding constraints to predation through allometric relation of scats to consumption. Journal of Animal Ecology, 85(3), 660-670.
"CarnivoreScat"
