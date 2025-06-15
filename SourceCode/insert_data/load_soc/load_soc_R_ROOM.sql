MERGE INTO SOC.R_ROOM AS target
USING (
    SELECT
        NO_CHAMBRE     AS ROOM_NUM,
        NOM_CHAMBRE    AS ROOM_NAME,
        NO_ETAGE       AS FLOR_NUM,
        NOM_BATIMENT   AS BULD_NAME,
        TYPE_CHAMBRE   AS ROOM_TYP,
        PRIX_JOUR      AS ROOM_DAY_RATE,
        DT_CREATION    AS CRTN_DT,
        12345          AS EXEC_ID
    FROM WRK.WRK_CHAMBRE
) AS source
ON target.ROOM_NUM = source.ROOM_NUM

WHEN NOT MATCHED THEN
    INSERT (
        ROOM_NUM, ROOM_NAME, FLOR_NUM,
        BULD_NAME, ROOM_TYP, ROOM_DAY_RATE,
        CRTN_DT, EXEC_ID
    )
    VALUES (
        source.ROOM_NUM, source.ROOM_NAME, source.FLOR_NUM,
        source.BULD_NAME, source.ROOM_TYP, source.ROOM_DAY_RATE,
        source.CRTN_DT, source.EXEC_ID
    );
