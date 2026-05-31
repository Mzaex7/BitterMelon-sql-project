# BitterMelon

A relational database project modelling films and their reception — cast and crew,
box office, critic and user reviews — together with a custom rating system
(the *sweetness index* / *melonmeter*).

## Contents

| File | Description |
| --- | --- |
| [`bitter_melon.sql`](bitter_melon.sql) | Full MySQL script: schema, data, views, queries and stored procedures. |
| [`Project_report_bitter_melons.pdf`](Project_report_bitter_melons.pdf) | Project report (PDF). |
| [`Project_report_bitter_melons.docx`](Project_report_bitter_melons.docx) | Project report (Word). |

## Database overview

The schema (database name `BitterMelon`) is organised into five sections:

1. **Schema** — tables for `features` (films), cast (`feature_role`), crew
   (`feature_work`), `franchises`, `budget`, domestic / international gross,
   `genres`, critics and outlets, reviews, releases and platforms.
2. **Data** — populated reference and transactional data.
3. **Views** — derived metrics including `sweetness_index`, `melonmeter`,
   `feature_critic_metrics` and `movies_by_sweetness`.
4. **Queries** — example analytical queries.
5. **Procedures** — e.g. `RebrandPlatform`, `ChangeCriticOutlet`,
   `UpdateUserReview`, `GetTopRatedMoviesByYear`.

## Usage

Requires MySQL. The script drops and recreates the `BitterMelon` database, so
run it against a throwaway instance:

```bash
mysql -u <user> -p < bitter_melon.sql
```
