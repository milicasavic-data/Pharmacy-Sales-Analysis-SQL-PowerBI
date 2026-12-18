# Analiza Poslovanja Lanca Apoteka (SQL + Power Query + Power BI)

## Pregled projekta
Cilj ovog projekta je analiza prodaje po gradovima i pojedinačnim apotekama, praćenje prosečne vrednosti računa i strukture artikala, uz prethodno čišćenje sirovih podataka u Power Query-ju.

![Apoteke Dashboard](Apoteke_Dashboard.png)

## Korišćeni alati i veštine
* **Power Query (ETL):** Čišćenje prljavih podataka (brisanje duplikata i praznih redova, standardizacija teksta, zamena `null` vrednosti, konverzija tipova podataka).
* **SQL:** Višestruko spajanje tabela (`INNER JOIN`), filtriranje zbirnih vrednosti (`GROUP BY` + `HAVING`) i rangiranje objekata (`RANK() OVER`).
* **Power BI & DAX:** Izrada modela podataka, interaktivni filteri, vremenska analiza prodaje, DAX mere (`CALCULATE`, `DIVIDE`, `ALL`, `RANKX`) i izvoz u PDF.

## Ključni poslovni zaključci
1. **Visoka koncentracija prometa u jednom gradu:** Grad **Bor** donosi skoro tri četvrtine ukupnog prometa (**74,93%**), pri čemu apoteka *Novi Grad* sama ostvaruje **44,46%** ukupne prodaje.
2. **Velika razlika u vrednosti korpe:** Kupci u Boru ostvaruju znatno veće pojedinačne račune (prosek u *Novom Gradu* iznosi **7.417 RSD**), dok u Negotinu i Zaječaru dominiraju manji računi (prosek u *Fontani* je **2.325 RSD**).
3. **Poslovne preporuke:** Uvođenje akcijskih paketa za podizanje prosečne vrednosti računa u Negotinu i Zaječaru, uz pojačano praćenje zaliha u apoteci *Novi Grad* u Boru radi sprečavanja nestašica.

## Sadržaj repozitorijuma
* `Apoteke_Upiti.sql` — SQL upiti korišćeni za analizu prometa po gradovima, kategorija i rangiranje apoteka.
* Power BI (`.pbix`), Excel (`.xlsx`) i izveštaj u `.pdf` formatu.
