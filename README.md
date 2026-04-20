# Individuell inlämningsuppgift – Försäkringskostnader

## Projektbeskrivning

Detta projekt innehåller en analys av försäkringskostnader i R. Syftet är att undersöka vilka faktorer som verkar hänga ihop med kostnader och att bygga regressionsmodeller för att förklara variationen i variabeln `charges`.

## Filer i projektet

- `insurance_costs.csv` – datasetet
- `run_analysis.R` – huvudfil som kör analysen
- `report.qmd` – skriftlig rapport
- `report.html` – renderad rapport
- `scripts/01_load_data.R` – inläsning av data
- `scripts/02_prepare_data.R` – datastädning och förberedelse
- `scripts/03_analysis.R` – beskrivande analys
- `scripts/04_figures.R` – figurer
- `scripts/05_regression.R` – regressionsanalys
- `figures/` – sparade figurer
- `Försäkringsanalys.Rproj` – projektfil för RStudio
- `report_files/` – filer som hör till den renderade rapporten

## Paket som används

Projektet använder främst:

- `tidyverse`

## Så körs analysen

1. Öppna projektet i RStudio genom att öppna `.Rproj`-filen.
2. Kontrollera att paketet `tidyverse` är installerat.
3. Kör filen `run_analysis.R` för att köra hela analysen.
4. Öppna `report.qmd` och rendera filen för att skapa `report.html`.

## Installation av paket

Om `tidyverse` inte redan är installerat kan detta göras med:

```r
install.packages("tidyverse")
```

## Output

Figurer sparas i `figures/`.

## Rapport

[Öppna rapporten](https://henrikanderss0n.github.io/R-programmering-forsakringsanalys/report.html)