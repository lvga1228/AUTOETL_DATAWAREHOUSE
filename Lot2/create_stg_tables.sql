CREATE TABLE STG_CHAMBRE (
    NO_CHAMBRE INTEGER, -- Numéro de chambre,
    NOM_CHAMBRE VARCHAR(20), -- Nom de la chambre,
    NO_ETAGE BYTEINT, -- Numéro d'étage,
    NOM_BATIMENT VARCHAR(20), -- Nom du batiment,
    TYPE_CHAMBRE VARCHAR(10), -- Type de chambre(simple, double),
    PRIX_JOUR SMALLINT, -- Tarif journalier de la chambre,
    DT_CREATION DATE -- Date de création de la chambre
);

CREATE TABLE STG_TRAITEMENT (
    ID_TRAITEMENT INTEGER, -- Identifiant du traitement,
    CD_MEDICAMENT INTEGER, -- Code du médicament,
    CATG_MEDICAMENT VARCHAR(100), -- Catégorie de médicament,
    MARQUE_FABRI VARCHAR(100), -- Marque du fabricant du médicament,
    QTE_MEDICAMENT SMALLINT, -- Quantité du médicament,
    DSC_POSOLOGIE VARCHAR(100), -- Description de la posologie,
    ID_CONSULT INTEGER, -- Identifiant de la consultation,
    TS_CREATION_TRAITEMENT TIMESTAMP(0) -- Date heure de création du traitment
);

CREATE TABLE STG_PERSONNEL (
    ID_PERSONNEL INTEGER, -- Identifiant du personnel,
    NOM_PERSONNEL VARCHAR(100), -- Nom du personnel,
    PRENOM_PERSONNEL VARCHAR(100), -- Prénom du personnel,
    FONCTION_PERSONNEL VARCHAR(50), -- Fonction du personnel,
    TS_DEBUT_ACTIVITE TIMESTAMP(0), -- Date heure de début d'activité à l'hopital,
    TS_FIN_ACTIVITE TIMESTAMP(0), -- Date heure de fin d'activité à l'hopital,
    RAISON_FIN_ACTIVITE VARCHAR(100), -- Raison de la fin d'actvité,
    TS_CREATION_PERSONNEL TIMESTAMP(0), -- Date heure de création du personnel,
    TS_MAJ_PERSONNEL TIMESTAMP(0), -- Date heure de mise à jour du personnel,
    CD_STATUT_PERSONNEL VARCHAR(10) -- Code statut du personnel (actif, inactif, suspendu, resilié)
);

CREATE TABLE STG_PATIENT (
    ID_PATIENT INTEGER, -- Identifiant du patient,
    NOM_PATIENT VARCHAR(100), -- Nom du patient,
    PRENOM_PATIENT VARCHAR(100), -- Prénom du patient,
    DT_NAISS DATE, -- Date de naissance du patient,
    VILLE_NAISS VARCHAR(100), -- Ville de naissance du patient,
    PAYS_NAISS VARCHAR(100), -- Pays de naissance du patient,
    NUM_SECU VARCHAR(15), -- Numéro de sécurité sociale,
    IND_PAYS_NUM_TELP VARCHAR(5), -- Indicatif du pays,
    NUM_TELEPHONE VARCHAR(20), -- Numéro de téléphone du patient,
    NUM_VOIE VARCHAR(10), -- Numéro de voie de l'adresse postale,
    DSC_VOIE VARCHAR(250), -- Libellé de voie de l'adresse postale,
    CMPL_VOIE VARCHAR(250), -- Complément d'adresse,
    CD_POSTAL VARCHAR(10), -- Code postal,
    VILLE VARCHAR(100), -- Ville,
    PAYS VARCHAR(100), -- Pays,
    TS_CREATION_PATIENT TIMESTAMP(0), -- Date heure de création du patient,
    TS_MAJ_PATIENT TIMESTAMP(0) -- Date heure de mise à jour du patient
);

CREATE TABLE STG_CONSULTATION (
    ID_CONSULT INTEGER, -- Identifiant de la consultation,
    ID_PERSONNEL INTEGER, -- Identifiant du personnel,
    ID_PATIENT INTEGER, -- Identifiant du patient,
    TS_DEBUT_CONSULT TIMESTAMP(0), -- Date heure de début de la consultation,
    TS_FIN_CONSULT TIMESTAMP(0), -- Date heure de fin de la consultation,
    POIDS_PATIENT INTEGER, -- Poids du patient,
    TEMP_PATIENT INTEGER, -- Température du patient,
    UNIT_TEMP VARCHAR(15), -- Unité de température,
    TENSION_PATIENT INTEGER, -- Tension du patient,
    DSC_PATHO VARCHAR(250), -- Description de la pathologie,
    INDIC_DIABETE VARCHAR(10), -- Positif au diabète ? True/False,
    ID_TRAITEMENT INTEGER, -- Identifiant du traitement,
    INDIC_HOSPI VARCHAR(10) -- Consultation entrainant une hospitalisation ? True/False
);

CREATE TABLE STG_HOSPITALISATION (
    ID_HOSPI INTEGER, -- Identifiant de l'hospitalisation,
    ID_CONSULT INTEGER, -- Identifiant de la consultation,
    NO_CHAMBRE SMALLINT, -- Numéro de chambre,
    TS_DEBUT_HOSPI TIMESTAMP(0), -- Date heure de début de l'hospitalisation,
    TS_FIN_HOSPI TIMESTAMP(0), -- Date heure de fin de l'hospitalisation,
    COUT_HOSPI TIMESTAMP(0), -- Cout de l'hospitalisation,
    ID_PERSONNEL_RESP INTEGER -- Identifiant du personnel en charge de l'hospitalisation
);

CREATE TABLE STG_MEDICAMENT (
    CD_MEDICAMENT VARCHAR(10), -- Code du médicament,
    NOM_MEDICAMENT VARCHAR(250), -- Nom du médicament,
    CONDIT_MEDICAMENT VARCHAR(100), -- Conditionnement du médicament,
    CATG_MEDICAMENT VARCHAR(100), -- Catégorie de médicament,
    MARQUE_FABRI VARCHAR(100) -- Marque du fabricant du médicament
);
