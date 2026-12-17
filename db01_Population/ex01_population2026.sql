-- Active: 1668692381067@@127.0.0.1@3306
-- `personnes` (idP, nomP, prenomP, dnaissP, villeP, paysP, tailleP, masseP`)
--
-- 01 liste des personnes : nom, prénom, pays
--    classés par ordre alpahbétique
SELECT nomP AS `Nom`, prenomP AS `Prénom`, paysP AS `Pays`
FROM personnes
ORDER BY nomP ASC, prenomP ASC;

-- 02 liste des personnes : nom, prénom, date de naissance
--    classés par date de naissance
SELECT nomP AS `Nom`, prenomP AS `Prénom`, dnaissP AS `Date de naissance`
FROM personnes
ORDER BY dnaissP ASC;

-- 03 liste des français (paysP = FR): nom, prénom, date de naissance
--    classés par date de naissance
SELECT nomP AS `Nom`, prenomP AS `Prénom`, dnaissP AS `Date de naissance`
FROM personnes
WHERE paysP = "FR"
ORDER BY dnaissP ASC;

-- 04 liste des femmes françaises (paysP = FR): nom, prénom, date de naissance
--    classés par date de naissance
SELECT nomP AS `Nom`, prenomP AS `Prénom`, dnaissP AS `Date de naissance`
FROM personnes
WHERE paysP = "FR" AND sexeP = "F"
ORDER BY dnaissP ASC;

-- 05 Les 10 françaises (paysP = FR): nom, prénom, date de naissance
--    les plus jeunes
SELECT nomP AS `Nom`, prenomP AS `Prénom`, dnaissP AS `Date de naissance`
FROM personnes
WHERE paysP = "FR" AND sexeP = "F"
ORDER BY dnaissP DESC
LIMIT 10;

-- 06 liste des italiens (paysP = IT): nom, prénom, date de naissance
--    nés en 1961, classés par ordre alphabétique
SELECT nomP AS `Nom`, prenomP AS `Prénom`, dnaissP AS `Date de naissance`
FROM personnes
WHERE paysP = "IT" AND YEAR(dnaissP) = 1961
ORDER BY nomP ASC, prenomP ASC;

-- 07 liste des italiens et des espagnols (paysP = IT ou ES): nom, prénom, paysP, date de naissance
--    nés dans les années 70, classés par ordre alphabétique
SELECT nomP AS `Nom`, prenomP AS `Prénom`, paysP AS `Pays`, dnaissP AS `Date de naissance`
FROM personnes
WHERE paysP IN ("IT", "ES") AND YEAR(dnaissP) BETWEEN 1970 AND 1979
ORDER BY nomP ASC, prenomP ASC;

-- 08 les 7 plus grandes personnes : nom, prénom, sexe, pays, taille
SELECT nomP AS `Nom`, prenomP AS `Prénom`, sexeP AS `Sexe`, paysP AS `Pays`, tailleP AS `Taille`
FROM personnes
ORDER BY tailleP DESC
LIMIT 7;

-- 09 les 3 plus grands hommes : nom, prénom, sexe, pays, taille
SELECT nomP AS `Nom`, prenomP AS `Prénom`, sexeP AS `Sexe`, paysP AS `Pays`, tailleP AS `Taille`
FROM personnes
WHERE sexeP = "M"
ORDER BY tailleP DESC
LIMIT 3;

-- 10 les 3 plus grandes femmes : nom, prénom, sexe, pays, taille
SELECT nomP AS `Nom`, prenomP AS `Prénom`, sexeP AS `Sexe`, paysP AS `Pays`, tailleP AS `Taille`
FROM personnes
WHERE sexeP = "F"
ORDER BY tailleP DESC
LIMIT 3;

-- 11 les 5 plus grands hommes + les 5 plus grandes femmes : nom, prénom, sexe, pays, taille
-- requête 09 UNION requête 10
(
    SELECT nomP AS `Nom`, prenomP AS `Prénom`, sexeP AS `Sexe`, paysP AS `Pays`, tailleP AS `Taille`
    FROM personnes
    WHERE sexeP = "M"
    ORDER BY tailleP DESC
    LIMIT 5
)
UNION
(
    SELECT nomP AS `Nom`, prenomP AS `Prénom`, sexeP AS `Sexe`, paysP AS `Pays`, tailleP AS `Taille`
    FROM personnes
    WHERE sexeP = "F"
    ORDER BY tailleP DESC
    LIMIT 5
);

-- 12 liste des Français dont le nom commence par A : nom, prénom, taille
--    classé par ordre alphabétique
SELECT nomP AS `Nom`, prenomP AS `Prénom`, tailleP AS `Taille`
FROM personnes
WHERE paysP = "FR" AND nomP LIKE "A%"
ORDER BY nomP ASC, prenomP ASC;

-- 13 liste des personnes ayant des initiales doubles (A A, B B, C C...) : nom, prénom, taille
--    classé par ordre alphabétique
SELECT nomP AS `Nom`, prenomP AS `Prénom`, tailleP AS `Taille`
FROM personnes
WHERE LEFT(nomP, 1) = LEFT(prenomP, 1)
ORDER BY nomP ASC, prenomP ASC;

-- 14 liste des personnes : nom, prénom, taille en mètre (ex: 1.73 1.80 2.00)
--    classé par ordre alphabétique
SELECT nomP AS `Nom`, prenomP AS `Prénom`, CONCAT (ROUND(tailleP / 100, 2), " m") AS `taille en mètre`
FROM personnes
ORDER BY tailleP ASC, nomP ASC, prenomP ASC;
