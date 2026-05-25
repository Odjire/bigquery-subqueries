-- ============================================================
-- Projet   : Analyse des événements alimentaires FDA
-- Source   : bigquery-public-data.fda_food.food_events
-- Auteur   : Google Data Analytics Certificate – Coursera
-- Thème    : Utilisation des sous-requêtes (subqueries) en SQL
-- ============================================================


-- ============================================================
-- REQUÊTE 1 : Top 10 des industries avec le plus de plaintes
-- ============================================================
-- Objectif : identifier les secteurs alimentaires qui génèrent
-- le plus grand volume de rapports d'incidents (plaintes).
-- Technique : agrégation simple avec COUNT, GROUP BY et ORDER BY.

SELECT
  products_industry_name,
  COUNT(report_number) AS nombre_de_plaintes
FROM `bigquery-public-data.fda_food.food_events`
GROUP BY products_industry_name
ORDER BY nombre_de_plaintes DESC
LIMIT 10;

-- Note :
--   GROUP BY  → regroupe les résultats par secteur industriel
--   ORDER BY … DESC → classe du plus grand au plus petit
--   LIMIT 10  → conserve uniquement le top 10


-- ============================================================
-- REQUÊTE 2 : Industries du top 10 liées à des hospitalisations
-- ============================================================
-- Objectif : parmi les 10 industries les plus plaignantes,
-- identifier celles dont les incidents ont conduit à une hospitalisation.
-- Technique : sous-requête (subquery) dans une clause WHERE … IN.

SELECT
  products_industry_name,
  COUNT(report_number) AS nombre_d_hospitalisation
FROM `bigquery-public-data.fda_food.food_events`
WHERE products_industry_name IN
  (
    -- Sous-requête : récupère les 10 industries les plus signalées
    SELECT
      products_industry_name
    FROM `bigquery-public-data.fda_food.food_events`
    GROUP BY products_industry_name
    ORDER BY COUNT(report_number) DESC
    LIMIT 10
  )
  AND outcomes LIKE '%Hospitalization%'   -- filtre sur les hospitalisations
GROUP BY products_industry_name
ORDER BY nombre_d_hospitalisation DESC;

-- Note :
--   WHERE … IN (sous-requête) → restreint les lignes aux industries
--     présentes dans le résultat de la sous-requête
--   AND LIKE '%Hospitalization%' → ne conserve que les événements
--     dont le champ "outcomes" contient le mot "Hospitalization"
--   La requête externe regroupe et classe les résultats finaux
