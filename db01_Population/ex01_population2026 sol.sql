-- Active: 1699953083285@@127.0.0.1@3306@population2023
-- `personnes` (idP, nomP, prenomP, dnaissP, villeP, paysP, tailleP, masseP`)
--
-- 01 liste des personnes : nom, prénom, pays
--    classés par ordre alpahbétique
SELECT
  nomP AS `nom`,
  prenomP AS `prénom`,
  paysP AS `pays`
FROM
  personnes
ORDER BY
  nomP ASC,
  prenomP ASC;

-- 02 liste des personnes : nom, prénom, date de naissance
--    classés par date de naissance
SELECT
  nomP AS `nom`,
  prenomP AS `prénom`,
  dnaissP AS `date de naissance`
FROM
  personnes
ORDER BY
  dnaissP ASC;

-- 03 liste des français (paysP = FR): nom, prénom, date de naissance
--    classés par date de naissance
SELECT
  nomP AS `nom`,
  prenomP AS `prénom`,
  dnaissP AS `date de naissance`
FROM
  personnes
WHERE
  paysP = "FR"
ORDER BY
  dnaissP ASC;

-- 04 liste des femmes françaises (paysP = FR): nom, prénom, date de naissance
--    classés par date de naissance
SELECT
  nomP AS `nom`,
  prenomP AS `prénom`,
  dnaissP AS `date de naissance`
FROM
  personnes
WHERE
  paysP = "FR"
  AND sexeP = "F"
ORDER BY
  dnaissP ASC;

-- 05 Les 10 françaises (paysP = FR): nom, prénom, date de naissance
--    les plus jeunes
SELECT
  nomP AS `nom`,
  prenomP AS `prénom`,
  dnaissP AS `date de naissance`
FROM
  personnes
WHERE
  paysP = "FR"
  AND sexeP = "F"
ORDER BY
  dnaissP DESC
LIMIT
  10;

-- 06 liste des italiens (paysP = IT): nom, prénom, date de naissance
--    nés en 1961, classés par ordre alphabétique
SELECT
  nomP AS `nom`,
  prenomP AS `prénom`,
  dnaissP AS `date de naissance`
FROM
  personnes
WHERE
  paysP = "IT"
  AND YEAR (dnaissP) = 1961
ORDER BY
  nomP ASC,
  prenomP ASC;

-- 07 liste des italiens et des espagnols (paysP = IT ou ES): nom, prénom, paysP, date de naissance
--    nés dans les années 70, classés par ordre alphabétique
SELECT
  nomP AS `nom`,
  prenomP AS `prénom`,
  paysP AS `pays`,
  dnaissP AS `date de naissance`
FROM
  personnes
WHERE
  (
    paysP = "IT"
    OR paysP = "ES"
  )
  AND (
    YEAR (dnaissP) >= 1970
    AND YEAR (dnaissP) <= 1979
  )
ORDER BY
  nomP ASC,
  prenomP ASC;

SELECT
  nomP AS `nom`,
  prenomP AS `prénom`,
  paysP AS `pays`,
  dnaissP AS `date de naissance`
FROM
  personnes
WHERE
  paysP IN ("IT", "ES")
  AND YEAR (dnaissP) BETWEEN 1970 AND 1979
ORDER BY
  nomP ASC,
  prenomP ASC;

-- 08 les 7 plus grandes personnes : nom, prénom, sexe, pays, taille
SELECT
  nomP AS `nom`,
  prenomP AS `prénom`,
  sexeP AS `sexe`,
  paysP AS `pays`,
  tailleP AS `taille en cm`
FROM
  personnes
ORDER BY
  tailleP DESC
limit
  7;

-- 09 les 3 plus grands hommes : nom, prénom, sexe, pays, taille
SELECT
  nomP AS `nom`,
  prenomP AS `prénom`,
  sexeP AS `sexe`,
  paysP AS `pays`,
  tailleP AS `taille en cm`
FROM
  personnes
WHERE
  sexeP = "M"
ORDER BY
  tailleP DESC
limit
  3;

-- 10 les 3 plus grandes femmes : nom, prénom, sexe, pays, taille
SELECT
  nomP AS `nom`,
  prenomP AS `prénom`,
  sexeP AS `sexe`,
  paysP AS `pays`,
  tailleP AS `taille en cm`
FROM
  personnes
WHERE
  sexeP = "F"
ORDER BY
  tailleP DESC
limit
  3;

-- 11 les 5 plus grands hommes + les 5 plus grandes femmes : nom, prénom, sexe, pays, taille
-- requête 09 UNION requête 10
(
  SELECT
    nomP AS `nom`,
    prenomP AS `prénom`,
    sexeP AS `sexe`,
    paysP AS `pays`,
    tailleP AS `taille en cm`
  FROM
    personnes
  WHERE
    sexeP = "M"
  ORDER BY
    tailleP DESC
  limit
    5
)
UNION
(
  SELECT
    nomP AS `nom`,
    prenomP AS `prénom`,
    sexeP AS `sexe`,
    paysP AS `pays`,
    tailleP AS `taille en cm`
  FROM
    personnes
  WHERE
    sexeP = "F"
  ORDER BY
    tailleP DESC
  limit
    5
);

-- 12 liste des Français dont le nom commence par A : nom, prénom, taille
--    classé par ordre alphabétique
SELECT
  nomP AS `nom`,
  prenomP AS `prénom`,
  tailleP AS `taille en cm`
FROM
  personnes
WHERE
  paysP = "FR"
  AND nomP LIKE "A%"
ORDER BY
  nomP ASC,
  prenomP ASC;

-- 13 liste des personnes ayant des initiales doubles (A A, B B, C C...) : nom, prénom, taille
--    classé par ordre alphabétique
SELECT
  nomP AS `nom`,
  prenomP AS `prénom`,
  tailleP AS `taille en cm`
FROM
  personnes
WHERE
  LEFT (nomP, 1) = LEFT (prenomP, 1)
ORDER BY
  nomP ASC,
  prenomP ASC;

-- 14 liste des personnes : nom, prénom, taille en mètre (ex: 1.73 1.80 2.00)
--    classé par ordre alphabétique
SELECT
  nomP AS `nom`,
  prenomP AS `prénom`,
  ROUND(tailleP / 100, 2) AS `taille en m`,
  CONCAT (ROUND(tailleP / 100, 2), " m") AS `taille en m`,
  CONCAT (
    FLOOR(tailleP / 100),
    "m",
    LPAD (tailleP MOD 100, 2, "0")
  ) AS `taille en m`,
  CONCAT (FLOOR(tailleP / 100), "m", RIGHT (tailleP, 2)) AS `taille en m`,
  REPLACE (ROUND(tailleP / 100, 2), ".", "m") AS `taille en m`
FROM
  personnes
ORDER BY
  tailleP ASC,
  nomP ASC,
  prenomP ASC;