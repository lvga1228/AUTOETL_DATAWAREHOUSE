MERGE INTO SOC.O_CONS AS T
USING (
    SELECT
        C.ID_CONSULT                         AS CONS_ID,
        RP_STFF.PART_ID                     AS STFF_ID,
        RP_PAT.PART_ID                      AS PATN_ID,
        C.ID_TRAITEMENT                     AS TRET_ID,
        C.TS_DEBUT_CONSULT                  AS CONS_STRT_DTTM,
        C.TS_FIN_CONSULT                    AS CONS_END_DTTM,
        C.POIDS_PATIENT                     AS PATN_WEGH,
        C.TEMP_PATIENT                      AS PATN_TEMP,
        C.UNIT_TEMP                         AS TEMP_UNIT,
        C.TENSION_PATIENT                   AS BLD_PRSS,
        C.DSC_PATHO                         AS PATH_DSC,
        CASE UPPER(C.INDIC_DIABETE)
            WHEN 'OUI' THEN 1
            WHEN 'TRUE' THEN 1
            ELSE 0 END                     AS DIBT_IND,
        CASE UPPER(C.INDIC_HOSPI)
            WHEN 'OUI' THEN 1
            WHEN 'TRUE' THEN 1
            ELSE 0 END                     AS HOSP_IND,
        12345                              AS EXEC_ID
    FROM WRK.WRK_CONSULTATION C
    JOIN SOC.R_PART RP_STFF 
      ON C.ID_PERSONNEL = RP_STFF.SRC_ID 
     AND RP_STFF.SRC_TYP != 'PATIENT'
    JOIN SOC.R_PART RP_PAT  
      ON C.ID_PATIENT = RP_PAT.SRC_ID  
     AND RP_PAT.SRC_TYP = 'PATIENT'
) AS S
ON T.CONS_ID = S.CONS_ID

WHEN NOT MATCHED THEN
  INSERT (
    CONS_ID, STFF_ID, PATN_ID, TRET_ID,
    CONS_STRT_DTTM, CONS_END_DTTM,
    PATN_WEGH, PATN_TEMP, TEMP_UNIT,
    BLD_PRSS, PATH_DSC, DIBT_IND, HOSP_IND,
    EXEC_ID
  )
  VALUES (
    S.CONS_ID, S.STFF_ID, S.PATN_ID, S.TRET_ID,
    S.CONS_STRT_DTTM, S.CONS_END_DTTM,
    S.PATN_WEGH, S.PATN_TEMP, S.TEMP_UNIT,
    S.BLD_PRSS, S.PATH_DSC, S.DIBT_IND, S.HOSP_IND,
    S.EXEC_ID
  );
