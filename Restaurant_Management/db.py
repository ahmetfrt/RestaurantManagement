import mysql.connector

def get_db_connection():
    conn = mysql.connector.connect(
        host='localhost',
        port = 3306,
        user='root',
        password='M.P.2019',
        database='FOOD_SYSTEM'
    )
    conn.cmd_reset_connection()  # ✅ prevent unread result inheritance
    return conn
