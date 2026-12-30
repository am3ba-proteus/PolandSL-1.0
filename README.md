# Welcome to PolandSL!

> Version: 1.0

## Overview

This application uses PolandSL data set containing harmonized
nomenclature of the data sources on vascular plants, which are
frequently used in Poland. Additionally, the data set contains Red List
status and legal protection status of the vascular plant taxa of Poland.
The aim of the data set is to serve as a tool for standardizing
taxonomic data, facilitating conversion between different species lists,
and enhancing biodiversity research.

> Link to the web application: https://am3ba-proteus.github.io/PolandSL-1.0/

## Article reference

(preprint) https://www.researchgate.net/publication/414698381_Let's_harmonise_it_PolandSL10_-_a_crosswalk_of_the_plant_lists_used_in_Poland_Preprint

## Data set reference

(old version) https://doi.org/10.6084/m9.figshare.33972823

## Data dictionary

| Column | Description | Source |
|:---|:---|:---|
| PolandSL_taxonID | Unique number identifier for the taxon (species, subspecies, variety etc.) in PolandSL | PolandSL |
| checklist_taxonRank | One of `hybrid, nothosubspecies, species, subspecies, varietas` | Mirek et al. (2020) |
| checklist_establishmentMeans | Establishment status, one of `antropophyte, cultivated, ephemerophyte, erroneously reported for Poland, extinct, native` | Mirek et al. (2020) |
| checklist_family | Taxon botanical family | Mirek et al. (2020) |
| redListStatus | Status in *Polish red list of pteridophytes and flowering plants* | Kaźmierczakowa et al. (2016) |
| isLegallyProtected | Legal protection status in Poland, one of `yes, no` | Minister Środowiska (2014) |
| checklist_vernacularName | Taxon Polish common name(s). In case of multiple common names, they are separated by comma | Mirek et al. (2020) |
| checklist_accepted_scientificName | Full accepted scientific name (with authorship) in *Vascular plants of Poland: An annotated checklist* | Mirek et al. (2020) |
| checklist_accepted_short_scientificName | Short form of the accepted scientific name (without authorship) in *Vascular plants of Poland: An annotated checklist* | Mirek et al. (2020) |
| checklist_synonym_scientificName\_ (1-4) | Synonyms of the accepted scientific name (with authorship) in *Vascular plants of Poland: An annotated checklist* | Mirek et al. (2020) |
| ATPOL_scientificName\_ (1-3) | Full scientific names (with authorship) in *Distribution of Vascular Plants project (ATPOL)* | Zając (1978) |
| ATPOL_short_scientificName_1 | Short scientific name (without authorship) of the primary scientific name in *Distribution of Vascular Plants project (ATPOL)* | Zając (1978) |
| PVD_scientificName\_ (1-4) | Full scientific names (with authorship) in *Polish Vegetation Database (PVD)* | Kącki and Śliwiński (2012) |
| PVD_short_scientificName\_ (1-4) | Short scientific names (without authorship) in *Polish Vegetation Database (PVD)* | Kącki and Śliwiński (2012) |
| PLADIAS_accepted_scientificName | Full accepted scientific name (with authorship) in *Pladias Database of the Czech Flora and Vegetation* | Kaplan et al. (2019) |
| PLADIAS_accepted_short_scientificName | Short form of the accepted scientific name (without authorship) in *Pladias Database of the Czech Flora and Vegetation* | Kaplan et al. (2019) |
| PLADIAS_synonym_scientificName | Synonym of the accepted scientific name (with authorship) in *Pladias Database of the Czech Flora and Vegetation* | Kaplan et al. (2019) |
| EuroSL_accepted_scientificName | Full accepted scientific name (with authorship) in *EuroSL (containing Euro+Med Plantbase backbone)* | Jansen (2024) |
| EuroSL_accepted_short_scientificName | Short form of the accepted scientific name (without authorship) in *EuroSL (containing Euro+Med Plantbase backbone)* | Jansen (2024) |
| EuroSL_accepted_scientificNameID | ID of the accepted scientific name in *EuroSL (containing Euro+Med Plantbase backbone)* | Jansen (2024) |
| PolandSL_aggr_section_scientificName | If aplicable, species aggregate, spesies *sensu lato* or Taraxacum section to which taxon is assigned | PolandSL, Mirek et al. (2020) |
| PolandSL_aggr_section_nameAccordingTo | The source of the species aggregate, spesies *sensu lato* or Taraxacum section, one of `checklist, EuroSL, PolandSL` | Mirek et al. (2020), Jansen (2024), PolandSL |
| EUNIS_aggr_section_scientificName | If aplicable, species aggregate, spesies *sensu lato* or Taraxacum section to which taxon is assigned based on EUNIS expert system | <span class="nocase">Chytrý et al.</span> (2025) |

## Bibliography

<div id="refs" class="references csl-bib-body hanging-indent">

<div id="ref-chytryEUNISESyExpertSystem2025" class="csl-entry">

<span class="nocase">Chytrý, Milan, Lubomír Tichý, Stephan M. Hennekens,
et al.</span> 2025. *EUNIS-ESy: Expert System for Automatic
Classification of European Vegetation Plots to EUNIS Habitats*. October.
<https://doi.org/10.5281/zenodo.16895007>.

</div>

<div id="ref-Jansen_EuroSL" class="csl-entry">

Jansen, Florian. 2024. *EuroSL – European Taxonomic Backbone for
Biological Databases*. Landscape Ecology, Faculty of Agriculture and
Environment, University of Rostock.

</div>

<div id="ref-kackiPolishVegetationDatabase2012" class="csl-entry">

Kącki, Zygmunt, and Michał Śliwiński. 2012. “The Polish Vegetation
Database: Structure, Resources and Development.” *Acta Societatis
Botanicorum Poloniae* 81 (2): 75–79.
<https://doi.org/10.5586/asbp.2012.014>.

</div>

<div id="ref-Kaplan2019_Klic" class="csl-entry">

Kaplan, Zdeněk, Jiřı́ Danihelka, Jindřich Chrtek, et al., eds. 2019.
*Klı́č Ke Květeně České Republiky \[Key to the Flora of the Czech
Republic\]*. 2nd ed. Academia.

</div>

<div id="ref-Kazmierczakowa2016_RedList" class="csl-entry">

Kaźmierczakowa, Róża, Joanna Bloch-Orłowska, Zbigniew Celka, et al.
2016. *Polska Czerwona Lista Paprotników i Roślin Kwiatowych \[Polish
Red List of Pteridophytes and Flowering Plants\]*. Institute of Nature
Conservation, Polish Academy of Sciences.

</div>

<div id="ref-MŚ2014_OchronaRoslin" class="csl-entry">

Minister Środowiska. 2014. *Rozporządzenie Ministra Środowiska z Dnia 9
Października 2014 r. W Sprawie Ochrony Gatunkowej Roślin \[Regulation of
the Minister of the Environment of October 9, 2014 on the Protection of
Plant Species\]*. Dziennik Ustaw 2014, poz. 1409.

</div>

<div id="ref-mirekVascularPlantsPoland2020" class="csl-entry">

Mirek, Zbigniew, Halina Piękoś-Mirek, Adam Zając, and Maria Zając. 2020.
*Vascular Plants of Poland: An Annotated Checklist*. W. Szafer Institute
of Botany, Polish Academy of Sciences.

</div>

<div id="ref-zajacATLASDISTRIBUTIONVASCULAR1978" class="csl-entry">

Zając, Adam. 1978. “ATLAS OF DISTRIBUTION OF VASCULAR PLANTS IN POLAND
(ATPOL).” *TAXON* 27 (5-6): 481–84. <https://doi.org/10.2307/1219899>.

</div>

</div>



