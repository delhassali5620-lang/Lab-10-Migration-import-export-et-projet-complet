--Étape 1 – Préparation des environnements
CREATE DATABASE universite_dev CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE universite_prod CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

--Étape 2 – Export/Import complet avec mysqldump
mysqldump -u root -p \
  --routines --triggers --events \
  --single-transaction \
  universite_dev > universite_dev_full.sql

mysql -u root -p universite_prod < universite_dev_full.sql

--Étape 3 – Export/Import partiel et filtres
mysqldump -u root -p --no-data universite_dev > schema_dev.sql
mysqldump -u root -p --no-create-info universite_dev ETUDIANT > data_etudiants.sql
mysql -u root -p universite_prod < schema_dev.sql
mysql -u root -p universite_prod < data_etudiants.sql

--Étape 4 – Sauvegarde parallèle avec mysqlpump
mysqlpump -u root -p \
  --exclude-databases=mysql,sys,performance_schema \
  --default-parallelism=4 \
  universite_dev > universite_dev_pump.sql
--Étape 5 – CSV via SELECT … INTO OUTFILE / LOAD DATA INFILE
SELECT * 
INTO OUTFILE '/var/lib/mysql-files/inscriptions.csv'
FIELDS TERMINATED BY ',' 
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
FROM INSCRIPTION;
CREATE TABLE inscriptions_csv LIKE INSCRIPTION;
LOAD DATA INFILE '/var/lib/mysql-files/inscriptions.csv'
  INTO TABLE inscriptions_csv
  FIELDS TERMINATED BY ',' 
  OPTIONALLY ENCLOSED BY '"' 
  LINES TERMINATED BY '\n';
--Étape 6 – Clonage et migration avec MySQL Shell
\connect root@localhost
dba.cloneDatabase('root@localhost:3306/universite_dev', 'root@localhost:3306/universite_prod', { threads:4 });
--Étape 8 – Synchronisation incrémentale
mysqldump -u root -p universite_dev INSCRIPTION \
  --where="date_inscription > '2025-01-01'" > recent_ins.sql

mysql -u root -p universite_prod < recent_ins.sql

--Étape 9 – Automatisation par script
#!/bin/bash
# Dump complet
mysqldump -u root -p"$MYSQL_PWD" --single-transaction universite_dev > dump.sql
# Import en prod
mysql -u root -p"$MYSQL_PWD" universite_prod < dump.sql
# Sauvegarde CSV des inscriptions
mysql -u root -p"$MYSQL_PWD" -e "
  SELECT * INTO OUTFILE '/tmp/ins.csv' FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '\"' LINES TERMINATED BY '\n' FROM universite_dev.INSCRIPTION;
"
echo "Migration et export CSV terminés."
