-- Active: 1668692381067@@127.0.0.1@3306@population2026
/*
 Soit la table `personnes`
 `idP` int(10) UNSIGNED NOT NULL,
 `nomP` varchar(50) NOT NULL,
 `prenomP` varchar(50) NOT NULL,
 `sexeP` enum('M','F') DEFAULT NULL,
 `dnaissP` date DEFAULT NULL,
 `villeP` varchar(50) DEFAULT NULL,
 `paysP` varchar(50) DEFAULT NULL,
 `tailleP` int(10) UNSIGNED DEFAULT NULL,
 `masseP` int(10) UNSIGNED DEFAULT NULL
 */
--01 Liste de tous les prénoms féminins classés par ordre alphabétique
--
-- => 372 prénoms 
SELECT
  DISTINCT prenomP AS `prénoms féminins`
FROM
  personnes
WHERE
  sexeP = 'F'
ORDER BY
  prenomP ASC;


-- 02 Liste de toutes les femmes mesurant 2 m ou plus
-- de la plus grande à la plus petite
-- nom en majuscule, prénom, pays, taille en mètre (2.00)
--
-- => 15 femmes de 2.26 jusque 2.00 
SELECT
  UPPER(nomP) AS `nom`,
  prenomP AS `prénom`,
  ROUND(tailleP / 100, 2) AS `taille`
FROM
  personnes
WHERE
  sexeP = 'F'
  AND tailleP >= 200
ORDER BY
  tailleP DESC;


-- 03 Pour tous: nom, prénom, sexe, IMC (avec 2 décimales)
-- IMC= masse(kg) / taille(m)²
-- classés par IMC croissant
--
-- => 1200 résultats de 0.78 jusque 91.15
SELECT
  nomP AS `nom`,
  prenomP AS `prénom`,
  sexeP AS `sexe`,
  ROUND(masseP / ((tailleP / 100) * (tailleP / 100)), 2) AS `IMC`
FROM
  personnes
ORDER BY
  `IMC` ASC;


SELECT
  nomP AS `nom`,
  prenomP AS `prénom`,
  sexeP AS `sexe`,
  ROUND(masseP / POWER(tailleP / 100, 2), 2) AS `IMC`
FROM
  personnes
ORDER BY
  `IMC` ASC;


-- 04 Liste des personnes qui sont en danger (IMC < 14 ou >40)
--    nom, prénom, sexe, IMC (avec 2 décimales)
-- classés par IMC croissant
--
-- => ??? résultats
SELECT
  nomP AS `nom`,
  prenomP AS `prénom`,
  sexeP AS `sexe`,
  ROUND(masseP / POWER(tailleP / 100, 2), 2) AS `IMC`
FROM
  personnes
WHERE
  ROUND(masseP / POWER(tailleP / 100, 2), 2) NOT BETWEEN 14 AND 40
ORDER BY
  `IMC` ASC;


-- ------------------------------------------------------------------
-- ------------------------------------------------------------------
-- 05 pour chaque pays:
--  nom du pays, nb pers, taille minimale, taille maximale, taille moyenne
--  classé du plus peuplé au moins peuplé
SELECT
  paysP AS `nom du pays`,
  COUNT(idP) AS `nb de personnes`,
  MIN(tailleP) AS `taille minimale`,
  MAX(tailleP) AS `taille maximale`,
  AVG(tailleP) AS `taille moyenne`
FROM
  personnes
GROUP BY
  paysP
ORDER BY
  `nb de personnes` DESC;


-- 06 pour chaque pays:
--  nom du pays, IMC moyen
SELECT
  paysP AS `nom du pays`,
  ROUND(AVG(masseP / POWER(tailleP / 100, 2)), 2) AS `IMC moyen`
FROM
  personnes
GROUP BY
  paysP;


-- 07 pour chaque pays:
--  nom du pays, nombre de géants (>= 2m)
SELECT
  paysP AS `nom du pays`,
  COUNT(idP) AS `nb géants`,
  MIN(tailleP) AS `plus petit des géants`
FROM
  personnes
WHERE
  tailleP >= 200
GROUP BY
  paysP;


-- 08 Nombre d'hommes et nombre de femmes dans chaque pays
--
SELECT
  paysP,
  sexeP,
  COUNT(idP)
FROM
  personnes
GROUP BY
  paysP,
  sexeP;


SELECT
  paysP,
  COUNT(IF(sexeP = "M", 1, NULL)) AS `nb Ho`,
  COUNT(IF(sexeP = "F", 1, NULL)) AS `nb Fe`
FROM
  personnes
GROUP BY
  paysP;


SELECT
  paysP,
  SUM(IF(sexeP = "M", 1, 0)) AS `nb Ho`,
  SUM(IF(sexeP = "F", 1, 0)) AS `nb Fe`
FROM
  personnes
GROUP BY
  paysP;


SELECT
  paysP,
  COUNT(
    CASE
      WHEN sexeP = "M" THEN 1
    END
  ) AS `nb Ho`,
  COUNT(
    CASE
      WHEN sexeP = "F" THEN 1
    END
  ) AS `nb Fe`
FROM
  personnes
GROUP BY
  paysP;


SELECT
  paysP,
  SUM(
    CASE
      WHEN sexeP = "M" THEN 1
      ELSE 0
    END
  ) AS `nb Ho`,
  SUM(
    CASE
      WHEN sexeP = "F" THEN 1
      ELSE 0
    END
  ) AS `nb Fe`
FROM
  personnes
GROUP BY
  paysP;


-- 09 Combien de fois apparait chaque prénom féminin ?
SELECT
  prenomP,
  COUNT(idP)
FROM
  personnes
WHERE
  sexeP = "F"
GROUP BY
  prenomP;


-- 10 Quel est le prénom féminin le plus répandu ?
SELECT
  prenomP
FROM
  personnes
WHERE
  sexeP = "F"
GROUP BY
  prenomP
ORDER BY
  COUNT(idP) DESC
LIMIT
  1;


-- 10bis Quelles sont les personnes dont le prénom est le prénom féminin le plus répandu ?
SELECT
  *
FROM
  personnes
WHERE
  prenomP = (
    SELECT
      prenomP
    FROM
      personnes
    WHERE
      sexeP = "F"
    GROUP BY
      prenomP
    ORDER BY
      COUNT(idP) DESC
    LIMIT
      1
  );


-- 11 Combien de villes différentes y-a-t-il dans chaque pays ? 
SELECT
  paysP,
  COUNT(DISTINCT villeP)
FROM
  personnes
GROUP BY
  paysP;


-- 12 liste des pays + nombre de femmes
SELECT
  paysP,
  COUNT(idP)
FROM
  personnes
WHERE
  sexeP = "F"
GROUP BY
  paysP;


-- 13 Liste des pays qui ont plus de 150 femmes
SELECT
  paysP,
  COUNT(idP)
FROM
  personnes
WHERE
  sexeP = "F"
GROUP BY
  paysP
HAVING
  COUNT(idP) >= 150;


-- 14 Liste des pays dont la plus grande personne mesure moins de 230cm
SELECT
  paysP,
  MAX(tailleP)
FROM
  personnes
GROUP BY
  paysP
HAVING
  MAX(tailleP) < 230;


-- 15 liste des villes avec un seul habitant
--  ville, pays
--  classées par pays
SELECT
  paysP,
  villeP
FROM
  personnes
GROUP BY
  villeP
HAVING
  COUNT(idP) = 1
ORDER BY
  paysP ASC,
  villeP ASC;


------------------------------------------------------------------------------------
------------------------------------------------------------------------------------
-- 16 liste des homonymes (même nom et même prénom)
SELECT
  nomP,
  prenomP,
  COUNT(idP)
FROM
  personnes
GROUP BY
  nomP,
  prenomP
HAVING
  COUNT (idP) > 1;
  