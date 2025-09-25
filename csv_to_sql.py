import csv
import mysql.connector

mydb = mysql.connector.connect(
    host = 'localhost',
    user = 'liquidcat',
    password = '1234',
    database = 'sy_recruitment'
)

cursor = mydb.cursor()

query = '''insert into sy (name,
email,
year,
roll_number,
division,
contact,
coding,
electronics,
mechanical,
video_editing,
sponsorship,
attended_last_workshop,
diploma_domain,
reason_for_applying,
describe_projects,
other_clubs,
hom_much_time_for_robotic,
date_17th,
date_18th,
date_19th,
preferred_time)
values
(%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s)'''

data = []

with open('data.csv', 'r') as infile:
    reader = csv.DictReader(infile)
    for row in reader:

        name = row['Name']
        email = row['Email Address']
        year = row['Year']
        roll_num = row['Roll Number ']
        division = row['Division']
        print("dfefef", division)
        number = row['Contact Number']

        domain_list = row['Preferred Domain']
        coding = 'Coding' in domain_list
        electronics = 'Electronics' in domain_list
        mechanical = 'Mechanical' in domain_list
        video_editing = 'Video' in domain_list
        sponsorship = 'Sponsorships' in domain_list

        did_last_workshop = row['Attended the last year Robotics Workshop'] == 'Yes'

        dse_domain = row['If DSE? In which domain your diploma is associated with? If not, write N/A']

        why_joining = row['Why do you want to join the Robotics Club?']

        past_projects = row['Have you done any projects in the domain of robotics? If yes, explain your project in detail . If not, write N/A']

        other_clubs = row['How many Clubs are you a part of?']

        how_much_time_daily = row['How much time can you dedicate to the club daily?']

        preferred_dates = row['Preferred dates ']
        date_17th = '17' in preferred_dates
        date_18th = '18' in preferred_dates
        date_19th = '19' in preferred_dates

        preferred_timing_raw = row['Preferred Timing']

        converted_timing = 4.5

        if '4:30' in preferred_timing_raw:
            converted_timing = 4.5
        elif '5:30' in preferred_timing_raw:
            converted_timing = 5.5
        elif '6:30' in preferred_timing_raw:
            converted_timing = 6.5

        cursor.execute(query, [name,
                               email,
                               year,
                               roll_num,
                               division,
                               number,
                               coding,
                               electronics,
                               mechanical,
                               video_editing,
                               sponsorship,
                               did_last_workshop,
                               dse_domain,
                               why_joining,
                               past_projects,
                               other_clubs,
                               how_much_time_daily,
                               date_17th,
                               date_18th,
                               date_19th,
                               converted_timing])

mydb.commit()
