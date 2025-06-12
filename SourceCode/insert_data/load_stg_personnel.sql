USE WAREHOUSE COMPUTE_WH;

COPY INTO STG_PERSONNEL (
    ID_PERSONNEL, NOM_PERSONNEL, PRENOM_PERSONNEL,
    FONCTION_PERSONNEL, TS_DEBUT_ACTIVITE, TS_FIN_ACTIVITE,
    RAISON_FIN_ACTIVITE, TS_CREATION_PERSONNEL,
    TS_MAJ_PERSONNEL, CD_STATUT_PERSONNEL
)
FROM (
    SELECT
        $2::INTEGER,                                      -- ID_PERSONNEL
        $3::STRING,                                       -- NOM_PERSONNEL
        $4::STRING,                                       -- PRENOM_PERSONNEL
        $5::STRING,                                       -- FONCTION_PERSONNEL
        TO_TIMESTAMP(REPLACE($6, '-##-', '-00-'), 'YYYY-MM-DD-HH24-MI-SS'),  -- TS_DEBUT_ACTIVITE
        TO_TIMESTAMP(REPLACE($7, '-##-', '-00-'), 'YYYY-MM-DD-HH24-MI-SS'),  -- TS_FIN_ACTIVITE
        $8::STRING,                                       -- RAISON_FIN_ACTIVITE
        TO_TIMESTAMP($9, 'YYYY-MM-DD'),                   -- TS_CREATION_PERSONNEL
        TO_TIMESTAMP($10, 'YYYY-MM-DD'),                  -- TS_MAJ_PERSONNEL
        $11::STRING                                       -- CD_STATUT_PERSONNEL
    FROM @MY_STAGE
)
FILE_FORMAT = (
    TYPE = 'CSV'
    FIELD_DELIMITER = ';'
    SKIP_HEADER = 1
    NULL_IF = ('NULL')
)
PATTERN = '.*PERSONNEL_2024(0429|0430|050[0-8])\\.txt'
ON_ERROR = 'CONTINUE';
