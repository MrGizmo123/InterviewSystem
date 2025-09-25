import csv
import mysql.connector

mydb = mysql.connector.connect(
    host = 'localhost',
    user = 'liquidcat',
    password = '1234',
    database = 'sy_recruitment'
)

cursor = mydb.cursor()

query = '''insert into panel (
name,
roll_number,
coding,
electronics,
mechanical,
video_editing,
sponsorship)
values
(%s,%s,%s,%s,%s,%s,%s)'''

data = []

with open('panel.csv', 'r') as infile:
    reader = csv.DictReader(infile)
    for row in reader:

        name = row['Name']
        roll_num = row['Roll Number']
        
        domain_list = row['Domains']
        coding = 'Coding' in domain_list
        electronics = 'Electronics' in domain_list
        mechanical = 'Mechanical' in domain_list
        video_editing = 'Video' in domain_list
        sponsorship = 'Sponsorships' in domain_list

        cursor.execute(query, [name,                 
                               roll_num,
                               coding,
                               electronics,
                               mechanical,
                               video_editing,
                               sponsorship])

mydb.commit()
