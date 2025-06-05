CREATE TABLE R_ROOM (
    ROOM_NUM INTEGER NOT NULL, -- Numéro de chambre,
    ROOM_NAME VARCHAR(20) NOT NULL, -- Nom de la chambre,
    FLOR_NUM BYTEINT, -- Numéro d'étage,
    BULD_NAME VARCHAR(20), -- Nom du batiment,
    ROOM_TYP VARCHAR(10), -- Type de chambre(simple, double),
    ROOM_DAY_RATE SMALLINT NOT NULL, -- Tarif journalier de la chambre,
    CRTN_DT DATE NOT NULL,-- Date de création de la chambre,
    EXEC_ID INTEGER NOT NULL, -- Identifiant de l'exécution,
    PRIMARY KEY (ROOM_NUM),
    FOREIGN KEY (EXEC_ID) REFERENCES T_SUIV_TRMT(EXEC_ID)
);

CREATE TABLE O_TRET (
    TRET_ID INTEGER NOT NULL, -- Identifiant du traitement,
    MEDC_ID INTEGER, -- Identifiant du médicament,
    MEDC_QTY SMALLINT, -- Quantité du médicament,
    DOSG_DSC VARCHAR(100) NOT NULL, -- Description de la posologie,
    CONS_ID INTEGER NOT NULL, -- Identifiant de la consultation,
    TRET_CRTN_DTTM TIMESTAMP(0) NOT NULL, -- Date heure de création du traitment,
    EXEC_ID INTEGER NOT NULL, -- Identifiant de l'exécution,
    PRIMARY KEY (TRET_ID),
    FOREIGN KEY (CONS_ID) REFERENCES O_CONS(CONS_ID),
    FOREIGN KEY (MEDC_ID) REFERENCES R_MEDC(MEDC_ID),
    FOREIGN KEY (EXEC_ID) REFERENCES T_SUIV_TRMT(EXEC_ID)
);

CREATE TABLE R_PART (
    PART_ID INTEGER NOT NULL, -- Identifiant du tiers,
    SRC_ID INTEGER NOT NULL, -- Identifiant source,
    SRC_TYP VARCHAR(50) NOT NULL, -- Type de l'identifiant,
    -- PART_ID INTEGER NOT NULL -- Identifiant du tiers,
    -- SRC_ID INTEGER NOT NULL -- Identifiant source,
    -- SRC_TYP VARCHAR(50) NOT NULL -- Type de l'identifiant,
    PRIMARY KEY (PART_ID)
);

CREATE TABLE O_INDV (
    -- PART_ID  INTEGER NOT NULL -- Identifiant de l'individu,
    -- INDV_NAME VARCHAR(100) NOT NULL -- Nom de l'individu,
    -- INDV_FIRS_NAME VARCHAR(100) NOT NULL -- Prénom de l'individu,
    -- INDV_STTS_CD VARCHAR(10) NOT NULL -- Statut de l'individu,
    -- CRTN_DTTM TIMESTAMP(0) NOT NULL -- Date heure de création de l'individu,
    -- UPDT_DTTM TIMESTAMP(0) NOT NULL -- Date heure de mise à jour de l'individu,
    -- EXEC_ID INTEGER NOT NULL -- Identifiant de l'exécution,
    PART_ID  INTEGER NOT NULL, -- Identifiant de l'individu,
    INDV_NAME VARCHAR(100) NOT NULL, -- Nom de l'individu,
    INDV_FIRS_NAME VARCHAR(100) NOT NULL, -- Prénom de l'individu,
    INDV_STTS_CD VARCHAR(10) NOT NULL, -- Statut de l'individu,
    CRTN_DTTM TIMESTAMP(0) NOT NULL, -- Date heure de création de l'individu,
    UPDT_DTTM TIMESTAMP(0) NOT NULL, -- Date heure de mise à jour de l'individu,
    BIRT_DT DATE, -- Date de naissance de l'individu,
    BIRT_CITY VARCHAR(100), -- Ville de naissance de l'individu,
    BIRT_CNTR VARCHAR(100), -- Pays de naissance de l'individu,
    SOCL_NUM VARCHAR(15), -- Numéro de sécurité sociale,
    EXEC_ID INTEGER NOT NULL, -- Identifiant de l'exécution,
    PRIMARY KEY (PART_ID),
    FOREIGN KEY (EXEC_ID) REFERENCES T_SUIV_TRMT(EXEC_ID)
);

CREATE TABLE O_STFF (
    PART_ID  INTEGER NOT NULL -- Identifiant du personnel,
    WORK_STRT_DTTM TIMESTAMP(0), NOT NULL -- Date heure de début d'activité à l'hopital,
    WORK_END_DTTM TIMESTAMP(0), -- Date heure de fin d'activité à l'hopital,
    WORK_END_RESN VARCHAR(100), -- Raison de la fin d'actvité,
    EXEC_ID INTEGER NOT NULL, -- Identifiant de l'exécution,
    PRIMARY KEY (PART_ID),
    FOREIGN KEY (EXEC_ID) REFERENCES T_SUIV_TRMT(EXEC_ID)
);

CREATE TABLE O_TELP (
    PART_ID  INTEGER NOT NULL,-- Identifiant de l'individu,
    CNTR_IND VARCHAR(5), -- Indicatif du pays,
    TELP_NUM VARCHAR(20) NOT NULL, -- Numéro de téléphone de l'individu,
    STRT_VALD_DTTM TIMESTAMP(0) NOT NULL, -- Date heure de début de validité,
    END_VALD_DTTM TIMESTAMP(0) NOT NULL, -- Date heure de fin de validité,
    EXEC_ID INTEGER NOT NULL, -- Identifiant de l'exécution,
    PRIMARY KEY (PART_ID , STRT_VALD_DTTM),
    FOREIGN KEY (EXEC_ID) REFERENCES T_SUIV_TRMT(EXEC_ID)
);

CREATE TABLE O_ADDR (
    PART_ID  INTEGER NOT NULL,-- Identifiant de l'individu,
    STRT_NUM VARCHAR(10) NOT NULL, -- Numéro de voie de l'adresse postale,
    STRT_DSC VARCHAR(250) NOT NULL,-- Libellé de voie de l'adresse postale,
    COMP_STRT VARCHAR(250), -- Complément d'adresse,
    POST_CD VARCHAR(10) NOT NULL, -- Code postal,
    CITY_NAME VARCHAR(100), -- Ville,
    CNTR_NAME VARCHAR(100), -- Pays,
    STRT_VALD_DTTM TIMESTAMP(0) NOT NULL, -- Date heure de début de validité,
    END_VALD_DTTM TIMESTAMP(0) NOT NULL, -- Date heure de fin de validité,
    EXEC_ID INTEGER NOT NULL, -- Identifiant de l'exécution,
    PRIMARY KEY (PART_ID , STRT_VALD_DTTM),
    FOREIGN KEY (EXEC_ID) REFERENCES T_SUIV_TRMT(EXEC_ID)
);

CREATE TABLE O_CONS (
    CONS_ID INTEGER NOT NULL, -- Identifiant de la consultation,
    STFF_ID INTEGER NOT NULL, -- Identifiant du personnel,
    PATN_ID INTEGER NOT NULL, -- Identifiant du patient,
    CONS_STRT_DTTM TIMESTAMP(0) NOT NULL, -- Date heure de début de la consultation,
    CONS_END_DTTM TIMESTAMP(0) NOT NULL, -- Date heure de fin de la consultation,
    PATN_WEGH INTEGER NOT NULL, -- Poids du patient,
    PATN_TEMP INTEGER, -- Température du patient,
    TEMP_UNIT VARCHAR(15), -- Unité de température,
    BLD_PRSS INTEGER,-- Tension du patient,
    PATH_DSC VARCHAR(250), -- Description de la pathologie,
    DIBT_IND BYTEINT, -- Positif au diabète ?,
    TRET_ID INTEGER,-- Identifiant du traitement,
    HOSP_IND BYTEINT, -- Consultation entrainant une hospitalisation ?,
    EXEC_ID INTEGER NOT NULL, -- Identifiant de l'exécution,
    PRIMARY KEY (CONS_ID),
    FOREIGN KEY (STFF_ID) REFERENCES R_PART(PART_ID),
    FOREIGN KEY (PATN_ID) REFERENCES R_PART(PART_ID),
    FOREIGN KEY (TRET_ID) REFERENCES O_TRET(TRET_ID),
    FOREIGN KEY (EXEC_ID) REFERENCES T_SUIV_TRMT(EXEC_ID)
);

CREATE TABLE O_HOSP (
    HOSP_ID INTEGER NOT NULL, -- Identifiant de l'hospitalisation,
    CONS_ID INTEGER NOT NULL, -- Identifiant de la consultation,
    ROOM_NUM SMALLINT NOT NULL, -- Numéro de chambre,
    HOSP_STRT_DTTM TIMESTAMP(0) NOT NULL, -- Date heure de début de l'hospitalisation,
    HOSP_END_DTTM TIMESTAMP(0) NOT NULL, -- Date heure de fin de l'hospitalisation,
    HOSP_FINL_RATE TIMESTAMP(0) NOT NULL, -- Cout de l'hospitalisation,
    STFF_ID INTEGER NOT NULL, -- Identifiant du personnel en charge de l'hospitalisation,
    EXEC_ID INTEGER NOT NULL, -- Identifiant de l'exécution,
    PRIMARY KEY (HOSP_ID),
    FOREIGN KEY (CONS_ID) REFERENCES O_CONS(CONS_ID),
    FOREIGN KEY (STFF_ID) REFERENCES R_PART(PART_ID),
    FOREIGN KEY (ROOM_NUM) REFERENCES R_ROOM(ROOM_NUM),
    FOREIGN KEY (EXEC_ID) REFERENCES T_SUIV_TRMT(EXEC_ID)
);

CREATE TABLE R_MEDC (
    MEDC_ID INTEGER NOT NULL, -- Identifiant du médicament,
    MEDC_CD VARCHAR(10) NOT NULL, -- Code du médicament,
    MEDC_NAME VARCHAR(250), -- Nom du médicament,
    MEDC_COND VARCHAR(100),-- Conditionnement du médicament,
    MEDC_CATG VARCHAR(100) NOT NULL, -- Catégorie de médicament,
    MANF_BRND VARCHAR(100) NOT NULL,-- Marque du fabricant du médicament,
    EXEC_ID INTEGER NOT NULL, -- Identifiant de l'exécution,
    PRIMARY KEY (MEDC_ID),
    FOREIGN KEY (EXEC_ID) REFERENCES T_SUIV_TRMT(EXEC_ID)
);

CREATE TABLE T_SUIV_TRMT (
    RUN_ID INTEGER NOT NULL, -- Identifiant du run,
    EXEC_ID INTEGER NOT NULL, -- Identifiant d'exécution du traitement,
    SCRPT_NAME VARCHAR(250) NOT NULL, -- Nom du script exécuté,
    EXEC_STRT_DTTM TIMESTAMP(0) NOT NULL, -- Date de début d'éxécution du script,
    EXEC_END_DTTM TIMESTAMP(0), -- Date de fin d'éxécution du script,
    EXEC_STTS_CD VARCHAR(10) NOT NULL, -- Code statut de l'exécution,
    PRIMARY KEY (EXEC_ID),
    FOREIGN KEY (RUN_ID) REFERENCES T_SUIV_RUN(RUN_ID)
);

CREATE TABLE T_SUIV_RUN (
    RUN_ID INTEGER NOT NULL, -- Identifiant du run,
    RUN_STRT_DTTM TIMESTAMP(0) NOT NULL, -- Date de début d'éxécution du run,
    RUN_END_DTTM TIMESTAMP(0), -- Date de fin d'éxécution du run,
    RUN_STTS_CD VARCHAR(10) NOT NULL, -- Code statut du run,
    PRIMARY KEY (RUN_ID)
);
