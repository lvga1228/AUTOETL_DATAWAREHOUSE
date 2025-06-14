COPY INTO STG.STG_TRAITEMENT (
    ID_TRAITEMENT, CD_MEDICAMENT, CATG_MEDICAMENT,
    MARQUE_FABRI, QTE_MEDICAMENT, DSC_POSOLOGIE,
    ID_CONSULT, TS_CREATION_TRAITEMENT
)
FROM (
    SELECT
        $2::INTEGER,                                   -- ID_TRAITEMENT
        $3::INTEGER,                                   -- CD_MEDICAMENT
        $4::STRING,                                    -- CATG_MEDICAMENT
        $5::STRING,                                    -- MARQUE_FABRI
        $6::STRING,                                    -- QTE_MEDICAMENT（带单位）
        $7::STRING,                                    -- DSC_POSOLOGIE
        $8::INTEGER,                                   -- ID_CONSULT
        TO_TIMESTAMP($9, 'YYYY-MM-DD-HH24-MI-SS')      -- TS_CREATION_TRAITEMENT
    FROM @PROJETNF26.PUBLIC.MY_STAGE
)
FILE_FORMAT = (
    TYPE = 'CSV'
    FIELD_DELIMITER = ';'
    SKIP_HEADER = 1
    NULL_IF = ('NULL')
)
PATTERN = '.*TRAITEMENT_{{DATE}}.txt'
ON_ERROR = 'CONTINUE';
