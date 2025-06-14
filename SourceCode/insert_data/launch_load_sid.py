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


#执行wrk
def run_wrk_file(filename):
    full_path = os.path.join(SQL_FOLDER, filename)
    try:
        with open(full_path, 'r', encoding='utf-8') as f:
            sql = f.read()

        # 拆分成独立的 SQL 语句（按分号切分）
        statements = [stmt.strip() for stmt in sql.split(';') if stmt.strip()]

        for stmt in statements:
            try:
                cursor.execute(stmt)
                log(f"✅ Succès (WRK SQL): {stmt[:50]}...")
            except Exception as e:
                log(f"❌ Échec d’une instruction dans {filename} → {e}")

        log(f"📦 Fichier exécuté avec succès : {filename}")

    except FileNotFoundError:
        log(f"⚠️ Fichier introuvable : {full_path}")
    except Exception as e:
        log(f"❌ Échec de lecture ou exécution : {filename} → {e}")

#加载soc
def run_soc_file(filename):
    full_path = os.path.join(SQL_FOLDER, filename)
    try:
        with open(full_path, 'r', encoding='utf-8') as f:
            sql = f.read()

        # 拆分成独立 SQL 语句，忽略注释和空语句
        statements = [
            stmt.strip()
            for stmt in sql.split(';')
            if stmt.strip() and not stmt.strip().startswith('--')
        ]

        for stmt in statements:
            try:
                cursor.execute(stmt)
                log(f"✅ SOC SQL 执行成功: {stmt[:60]}...")
            except Exception as e:
                log(f"❌ SOC SQL 执行失败: {e} | SQL: {stmt[:60]}...")

        log(f"📦 Fichier SOC exécuté avec succès : {filename}")

    except FileNotFoundError:
        log(f"⚠️ Fichier introuvable : {full_path}")
    except Exception as e:
        log(f"❌ Erreur lors de l’exécution de {filename} → {e}")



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

    SIMULATION_DATE = "20240505"
    pattern_suffix = SIMULATION_DATE[0:]  

    log(f"🚀 Début du chargement pour la date simulée {SIMULATION_DATE}")

    # 加载STG表
    stg_table_scripts = {
        "STG.STG_CHAMBRE": "load_stg/load_stg_chambre.sql",
        "STG.STG_CONSULTATION": "load_stg/load_stg_consultation.sql",
        "STG.STG_HOSPITALISATION": "load_stg/load_stg_hospitalisation.sql",
        "STG.STG_MEDICAMENT": "load_stg/load_stg_medicament.sql",
        "STG.STG_PATIENT": "load_stg/load_stg_patient.sql",
        "STG.STG_PERSONNEL": "load_stg/load_stg_personnel.sql",
        "STG.STG_TRAITEMENT": "load_stg/load_stg_traitement.sql"
    }

  
    for table_name, script in stg_table_scripts.items():
        truncate_stg_table(table_name)              # 清空表
        run_sql_file(script, pattern_suffix)        # 加载数据
    
    #复制WRK表
    run_wrk_file("copy_into_wrk.sql")


    # 加载SOC表
    soc_table_scripts = {
        "SOC.R_PART": "load_soc/load_soc_R_PART.sql",
        "SOC.R_MEDC": "load_soc/load_soc_R_MEDC.sql",
        "SOC.R_ROOM": "load_soc/load_soc_R_ROOM.sql",
        "SOC.O_INDV": "load_soc/load_soc_O_INDV.sql",
        "SOC.O_TELP": "load_soc/load_soc_O_TELP.sql",
        "SOC.O_ADDR": "load_soc/load_soc_O_ADDR.sql",
        "SOC.O_STFF": "load_soc/load_soc_O_STFF.sql",
        "SOC.O_TRET": "load_soc/load_soc_O_TRET.sql",
        "SOC.O_CONS": "load_soc/load_soc_O_CONS.sql",
        "SOC.O_HOSP": "load_soc/load_soc_O_HOSP.sql"
    }

    # 明确执行顺序
    execution_order = [
        "SOC.R_PART",
        "SOC.R_MEDC",
        "SOC.O_INDV",
        "SOC.O_TELP",
        "SOC.O_ADDR",
        "SOC.O_STFF",
        "SOC.O_TRET",
        "SOC.O_CONS",
        "SOC.O_HOSP",
        "SOC.R_ROOM"
    ]

    # 循环按顺序执行
    for table_name in execution_order:
        sql_file = soc_table_scripts[table_name]
        log(f"🚀 Début chargement de {table_name}")
        run_soc_file(sql_file)


    log("✅ Tous les scripts de chargement ont été exécutés")
    cursor.close()
    conn.close()
