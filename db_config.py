import mysql.connector

# Function for Database connection
def get_database_connection():


    #Database connection Details
    connection = mysql.connector.connect(

        host="gateway01.ap-southeast-1.prod.aws.tidbcloud.com",
        port=4000,
        user="3FgzBWRSncnR43H.root",
        password="aF3L5nUYNzKE3QEP",
        database="student_task_manager"

    )
    return connection