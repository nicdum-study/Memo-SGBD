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
--
--
--01 Liste de tous les prénoms féminins classés par ordre alphabétique
--
-- => 372 prénoms 
SELECT DISTINCT prenomP AS `prénoms féminins`
FROM personnes
WHERE sexeP = "F"
ORDER BY prenomP ASC;

-- 02 Liste de toutes les femmes mesurant 2 m ou plus
-- de la plus grande à la plus petite
-- nom en majuscule, prénom, pays, taille en mètre (2.00)
--
-- => 15 femmes de 2.26 jusque 2.00 
SELECT nomP AS `Nom`, prenomP AS `Prénom`, paysP AS `Pays`, CONCAT (ROUND(tailleP / 100, 2), " m") AS `taille en mètre`
FROM personnes
WHERE sexeP = "F" AND tailleP >= 200
ORDER BY tailleP DESC;

-- 03 Pour tous: nom, prénom, sexe, IMC (avec 2 décimales)
-- IMC= masse(kg) / taille(m)²
-- classés par IMC croissant
--
-- => 1200 résultats de 0.78 jusque 91.15
SELECT nomP AS `Nom`, prenomP AS `Prénom`, sexeP AS `Sexe`, ROUND(masseP / ((tailleP / 100) * (tailleP / 100)), 2) AS `IMC`
FROM personnes
ORDER BY `IMC` ASC;

-- 04 Liste des personnes qui sont en danger (IMC < 14 ou > 40)
--    nom, prénom, sexe, IMC (avec 2 décimales)
-- classés par IMC croissant
--
-- => ??? 212 résultats
SELECT nomP AS `Nom`, prenomP AS `Prénom`, sexeP AS `Sexe`, ROUND(masseP / ((tailleP / 100) * (tailleP / 100)), 2) AS `IMC`
FROM personnes
WHERE ROUND(masseP / ((tailleP / 100) * (tailleP / 100)), 2) NOT BETWEEN 14 AND 40
ORDER BY `IMC` ASC;

-- ------------------------------------------------------------------
-- ------------------------------------------------------------------
-- 05 pour chaque pays:
--  nom du pays, nb pers, taille minimale, taille maximale, taille moyenne
--  classé du plus peuplé au moins peuplé
SELECT paysP AS `Pays`, COUNT(idP) AS `Nbre de personnes`, MIN(tailleP) AS `Taille min`, MAX(tailleP) AS `Taille max`, ROUND(AVG(tailleP), 2) AS `Taille moyenne`
FROM personnes
GROUP BY paysP
ORDER BY `Nbre de personnes` DESC;

-- 06 pour chaque pays:
--  nom du pays, IMC moyen
SELECT paysP AS `Pays`, ROUND(AVG(masseP / ((tailleP / 100) * (tailleP / 100))), 2) AS `IMC moyen`
FROM personnes
GROUP BY paysP;

-- 07 pour chaque pays:
--  nom du pays, nombre de géants (>= 2m)
SELECT paysP AS `Pays`, COUNT(idP) AS `Nbre de géants`
FROM personnes
WHERE tailleP >= 200
GROUP BY paysP;

-- 08 Nombre d'hommes et nombre de femmes dans chaque pays
SELECT paysP, COUNT(IF(sexeP = "M", 1, NULL)) AS `Nbre d'hommes`, COUNT(IF(sexeP = "F", 1, NULL)) AS `Nbre de femmes`
FROM personnes
GROUP BY paysP;

-- 09 Combien de fois apparait chaque prénom féminin ?
SELECT prenomP AS `Prénom féminin`, COUNT(idP) AS `Nbre d'occurrences`
FROM personnes
WHERE sexeP = "F"
GROUP BY prenomP;

-- 10 Quel est le prénom féminin le plus répandu ?
SELECT prenomP AS `Prénom féminin`, COUNT(idP) AS `Nbre d'occurrences`
FROM personnes
WHERE sexeP = "F"
GROUP BY prenomP
ORDER BY `Nbre d'occurrences` DESC
LIMIT 1;

-- 11 Combien de villes différentes y-a-t-il dans chaque pays ? 
SELECT paysP AS `Pays`, COUNT(DISTINCT villeP) AS `Nbre de villes`
FROM personnes
GROUP BY paysP;

-- 12 liste des pays + nombre de femmes
SELECT paysP AS `Pays`, COUNT(IF(sexeP = "F", 1, NULL)) AS `Nbre de femmes`
FROM personnes
GROUP BY paysP;

-- 13 Liste des pays qui ont plus de 150 femmes
SELECT paysP AS `Pays`, COUNT(IF(sexeP = "F", 1, NULL)) AS `Nbre de femmes`
FROM personnes
GROUP BY paysP
HAVING `Nbre de femmes` >= 150;

-- 14 Liste des pays dont la plus grande personne mesure moins de 230cm
SELECT paysP AS `Pays`, MAX(tailleP) AS `Taille max`
FROM personnes
GROUP BY paysP
HAVING `Taille max` < 230;

-- 15 liste des villes avec un seul habitant
--  ville, pays
--  classées par pays
SELECT villeP AS `Ville`, paysP AS `Pays`
FROM personnes
GROUP BY villeP
HAVING COUNT(idP) = 1
ORDER BY paysP ASC, villeP ASC;

------------------------------------------------------------------------------------
------------------------------------------------------------------------------------
-- 16 liste des homonymes (même nom et même prénom)
SELECT nomP AS `Nom`, prenomP AS `Prénom`, COUNT(idP) AS `Nbre d'occurrences`
FROM personnes
GROUP BY nomP, prenomP
HAVING COUNT(idP) > 1;
