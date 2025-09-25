
from flask import *
from flask_restful import *
from flask_cors import CORS
import mysql.connector
import sys

app = Flask(__name__)
CORS(app)
api = Api(app)


class GetCandidateInfo(Resource):
    def get(self, instring):

        mydb = mysql.connector.connect(
            host = 'localhost',
            user = 'liquidcat',
            password = '1234',
            database = 'sy_recruitment'
        )
        
        cursor = mydb.cursor()
        cursor.execute('describe sy')
        fields = cursor.fetchall()
        
        query = 'select * from sy where roll_number = %s'

        cursor.execute(query, [instring])
        
        result = cursor.fetchall()
        cursor.close()
        response = {}

        for field_name, field_content in zip(fields, result[0]):
            response[field_name[0]] = field_content
            
        return jsonify(response)

class GetCandidateList(Resource):
    def get(self):

        mydb = mysql.connector.connect(
            host = 'localhost',
            user = 'liquidcat',
            password = '1234',
            database = 'sy_recruitment'
        )

        cursor = mydb.cursor()
        query = 'select roll_number, name, status from sy where roll_number not in (select interviewee from interview)'

        cursor.execute(query)
        result = cursor.fetchall()
        cursor.close()
        response = []

        for entry in result:
            response.append({
                "name" : entry[1],
                "roll_number" : entry[0],
                "status" : entry[2]
            })
            
        return jsonify(response)

class MarkAsPresent(Resource):
    def get(self, instring):
        
        mydb = mysql.connector.connect(
            host = 'localhost',
            user = 'liquidcat',
            password = '1234',
            database = 'sy_recruitment'
        )

        cursor = mydb.cursor()
        query = 'update sy set status = %s where roll_number = %s'

        cursor.execute(query, ["Present", instring])
        cursor.close()
        mydb.commit()
        
        return "ok"

class MarkAsAbsent(Resource):
     def get(self, instring):

         mydb = mysql.connector.connect(
             host = 'localhost',
            user = 'liquidcat',
            password = '1234',
            database = 'sy_recruitment'
         )

         cursor = mydb.cursor()
         query = 'update sy set status = %s where roll_number = %s'

         cursor.execute(query, ["Absent", instring])
         cursor.close()
         mydb.commit()
         
         return "ok"

class RequestNewCandidate(Resource):
     def get(self, instring, room_num):
         # instring is the panelist roll number
         
         mydb = mysql.connector.connect(
             host = 'localhost',
             user = 'liquidcat',
             password = '1234',
             database = 'sy_recruitment'
         )

         cursor = mydb.cursor()
         query = '''
         update panel set room_name = %s where roll_number = %s
         '''

         cursor.execute(query, [room_num, instring]) # set the room number

         try:
             cursor.fetchall()
         except:
             pass
         
         query= '''
         select interviewee from interview where interviewer = %s and (status = "Waiting" or status = "Ongoing");
         '''

         cursor.execute(query, [instring]);
         print(cursor.statement, file=sys.stderr)

         try:
             result = cursor.fetchone()
             print(result, file=sys.stderr)
             return jsonify({"roll_number": result[0]})
         except:
             pass
                          
         try:
             cursor.fetchall()
         except:
             pass

         print("hello", file=sys.stderr)
         
         # gets all the present SYs where at least 1 domain matches with current interviewer
         query = '''
         select sy.roll_number from sy
         cross join panel
         where panel.roll_number = %s
         and
         sy.status = "Present"
         and not exists
         (select * from interview where interviewer = panel.roll_number and interviewee = sy.roll_number)
         and not exists
         (select * from interview where interviewee = sy.roll_number and (interview.status = "Waiting" or interview.status = "Ongoing"))
         and
         (
         panel.coding & sy.coding or
         panel.electronics & sy.electronics or
         panel.mechanical & sy.mechanical or
         panel.video_editing & sy.video_editing or
         panel.sponsorship & sy.sponsorship
         )
         '''

         cursor.execute(query, [instring])

         # if cursor.rowcount == 0:
         #     return jsonify({"roll_number" : "No SYs"})
             
         result = cursor.fetchone()
         
         if not result:
             return jsonify({"roll_number" : "No SYs"})

         cursor.fetchall()

         
         query = '''insert into interview (interviewer, interviewee, status) values (%s, %s, 'Waiting')'''

         try:
             cursor.execute(query, [instring, result[0]])
         except:
             return jsonify({"roll_number" : result[0]})
         
         cursor.close()
         mydb.commit()
         
         return jsonify({"roll_number" : result[0]})

class SubmitEvaluation(Resource):
    
     def post(self):

         # data must contain interviewer_roll, interviewee_roll,
         # technical_rating, communication_rating, problem_solving_rating
         # and also comments
         print(request.json, file=sys.stderr)
         data = request.json  
         if not data:           # todo add checks for other parameters
             return {}, 400     # silently fail

         domain_knowledge = data['technical_rating']
         communication = data['communication_rating']
         co_domain_knowledge = data['co_domain_rating']
         problem_solving = data['problem_solving_rating']
         comment = data['comment']

         interviewer_roll = data['interviewer']
         interviewee_roll = data['interviewee']
         
         mydb = mysql.connector.connect(
             host = 'localhost',
             user = 'liquidcat',
             password = '1234',
             database = 'sy_recruitment'
         )

         cursor = mydb.cursor()
         query = '''
         update interview
         set
         status = "Completed",
         technical = %s,
         communication = %s,
         problem_solving = %s,
         co_domain = %s,
         comment = %s
         where
         interviewee = %s and interviewer = %s
         '''

         cursor.execute(query, [domain_knowledge,
                                communication,
                                problem_solving,
                                co_domain_knowledge,
                                comment,
                                interviewee_roll,
                                interviewer_roll])
         
         cursor.close()
         mydb.commit()
         
         return "ok", 200

class GetMessages(Resource):
    def get(self):
        
        mydb = mysql.connector.connect(
            host = 'localhost',
            user = 'liquidcat',
            password = '1234',
            database = 'sy_recruitment'
        )

        cursor = mydb.cursor()
        query = '''
        select panel.name, sy.name, panel.room_name from interview
        join panel on interviewer = panel.roll_number
        join sy on interviewee = sy.roll_number
        where interview.status = "Waiting"
        '''
        
        cursor.execute(query)

        result = cursor.fetchall()

        response = []
        for entry in result:
            response.append({"interviewer" : entry[0], "interviewee" : entry[1], "room" : entry[2]})

        cursor.close()
        mydb.commit()
        
        return jsonify(response)

class SentCandidateToPanel(Resource):
    def get(self, interviewer, interviewee):
        
        mydb = mysql.connector.connect(
            host = 'localhost',
            user = 'liquidcat',
            password = '1234',
            database = 'sy_recruitment'
        )

        cursor = mydb.cursor()
        query = '''
        update interview 
        join sy on interviewee = sy.roll_number
        join panel on interviewer = panel.roll_number
        set interview.status = "Ongoing"
        where
        sy.name = %s and
        panel.name = %s
        '''
        cursor.execute(query, [interviewee, interviewer])

        cursor.close()
        mydb.commit()
        
        return "ok"

class AddNewCandidate(Resource):
    def post(self):

        print(request.json, file=sys.stderr)
        data = request.json  
        if not data:           # todo add checks for other parameters
            return {}, 400     # silently fail
        
        c_name = data['name']
        c_year = data['year']
        c_roll_num = data['roll']
        c_phone = data['contact']

        c_coding = "Coding" in data['domains']
        c_electronics = "Electronics" in data['domains']
        c_mechanical = "Mechanical" in data['domains']
        c_video = "Video Editing and Designing" in data['domains']
        c_sponsorship = "Sponsorships" in data['domains']

        c_time_dedicated = data['time']
        
        mydb = mysql.connector.connect(
            host = 'localhost',
            user = 'liquidcat',
            password = '1234',
            database = 'sy_recruitment'
        )

        cursor = mydb.cursor()
        query = '''
        insert into sy
        (
        name,
        roll_number,
        year,
        contact,
        coding,
        electronics,
        mechanical,
        video_editing,
        sponsorship,
        hom_much_time_for_robotic
        )
        values
        (
        %s,%s,%s,%s,%s,%s,%s,%s,%s,%s
        )
        '''
        cursor.execute(query, [c_name,
                               c_roll_num,
                               c_year,
                               c_phone,
                               c_coding,
                               c_electronics,
                               c_mechanical,
                               c_video,
                               c_sponsorship,
                               c_time_dedicated])

        cursor.close()
        mydb.commit()
        
        return "ok", 200
    

api.add_resource(AddNewCandidate, '/addNewCandidate')
api.add_resource(SubmitEvaluation, '/submitEval')
api.add_resource(SentCandidateToPanel, '/sentCandidate/<string:interviewer>/<string:interviewee>')
api.add_resource(GetMessages, '/getMessages')
api.add_resource(RequestNewCandidate, '/requestNewCandidate/<string:instring>/<string:room_num>')
api.add_resource(MarkAsPresent, '/markPresent/<string:instring>')
api.add_resource(MarkAsAbsent, '/markAbsent/<string:instring>')    
api.add_resource(GetCandidateList, '/getCandidates')
api.add_resource(GetCandidateInfo, '/getData/<string:instring>')

if __name__ == "__main__":
    app.run(host='0.0.0.0',port=57982,threaded=False)
