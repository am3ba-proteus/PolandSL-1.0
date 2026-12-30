# PolandSL

> **Version:** 1.0

> **Web App:** https://am3ba-proteus.github.io/PolandSL-1.0/

> **Data License:** [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)

## Overview

**PolandSL** is a web application built on the PolandSL dataset, which harmonizes taxonomic nomenclature for vascular plants frequently used in Poland and integrates extra taxon data such as Red List and legal protection statuses in Poland. It is designed to standardize taxonomic records, convert between species lists, and support biodiversity research.

## References

**Article (preprint):** [*Let's harmonise it: PolandSL 1.0 – a crosswalk of the plant lists used in Poland*](https://www.researchgate.net/publication/414698381_Let's_harmonise_it_PolandSL10_-_a_crosswalk_of_the_plant_lists_used_in_Poland_Preprint)

**Dataset (previous version):** [PolandSL 1.0](https://doi.org/10.6084/m9.figshare.33972823)

## Licenses

- **Dataset license:** The PolandSL dataset used in this application is provided under **Creative Commons Attribution 4.0 International (CC BY 4.0)** — https://creativecommons.org/licenses/by/4.0/. You may share and adapt the data provided you give appropriate credit, link to the license, and indicate if changes were made.
- **Application code license:** MIT

## Data dictionary

| Column | Description | Source |
|:---|:---|:---|
| `PolandSL_taxonID` | Unique numeric identifier for the taxon (species, subspecies, variety, etc.) in PolandSL | PolandSL |
| `checklist_taxonRank` | One of `hybrid`, `nothosubspecies`, `species`, `subspecies`, `varietas` | Mirek et al. (2020) |
| `checklist_establishmentMeans` | Establishment status: `anthropophyte` (spelled `antropophyte` in raw export if unchanged), `cultivated`, `ephemerophyte`, `erroneously reported for Poland`, `extinct`, `native` | Mirek et al. (2020) |
| `checklist_family` | Taxon botanical family | Mirek et al. (2020) |
| `redListStatus` | Status in *Polish red list of pteridophytes and flowering plants* | Kaźmierczakowa et al. (2016) |
| `isLegallyProtected` | Legal protection status in Poland (`yes`, `no`) | Minister Środowiska (2014) |
| `checklist_vernacularName` | Polish common name(s); multiple names are comma-separated | Mirek et al. (2020) |
| `checklist_accepted_scientificName` | Full accepted scientific name (with authorship) in *Vascular plants of Poland: An annotated checklist* | Mirek et al. (2020) |
| `checklist_accepted_short_scientificName` | Short form of the accepted scientific name (without authorship) | Mirek et al. (2020) |
| `checklist_synonym_scientificName_(1-4)` | Synonyms of the accepted scientific name (with authorship) | Mirek et al. (2020) |
| `ATPOL_scientificName_(1-3)` | Full scientific names (with authorship) in *Distribution of Vascular Plants project (ATPOL)* | Zając (1978) |
| `ATPOL_short_scientificName_1` | Short scientific name (without authorship) of the primary ATPOL name | Zając (1978) |
| `PVD_scientificName_(1-4)` | Full scientific names (with authorship) in *Polish Vegetation Database (PVD)* | Kącki & Śliwiński (2012) |
| `PVD_short_scientificName_(1-4)` | Short scientific names (without authorship) in PVD | Kącki & Śliwiński (2012) |
| `PLADIAS_accepted_scientificName` | Full accepted scientific name (with authorship) in *Pladias Database of the Czech Flora and Vegetation* | Kaplan et al. (2019) |
| `PLADIAS_accepted_short_scientificName` | Short form of the accepted scientific name (without authorship) in Pladias | Kaplan et al. (2019) |
| `PLADIAS_synonym_scientificName` | Synonym of the accepted scientific name (with authorship) in Pladias | Kaplan et al. (2019) |
| `EuroSL_accepted_scientificName` | Full accepted scientific name (with authorship) in *EuroSL (Euro+Med Plantbase backbone)* | Jansen (2024) |
| `EuroSL_accepted_short_scientificName` | Short form of the accepted scientific name (without authorship) in EuroSL | Jansen (2024) |
| `EuroSL_accepted_scientificNameID` | Identifier of the accepted scientific name in EuroSL | Jansen (2024) |
| `PolandSL_aggr_section_scientificName` | Species aggregate, *sensu lato*, or *Taraxacum* section, if applicable | PolandSL, Mirek et al. (2020) |
| `PolandSL_aggr_section_nameAccordingTo` | Source of the aggregate/section (`checklist`, `EuroSL`, `PolandSL`) | Mirek et al. (2020), Jansen (2024), PolandSL |
| `EUNIS_aggr_section_scientificName` | Species aggregate, *sensu lato*, or *Taraxacum* section from the EUNIS expert system, if applicable | Chytrý et al. (2025) |

## Bibliography

- Chytrý, M., Tichý, L., Hennekens, S. M., et al. (2025). *EUNIS-ESy: Expert System for Automatic Classification of European Vegetation Plots to EUNIS Habitats*. https://doi.org/10.5281/zenodo.16895007
- Jansen, F. (2024). *EuroSL – European Taxonomic Backbone for Biological Databases*. Landscape Ecology, Faculty of Agriculture and Environment, University of Rostock.
- Kącki, Z., & Śliwiński, M. (2012). The Polish Vegetation Database: Structure, Resources and Development. *Acta Societatis Botanicorum Poloniae*, 81(2), 75–79. https://doi.org/10.5586/asbp.2012.014
- Kaplan, Z., Danihelka, J., Chrtek, J., et al. (Eds.). (2019). *Klíč ke květeně České republiky* [Key to the Flora of the Czech Republic] (2nd ed.). Academia.
- Kaźmierczakowa, R., Bloch-Orłowska, J., Celka, Z., et al. (2016). *Polska czerwona lista paprotników i roślin kwiatowych* [Polish Red List of Pteridophytes and Flowering Plants]. Institute of Nature Conservation, Polish Academy of Sciences.
- Minister Środowiska. (2014). *Rozporządzenie Ministra Środowiska z dnia 9 października 2014 r. w sprawie ochrony gatunkowej roślin*. Dziennik Ustaw 2014, poz. 1409.
- Mirek, Z., Piękoś-Mirek, H., Zając, A., & Zając, M. (2020). *Vascular Plants of Poland: An Annotated Checklist*. W. Szafer Institute of Botany, Polish Academy of Sciences.
- Zając, A. (1978). Atlas of Distribution of Vascular Plants in Poland (ATPOL). *TAXON*, 27(5–6), 481–484. https://doi.org/10.2307/1219899
