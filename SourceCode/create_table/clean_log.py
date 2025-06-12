import os

#
def clear_log_file(log_filename="logs/install_sid.log"):
    try:
        # 构建路径（适配相对路径）
        log_path = os.path.join(os.path.dirname(__file__), log_filename)
        if os.path.exists(log_path):
            open(log_path, "w").close()
            print(f"日志文件已清空: {log_path}")
        else:
            print(f"日志文件不存在: {log_path}")
    except Exception as e:
        print(f"清空日志失败: {e}")

if __name__ == "__main__":
    clear_log_file()
