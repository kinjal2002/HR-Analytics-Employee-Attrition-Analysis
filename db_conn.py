import mysql.connector

def get_db_connection():
    try:
        connection = mysql.connector.connect(
            host="localhost",
            user="root",
            password="1234",  
            database="hr_analytics"
        )
        return connection
    except mysql.connector.Error as err:
        print(f"Error: {err}")
        return None

if __name__ == "__main__":
    conn = get_db_connection()
    if conn and conn.is_connected():
        print("✅ Database connection successful")
        conn.close()
    else:
        print("❌ Database connection failed")
