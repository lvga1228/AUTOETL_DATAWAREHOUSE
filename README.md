# NF26 Projet Final
Install_sid.py -> 初始化数据库，初始化STG、WRK、TCH以及SOC表（STG和WRK每次运行都重建，TCH和SOC则只在不存在时创建）

launch_load_sid.py -> （清空stg表）加载某一天的stg表，（清空wrk表）然后复制stg表至wrk表，（soc表不用动）再将wrk的数据加载进soc表