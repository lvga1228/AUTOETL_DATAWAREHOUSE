USE WAREHOUSE COMPUTE_WH;

COPY INTO STG_PATIENT (
    ID_PATIENT, NOM_PATIENT, PRENOM_PATIENT,
    DT_NAISS, VILLE_NAISS, PAYS_NAISS,
    NUM_SECU, IND_PAYS_NUM_TELP, NUM_TELEPHONE,
    NUM_VOIE, DSC_VOIE, CMPL_VOIE,
    CD_POSTAL, VILLE, PAYS,
    TS_CREATION_PATIENT, TS_MAJ_PATIENT
)
FROM (
    SELECT
        $2::INTEGER,                                   -- ID_PATIENT
        $3::STRING,                                    -- NOM_PATIENT
        $4::STRING,                                    -- PRENOM_PATIENT
        TO_DATE($5, 'YYYY-MM-DD'),                     -- DT_NAISS
        $6::STRING,                                    -- VILLE_NAISS
        $7::STRING,                                    -- PAYS_NAISS
        $8::STRING,                                    -- NUM_SECU
        $9::STRING,                                    -- IND_PAYS_NUM_TELP
        $10::STRING,                                   -- NUM_TELEPHONE
        $11::SMALLINT,                                 -- NUM_VOIE
        $12::STRING,                                   -- DSC_VOIE
        $13::STRING,                                   -- CMPL_VOIE
        $14::STRING,                                   -- CD_POSTAL
        $15::STRING,                                   -- VILLE
        $16::STRING,                                   -- PAYS
        TO_TIMESTAMP($17, 'YYYY-MM-DD-HH24-MI-SS'),    -- TS_CREATION_PATIENT
        TO_TIMESTAMP($18, 'YYYY-MM-DD-HH24-MI-SS')     -- TS_MAJ_PATIENT
    FROM @MY_STAGE
)
FILE_FORMAT = (
    TYPE = 'CSV'
    FIELD_DELIMITER = ';'
    SKIP_HEADER = 1
    NULL_IF = ('NULL')
)
PATTERN = '.*PATIENT2024(0429|0430|050[0-8])\\.txt'
ON_ERROR = 'CONTINUE';
