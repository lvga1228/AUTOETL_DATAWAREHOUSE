import os
import snowflake.connector
from datetime import datetime

#Connexion à Snowflake
conn = snowflake.connector.connect(
    user='18621650617',
    password='123456789asdASDasd',
    account='MAMEAJG-ZB43841',
    warehouse='COMPUTE_WH',
    database='PROJETNF26',
    schema='PUBLIC'
)

cursor = conn.cursor()

# 日志记录函数
def log(msg):
    print("Tentative d’écriture dans le journal...")
    os.makedirs("logs", exist_ok=True)
    ts = datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    message = f"[{ts}] {msg}"
    with open("logs/load_log.log", "a", encoding="utf-8") as f:
        f.write(message + "\n")
    print(message)

# 执行 SQL 文件的函数
def run_sql_file(filename):
    try:
        with open(filename, 'r', encoding='utf-8') as f:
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

if __name__ == "__main__":
    cursor.execute("USE DATABASE PROJETNF26")
    cursor.execute("USE SCHEMA PUBLIC")

    log("Début de l’exécution de launch_load_sid.py")

    # 文件列表（可按需添加/修改）
    load_scripts = [
        "load_stg_chambre.sql",
        #"load_stg_traitement.sql",
        #"load_stg_personnel.sql",
        #"load_stg_patient.sql",
        #"load_stg_consultation.sql",
        #"load_stg_hospitalisation.sql",
        #"load_stg_medicament.sql"
    ]

    for script in load_scripts:
        run_sql_file(script)

    log("Tous les scripts de chargement ont été exécutés")
    cursor.close()
    conn.close()
