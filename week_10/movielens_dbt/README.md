# MovieLens dbt – Week 10

Projekt pre PostgreSQL. Staging číta sedem tabuliek zo schémy `bronze`, marts tvoria štyri dimenzie a tabuľku hodnotení, reporting počíta počet a priemer hodnotení po filmoch.

## Spustenie v PowerShelli

1. V PostgreSQL priprav databázu s tabuľkami `bronze` z Week 9. Ak už sú naplnené, použi existujúce dáta. Ak začínaš od nuly, vytvor databázu `movielens_elt`, skopíruj CSV z `week_6/MovieLens` do priečinka `data` a z jeho nadradeného priečinka spusti `psql -U postgres -d movielens_elt -f load_bronze.sql`. Loader používaj na novej databáze.
2. V priečinku s týmto README nainštaluj adaptér príkazom `python -m pip install dbt-postgres`.
3. Skopíruj `profiles.example.yml` ako `profiles.yml` do priečinka projektu. Uprav používateľa, port a názov databázy podľa svojho PostgreSQL. Používateľ musí vedieť čítať `bronze` a vytvárať cieľové schémy.
4. Spusti:

```powershell
$env:MOVIELENS_DB_PASSWORD = Read-Host "Heslo PostgreSQL"
dbt debug --profiles-dir .
dbt build --profiles-dir .
```

dbt v tomto profile pridá k názvom schém prefix `movielens_`. Výsledok si môžeš pozrieť v PostgreSQL:

```sql
SELECT *
FROM movielens_reporting.rpt_movie_ratings
ORDER BY rating_count DESC, movie_id
LIMIT 10;
```

`fact_rating` má jeden riadok na hodnotenie. `rating_count` je celkový počet hodnotení daného filmu, opakovaný pri každom hodnotení. Report počíta riadky cez `COUNT(*)`. Hodnotenie 4 z 5 predstavuje 80 %. Kľúče `date_id` a `time_id` používajú vo fakte aj v dimenziách rovnaké formáty YYYYMMDD a HHMMSS.
