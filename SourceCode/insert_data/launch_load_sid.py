import os
import snowflake.connector
from datetime import datetime

# === Snowflake连接 ===
conn = snowflake.connector.connect(
    user='18621650617',
    password='123456789asdASDasd',
    account='MAMEAJG-ZB43841',
    warehouse='COMPUTE_WH',
    database='PROJETNF26',
)

cursor = conn.cursor()

# === 日志函数 ===
def log(msg):
    print("Tentative d’écriture dans le journal...")
    os.makedirs("logs", exist_ok=True)
    ts = datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    message = f"[{ts}] {msg}"
    with open("logs/load_log.log", "a", encoding="utf-8") as f:
        f.write(message + "\n")
    print(message)

# 顶部添加
SQL_FOLDER = os.path.abspath(os.path.join(os.path.dirname(__file__), "../insert_data"))

def run_sql_file(filename, pattern_date):
    full_path = os.path.join(SQL_FOLDER, filename)
    try:
        with open(full_path, 'r', encoding='utf-8') as f:
            sql = f.read()

        sql = sql.replace("{{DATE}}", pattern_date)

        try:
            cursor.execute(sql)  # ✅ 整段执行，不拆分
            log(f"✅ Succès: {filename}")
        except Exception as e:
            log(f"❌ Échec: {filename} → {e}")

    except FileNotFoundError:
        log(f"⚠️ Fichier introuvable: {full_path}")


#在加载stg表前先清空数据
def truncate_stg_table(table_name):
    try:
        cursor.execute(f"TRUNCATE TABLE {table_name}")
        log(f"Table {table_name} vidée (TRUNCATE)")
    except Exception as e:
        log(f"Échec du TRUNCATE sur {table_name} → {e}")



# === 主程序 ===
if __name__ == "__main__":
    cursor.execute("USE DATABASE PROJETNF26")
    cursor.execute("USE SCHEMA PUBLIC")

    SIMULATION_DATE = "20240504"
    pattern_suffix = SIMULATION_DATE[0:]  

    log(f"🚀 Début du chargement pour la date simulée {SIMULATION_DATE}")

    # 表名和脚本文件的映射
    stg_table_scripts = {
        "STG.STG_CHAMBRE": "load_stg_chambre.sql",
        "STG.STG_CONSULTATION": "load_stg_consultation.sql",
        "STG.STG_HOSPITALISATION": "load_stg_hospitalisation.sql",
        "STG.STG_MEDICAMENT": "load_stg_medicament.sql",
        "STG.STG_PATIENT": "load_stg_patient.sql",
        "STG.STG_PERSONNEL": "load_stg_personnel.sql",
        "STG.STG_TRAITEMENT": "load_stg_traitement.sql"
    }

  
    for table_name, script in stg_table_scripts.items():
        truncate_stg_table(table_name)              # 清空表
        run_sql_file(script, pattern_suffix)        # 加载数据


    log("✅ Tous les scripts de chargement ont été exécutés")
    cursor.close()
    conn.close()
