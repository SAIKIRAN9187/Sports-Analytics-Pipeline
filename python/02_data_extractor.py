import mysql.connector

db_connection = mysql.connector.connect(
    host="localhost",
    user="root",
    password="Your_Password",
    database="IPL"
)
messenger = db_connection.cursor()


sql_command = "SELECT * FROM tournament_leaderboard LIMIT 1;"
messenger.execute(sql_command)


top_player = messenger.fetchone()


print("-----------------------------------------")
print(f" The Orange Cap holder is: {top_player[0]}")
print(f"Runs Scored: {top_player[1]}")
print(f"Total Sixes: {top_player[2]}")
print("-----------------------------------------")


messenger.close()
db_connection.close()