import mysql.connector

def print_user(user):  

    config = {
    "host": "127.0.0.1",
    "port": "3306",
    "database": "hello_mysql",
        "user": "root",
        "password": "1234567890"
    }

    connection = mysql.connector.connect(**config)
    cursor = connection.cursor()

    query = "SELECT * FROM users WHERE name = %s;"
    cursor.execute(query, ( user,))
    results = cursor.fetchall()

    for row in results:
        print(row)

    cursor.close()
    connection.close()

print_user("Alice")