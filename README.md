# 🍽️ FDA Food Events — Analyse SQL avec sous-requêtes

> **Google Data Analytics Certificate** — Coursera  
> Module : SQL avancé · Thème : Sous-requêtes (Subqueries)  
> Plateforme : Google BigQuery

---

## 📋 Contexte

Dans le cadre de la certification Google Data Analyst sur Coursera, ce TP explore l'utilisation des **sous-requêtes SQL** appliquées à un jeu de données réel de santé publique.

**Scénario :** En tant qu'analyste de données junior pour un fabricant multinational de produits alimentaires, l'objectif est de prioriser les secteurs industriels à risque en analysant les rapports d'événements alimentaires fournis par la FDA (Food and Drug Administration).

---

## 🎯 Objectifs

- Identifier les **industries alimentaires** générant le plus grand nombre de plaintes
- Filtrer les incidents ayant conduit à des **hospitalisations**
- Utiliser des **sous-requêtes imbriquées** pour affiner les analyses

---

## 🗃️ Dataset

| Propriété | Valeur |
|---|---|
| Source | Google BigQuery Public Data |
| Table | `bigquery-public-data.fda_food.food_events` |
| Domaine | Santé publique / Sécurité alimentaire |

---

## 🔍 Requêtes

### Requête 1 — Top 10 des industries avec le plus de plaintes

Agrégation simple pour obtenir un premier panorama des secteurs les plus signalés.

```sql
SELECT
  products_industry_name,
  COUNT(report_number) AS nombre_de_plaintes
FROM `bigquery-public-data.fda_food.food_events`
GROUP BY products_industry_name
ORDER BY nombre_de_plaintes DESC
LIMIT 10;
```

### Requête 2 — Industries du top 10 liées à des hospitalisations

Sous-requête dans une clause `WHERE … IN` pour croiser les deux critères : volume de plaintes **et** présence d'hospitalisations.

```sql
SELECT
  products_industry_name,
  COUNT(report_number) AS nombre_d_hospitalisation
FROM `bigquery-public-data.fda_food.food_events`
WHERE products_industry_name IN
  (
    SELECT products_industry_name
    FROM `bigquery-public-data.fda_food.food_events`
    GROUP BY products_industry_name
    ORDER BY COUNT(report_number) DESC
    LIMIT 10
  )
  AND outcomes LIKE '%Hospitalization%'
GROUP BY products_industry_name
ORDER BY nombre_d_hospitalisation DESC;
```

---

## 🧠 Concepts clés utilisés

| Clause / Opérateur | Rôle |
|---|---|
| `SELECT` | Sélection des colonnes à afficher |
| `COUNT()` | Comptage des rapports |
| `GROUP BY` | Regroupement par secteur industriel |
| `ORDER BY … DESC` | Tri décroissant |
| `LIMIT` | Restriction du nombre de résultats |
| `WHERE … IN (subquery)` | Filtrage via sous-requête |
| `AND` | Condition supplémentaire |
| `LIKE '%…%'` | Recherche de motif dans une chaîne |

---

## 📁 Structure du repo

```
├── fda_food_subqueries.sql   # Requêtes SQL commentées
└── README.md                 # Documentation du projet
```

---

## 🚀 Reproduire les analyses

1. Ouvrir [Google BigQuery](https://console.cloud.google.com/bigquery)
2. Créer un nouveau projet (si nécessaire)
3. Copier-coller les requêtes depuis `fda_food_subqueries.sql`
4. Exécuter et explorer les résultats

---

*Réalisé dans le cadre du [Google Data Analytics Professional Certificate](https://www.coursera.org/professional-certificates/google-data-analytics) sur Coursera.*
