## Si le connecteur Snowflake n’est pas installé, exécutez les commandes suivantes :
## D:/python.exe -m ensurepip --upgrade
## D:/python.exe -m pip install snowflake-connector-python

import os
import snowflake.connector
from datetime import datetime

# Connexion à Snowflake
conn = snowflake.connector.connect(
    user='18621650617',
    password='123456789asdASDasd',
    account='MAMEAJG-ZB43841',
    warehouse='COMPUTE_WH',
    database='PROJETNF26'
)

cursor = conn.cursor()

# Fonction de journalisation
def log(msg):
    log_dir = os.path.join(os.path.dirname(__file__), "logs")
    os.makedirs(log_dir, exist_ok=True)
    ts = datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    log_msg = f"[{ts}] {msg}"
    log_file_path = os.path.join(log_dir, "install_sid.log")
    with open(log_file_path, "a", encoding="utf-8") as logfile:
        logfile.write(log_msg + "\n")
    print(log_msg)

# Fonction pour exécuter un fichier SQL
def run_sql_file(filename, label=None):
    if label:
        log(f"--- Début : {label} ---")
    full_path = os.path.join(os.path.dirname(__file__), filename)
    try:
        with open(full_path, 'r', encoding='utf-8') as f:
            sql = f.read()
        for stmt in sql.split(';'):
            stmt = stmt.strip()
            if stmt:
                try:
                    cursor.execute(stmt)
                    log(f"Succès: {stmt[:80]}...")
                except Exception as e:
                    log(f"Échec: {stmt[:80]}... → {e}")
    except FileNotFoundError:
        log(f"Fichier introuvable: {filename}")
    if label:
        log(f"--- Fin : {label} ---")

# Vérifie si une contrainte existe
def constraint_exists(cursor, table_name, constraint_name):
    query = f"""
    SELECT COUNT(*) 
    FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS 
    WHERE TABLE_NAME = '{table_name}' 
      AND CONSTRAINT_NAME = '{constraint_name}'
      AND CONSTRAINT_TYPE = 'FOREIGN KEY'
    """
    cursor.execute(query)
    count = cursor.fetchone()[0]
    return count > 0


# Point d’entrée principal
if __name__ == "__main__":
    log("Début de l’exécution de install_sid.py")

    run_sql_file("create_database.sql", label="Création du database et des schémas")
    cursor.execute("USE SCHEMA STG")
    run_sql_file("create_stg_tables.sql", label="Création des tables STG")
    
    cursor.execute("USE SCHEMA WRK")
    run_sql_file("create_wrk_tables.sql", label="Création des tables WRK")

    cursor.execute("USE SCHEMA SOC")
    run_sql_file("create_soc_tables.sql", label="Création des tables SOC")
    #cursor.execute("USE SCHEMA TCH")
    #run_sql_file("create_tch_tables.sql", label="Création des tables TCH")


    # 设置上下文
    #cursor.execute("USE DATABASE PROJETNF26")
    #cursor.execute("USE SCHEMA WRK")  # 或 WRK / TCH / STG



    # Ajout d’une contrainte FK si nécessaire
    if not constraint_exists(cursor, 'O_CONS', 'FK_O_CONS_TRET'):
        try:
            cursor.execute("""
                ALTER TABLE O_CONS ADD CONSTRAINT FK_O_CONS_TRET
                FOREIGN KEY (TRET_ID) REFERENCES O_TRET(TRET_ID)
            """)
            log("Clé étrangère FK_O_CONS_TRET ajoutée avec succès")
        except Exception as e:
            log(f"Échec de l’ajout de la clé étrangère : {e}")
    else:
        log("Clé étrangère FK_O_CONS_TRET existe déjà, ajout ignoré")

    log("Tous les scripts SQL ont été exécutés avec succès")
    cursor.close()
    conn.close()


