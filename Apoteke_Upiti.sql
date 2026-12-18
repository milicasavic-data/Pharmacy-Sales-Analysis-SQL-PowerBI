-- 1. Ukupan promet po gradovima
SELECT 
    Apoteke.grad, 
    SUM(Artikli.prodajna_cena * Prodaja.komada) AS Ukupan_Promet
FROM Prodaja
INNER JOIN Apoteke ON Prodaja.apoteka_id = Apoteke.apoteka_id
INNER JOIN Artikli ON Prodaja.artikal_id = Artikli.artikal_id
GROUP BY Apoteke.grad
ORDER BY Ukupan_Promet DESC;

-- 2. Kategorije sa vise od 10 prodatih komada
SELECT 
    Artikli.kategorija, 
    SUM(Prodaja.komada) AS Ukupno_Komada
FROM Artikli
INNER JOIN Prodaja ON Artikli.artikal_id = Prodaja.artikal_id
GROUP BY Artikli.kategorija
HAVING SUM(Prodaja.komada) > 10;

-- 3. Rangiranje apoteka po ukupnom prometu
SELECT
    Apoteke.naziv,
    SUM(Artikli.prodajna_cena * Prodaja.komada) AS Uk_Promet,
    RANK() OVER (ORDER BY SUM(Artikli.prodajna_cena * Prodaja.komada) DESC) AS Rang_Prometa
FROM Prodaja
INNER JOIN Apoteke ON Prodaja.apoteka_id = Apoteke.apoteka_id
INNER JOIN Artikli ON Prodaja.artikal_id = Artikli.artikal_id
GROUP BY Apoteke.naziv;
