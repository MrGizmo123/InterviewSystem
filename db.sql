/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19-12.0.2-MariaDB, for Linux (x86_64)
--
-- Host: localhost    Database: sy_recruit_test
-- ------------------------------------------------------
-- Server version	12.0.2-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `interview`
--

DROP TABLE IF EXISTS `interview`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `interview` (
  `interviewee` varchar(8) DEFAULT NULL,
  `interviewer` varchar(7) DEFAULT NULL,
  `status` enum('Waiting','Ongoing','Completed') DEFAULT NULL,
  `technical` int(11) DEFAULT NULL,
  `communication` int(11) DEFAULT NULL,
  `problem_solving` int(11) DEFAULT NULL,
  `comment` varchar(1023) DEFAULT NULL,
  `co_domain` int(11) DEFAULT NULL,
  UNIQUE KEY `interviewee` (`interviewee`,`interviewer`),
  KEY `interviewer` (`interviewer`),
  CONSTRAINT `interview_ibfk_1` FOREIGN KEY (`interviewee`) REFERENCES `sy` (`roll_number`),
  CONSTRAINT `interview_ibfk_2` FOREIGN KEY (`interviewer`) REFERENCES `panel` (`roll_number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `interview`
--

LOCK TABLES `interview` WRITE;
/*!40000 ALTER TABLE `interview` DISABLE KEYS */;
set autocommit=0;
INSERT INTO `interview` VALUES
('69696','31166','Completed',69,69,69,'6969',69);
/*!40000 ALTER TABLE `interview` ENABLE KEYS */;
UNLOCK TABLES;
commit;

--
-- Table structure for table `panel`
--

DROP TABLE IF EXISTS `panel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `panel` (
  `name` varchar(255) DEFAULT NULL,
  `roll_number` varchar(7) NOT NULL,
  `coding` tinyint(1) DEFAULT NULL,
  `electronics` tinyint(1) DEFAULT NULL,
  `mechanical` tinyint(1) DEFAULT NULL,
  `video_editing` tinyint(1) DEFAULT NULL,
  `sponsorship` tinyint(1) DEFAULT NULL,
  `available` tinyint(1) DEFAULT NULL,
  `room_name` enum('A3-007','A3-010') DEFAULT NULL,
  PRIMARY KEY (`roll_number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `panel`
--

LOCK TABLES `panel` WRITE;
/*!40000 ALTER TABLE `panel` DISABLE KEYS */;
set autocommit=0;
INSERT INTO `panel` VALUES
('Ansh Shah','31111',0,0,0,0,1,0,'A3-010'),
('Hrushikesh Patwardhan','31166',1,1,0,1,0,0,'A3-007'),
('Toshit Warke','32178',1,0,1,0,0,NULL,'A3-010'),
('Aryan Shukla','32369',0,1,1,1,0,NULL,'A3-010');
/*!40000 ALTER TABLE `panel` ENABLE KEYS */;
UNLOCK TABLES;
commit;

--
-- Table structure for table `sy`
--

DROP TABLE IF EXISTS `sy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sy` (
  `name` varchar(255) NOT NULL,
  `email` varchar(63) DEFAULT 'N/A',
  `year` enum('DSE','SE') DEFAULT NULL,
  `roll_number` varchar(8) NOT NULL,
  `division` varchar(8) DEFAULT 'N/A',
  `contact` varchar(255) DEFAULT NULL,
  `coding` tinyint(1) DEFAULT NULL,
  `electronics` tinyint(1) DEFAULT NULL,
  `mechanical` tinyint(1) DEFAULT NULL,
  `video_editing` tinyint(1) DEFAULT NULL,
  `sponsorship` tinyint(1) DEFAULT NULL,
  `attended_last_workshop` tinyint(1) DEFAULT NULL,
  `diploma_domain` varchar(255) DEFAULT 'N/A',
  `reason_for_applying` varchar(2047) DEFAULT 'N/A',
  `describe_projects` varchar(2047) DEFAULT 'N/A',
  `other_clubs` varchar(255) DEFAULT 'N/A',
  `hom_much_time_for_robotic` varchar(511) DEFAULT NULL,
  `date_17th` tinyint(1) DEFAULT NULL,
  `date_18th` tinyint(1) DEFAULT NULL,
  `date_19th` tinyint(1) DEFAULT NULL,
  `preferred_time` decimal(2,1) DEFAULT NULL,
  `status` enum('Absent','Present','In Interview','Done Interview') DEFAULT 'Absent',
  PRIMARY KEY (`roll_number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sy`
--

LOCK TABLES `sy` WRITE;
/*!40000 ALTER TABLE `sy` DISABLE KEYS */;
set autocommit=0;
INSERT INTO `sy` VALUES
('Raghav Aniket Deo','raghavdeo20@gmail.com','SE','11111','13','9993302575',1,1,0,0,0,0,'N/A','As an ECE student, embedded systems is my primary domain, but I\'ve not had that much exposure to the same because ours is a software dev focused college.\nSo my primary reason would be hands-on learning and building projects. Exposure to more interdisciplinary projects is another reason I want to join. I\'ve been tinkering with running light ML models on embedded systems as of late and I feel like working in robotics can give me that exposure.\n\nAnother strong motivator for me to join a club that is doing so well in external competitions and to participate in the same. How well the club has done with the ISRO challenge and drone building certainly drew me to apply. I feel like it would be a great opportunity for me to network with some strong embedded systems engineers, and gain a good amount of experience. \n\nI joined IEEE with the same hope and tried my best to participate there. I wrote an article too, for the P.I.N.G magazine on \'How The Space Race Revolutionized Electronics\', but unfortunately because of poor management on their part, the magazine did not receive any other entries and it wasn\'t published at all.\n\nSomewhere down the line I want to build in the defence-tech domain, and I feel like Robotics would be a definite good starting point.','N/A','One (PISB-IEEE)','2 to 4 hours. I\'m a hostelite who lives close by, so staying late after college hours isn\'t an issue.',0,1,0,4.5,'Absent'),
('Siddhesh Sachin Shelar','siddheshshelar32@gmail.com','SE','21177','Se-1','9403149828',1,0,0,1,0,0,'N/A','Club holds many major domains, so no need to confuse which club to join ! ','N/A','2','1hr',0,0,1,4.5,'Absent'),
('Kartik Rupesh Harode ','harodekartik955@gmail.com','SE','21234','2 nd','95291 49230 ',1,1,1,0,0,1,'N/A','I want to join the Robotics Club because I’m deeply interested in building and programming intelligent systems that combine hardware and software. Robotics excites me as it brings together innovation, problem-solving, and teamwork to create real-world solutions. Being part of the club will give me the opportunity to learn, collaborate with like-minded peers, and apply my technical knowledge to practical projects, while also challenging myself to grow and contribute to the team’s success.','N/A','Currently None but last tear I joined Ethicraft Club','4 - 5 hours',0,0,1,4.5,'Absent'),
('Kunal Bachhao','kunalbachhao@gmail.com','SE','21310','SY-3','7028877367',1,0,0,0,0,1,'N/A','I want to join the robotics club because I attended a robotics workshop in my first year that sparked my interest, and I’m currently participating in the e-Yantra Robotics Competition. Joining the club will help me gain more hands-on experience, work with a team, and take on new challenges in building and programming robots.','N/A','1','3-4 hrs',0,1,1,5.5,'Absent'),
('Geetanjali kadam ','geetanjalikadam2006@gmail.com','SE','21339','3','9834510736',1,0,0,1,0,0,'N/A','I want to join the Robotics Club because I am eager to learn how hardware and software work together to build intelligent systems. Being a Computer Engineering student, I am eager to apply my coding and problem-solving skills to real-world robotics projects. I believe the club will give me hands-on experience, teamwork opportunities, and a platform to explore areas like automation, sensors, and control systems. I also want to challenge myself and try to build new skills to expand my knowledge, learn from peers and build valuable connections, and contribute creatively to innovative projects.','N/A','Part of two technical clubs(ACM and CSI)','1-2hrs',0,0,1,4.5,'Absent'),
('Prayag Sandip Jangam','prayagjangam2004@gmail.com','DSE','21463','SY-4','7045671717',0,0,0,1,0,0,'Computer Engineering','I want to join the club because I’m passionate about video editing and love exploring creative ways to tell stories visually. I love to create visual content. I have hands-on experience with editing, especially creating cinematic videos, and I’ve shared some of my work on my Instagram account. I’m excited to grow my skills further, learn new techniques, and collaborate with others who share the same interest.','N/A','0','1 Hour',0,1,0,4.5,'Absent'),
('Samruddhi Mahesh Lakare ','lakaresamruddhi1@gmail.com','DSE','21466','Se 4','7498128503',1,0,0,0,0,0,'Coding(Computer Engineering )','I would like to advance my skills in programming for autonomous machines, connect with skilled peers, also get experience in this field and contribute to the growth of the club!!','N/A','1','1 hour',0,1,0,4.5,'Absent'),
('Pratham Dusane','dusane.pratham@gmail.com','DSE','21482','4','7744002324',1,0,0,0,0,0,'Coding (Computer Engineering)','To gain indepth knowledge about the application of compute programming to develop autonomous machines and also get exposure and be part of a community of highly skilled peers and be able to contribute to the club','N/A','1','1~2 hrs',0,1,0,4.5,'Absent'),
('Aditya Jagdale ','aditya.jagdale310@gmail.com','SE','22102','5','7620652608',0,1,0,0,0,1,'N/a','As my branch in Electronics,  i want to something in domain of Electronics i fell robotics club will help me in gaining practical knowledge and will also help me in developing my Electronics knowledge.  Also i fell i can be and asset to club as with my ready to learn attitude and my dedication ','N/A','3','3-4hrs ',0,1,0,4.5,'Absent'),
('Aneesh Ojha','aneeshkumarojha05@gmail.com','SE','22105','5','9226090701',1,1,1,0,0,0,'N/A','I love robots ! And curious about learning more 😊...','Created an autonomous arduino robotic car, which detects object using ultrasound sensor and if the distance is less than 20cm it automatically stops for a while and then take right turn , I hv used motor driver L298N for controlling motor.. Although this project is not 100% complete , it\'s more like 80% done , as of now I am getting some issues like non uniform rpm in motors , but will be completed soon!','3+','1-2 hrs ',0,1,0,4.5,'Absent'),
('Nidhi Chaphale ','nidhichaphale@gmail.com','SE','22118','SY6','9284103453',1,1,0,0,0,0,'N/A','I\'ve always thought robots are awesome, and I really want to get my hands dirty and actually build one instead of just reading about it. I think the best way to learn is by doing, and I know I\'ll learn a ton from everyone else in the club. I\'m really excited to contribute to a project and help the team out however I can.','N/A','2','2 hours',0,0,1,4.5,'Absent'),
('Sarvesh Kalbhande ','sarveshkalbhande@gmail.com','SE','22138','5','8956717026',1,1,0,0,0,0,'N/A','Robotics is kind of cool branch in electronics, mech and some programming \nThis will also be an uncharted territory outside the syllabus.\nBeing in robotics club will help me understand the actual implementation of codes and electronics which can’t be understood with limited time and resources under our college.\n\nThis is not just about technical knowledge it will be about on how to actually work on a project where people will have different takes which is the part of actual hands on learning experience which I want.\n\nI’m also interested in learning the thinking process on how to build a robot out of scratch or existing model with different ideas and functionalities\n\n\nAnd robots are cool (sorry but had to add it).','N/A','1','3-5 hrs base case, more in case if a project is ongoing',0,1,1,4.5,'Absent'),
('Mangesh Maske','mangeshmaske08@gmail.com','SE','22148','SY 5','8080631087',0,1,0,0,0,0,'N/A','I want to join the Robotics Club because I am passionate about learning and working on robotics, which combines electronics, mechanics, and programming. The club will give me hands-on experience, teamwork skills, and the opportunity to innovate and build real projects. This will help me grow technically and prepare for my future in robotics and automation.','N/A','1','1:30 hrs',1,0,0,4.5,'Absent'),
('Rutuja Patole ','rutuja23082005patole@gmail.com','SE','22158','SY-5','9356308607',0,1,0,1,0,0,'N/A','I want to learn about robots','N/A','1','30 min',0,0,1,4.5,'Absent'),
('Aryan Vijay Ahire ','aryanahire2006@gmail.com','SE','22203','SE 5','8421982704',1,1,0,0,1,0,'N/A','By joining this club I’ll get to actually build and program robots, not just study theory. This kind of practical exposure makes my concepts from electronics systems, and coding click much faster and I’ll have the freedom to experiment with new ideas, design projects, and maybe even develop solutions for real-world problems.','N/A','0','1-1.5 hour',1,0,0,6.5,'Absent'),
('Dipti Balasaheb Badadwar ','diptibadadwar@gmail.com','SE','22209','6','9420050673',0,1,0,0,0,0,'N/A','I am enthusiastic about learning and exploringtjat how the electronics work behind','N/A','2','2',0,0,1,4.5,'Absent'),
('Vaibhav Gorakshanath Gaikar ','gaikarvaibhav2005@gmail.com','SE','22227','SY6','9322084695',0,1,1,0,1,0,'N/A','Joining Robotics Club would help me gain some important skill related to Electronics.','N/A','Only one , NSS','About an hour',0,0,1,5.5,'Absent'),
('Om Rajaram Jadhav ','omjadhav1603@gmail.com','SE','22233','SY-6','8010396678',0,1,1,0,0,0,'N/A','I am more passionate about electronics than coding, and I am especially interested in robotics. I am eager to learn more and actively participate in the club’s activities with energy and enthusiasm.','N/A','2','1 hr',1,1,0,4.5,'Absent'),
('Purva duryodhan kale ','kalepurva423@gmail.com','SE','22237','SY-6','9699701826',1,1,1,1,1,0,'NA','I am very interested to join this club and exited to explore new things in robotics ','NA','1','2 hours ',0,0,1,4.5,'Absent'),
('Kartik Eknath Kannake','eknathkannake750@gmail.com','SE','22239','SY-6','9158209882',0,1,0,0,0,0,'no','I am beginner and I want guidance to develop my skills in these electronic field and want to learn new things in electronic domain and want to build somethings interesting projects','N/A','2','2-3 hr',0,0,1,4.5,'Absent'),
('Atharva Sudhir Mokashi','atharvamokashi27@gmail.com','SE','22249','6','7410793192',0,1,1,0,0,0,'N/A','I want to join the Robotics Club because I’m passionate about exploring robotics and technology, and I believe this club will offer me hands-on experience in designing, building, and programming robots. I’m excited to work collaboratively with others, develop my problem-solving skills, and participate in competitions that will challenge me to innovate.','N/A','1','1 hr atleast',0,1,0,5.5,'Absent'),
('Prathmesh shirsat','prathmeshshirsat25@gmail.com','SE','22272','SY6','7767951724',1,1,1,0,0,0,'N/A','Joining the robotics club excites me because it feels like a place where creativity meets technology I want to explore, experiment, and make cool things come alive.','Noo, tried basic projects','1','2 hrs',1,1,1,4.5,'Absent'),
('Ajay Agarkar','ajayagarkar0610@gmail.com','SE','22302','6','7757027311',0,1,0,0,0,0,'N/A','Gain experience working with other with similar interests','N/A','ONE','2hr',1,1,1,4.5,'Absent'),
('Asim Khan ','asimkhan12102005@gmail.com','SE','22307','6','7385306267',1,1,0,0,0,0,'N/A','I want to join the Robotics Club to apply my technical skills in a collaborative, hands-on environment and to learn from like-minded peers who are passionate about innovation. I’m excited to contribute to real-world projects and develop creative solutions to engineering challenges.','N/A','1','1 to 2 hours',1,0,0,5.5,'Absent'),
('Johaan Gholap','johaangholap4@gmail.com','SE','22335','6','8080562628',0,1,1,0,0,0,'N/A','I want to join the club due to growing interest in electronics and how they are used in robotics, as well as exploring different sections involved in building different types of robots','N/A','IEEE','1 hr',0,1,0,4.5,'Absent'),
('Tanmay sawant','tanmaysawant919@gmail.com','SE','22377','7','7447403636',0,1,1,0,0,0,'N/A','Cause I am eager to learn how the automation works and to know the time and efforts it takes for it .At this point I know nothing but am eager to dedicate my time for the club','N/A','Not in any','15 -30 mins ',0,0,1,4.5,'Absent'),
('Shruti Mundhe','shrutimundhe37@gmail.com','SE','22418','SY-7','8329757036',0,0,1,0,0,1,'N/A','I want to join the Robotics Club because I’m really interested in core electronics and aerospace. Robotics feels exciting since it mixes hardware and coding, and being in the club will help me learn new things, do hands-on projects, and grow in the field I want to pursue.\n','Yes, in school I had done a project on mBot where I learned basics like line following, obstacle avoidance and simple coding.','1','I can dedicate around 1–2 hours daily, and more during free time or before events and competitions when needed.',0,1,0,4.5,'Absent'),
('Rohan Tatar','13rohantatar@gmail.com','SE','22431','sy6','8482881303',1,1,0,0,0,1,'N/A','\nI want to join the PICT Robotics Club because:\n1.  I am passionate about applying my electronics and communication knowledge in practical projects.\n\n2. By joining the club, I will get opportunities to work on projects, learn from experienced seniors, and collaborate with like-minded people and also get help in my other projects. \n3. I am especially inclined to learn about microcontrollers, mechanisms, different firmwares and  middlewares, and automation while improving my problem-solving and project development skills.\n4. Ultimately, this will help me prepare for a future career in embedded systems / VLSI.','1. Sun Trecking Solar Panel Project : implemented using Arduino UNO and photoresistors, follows sun as it revolves around the sun for maximum power absorption. Used servo motors lithium batteries, Arduino UNO, voltage regulators, photoresistors to implement. \n\n2. Holomonic robot made at PICT Robotics workshop where me and my team integrated esp32 microcontroller, dabble app, mechanum wheels, hall sensor, motor drivers, motors, and batteries which could move in all directions based on the control from dabble app.\n\n3. Smart dustbin - interfaced capacitive moisture sensor to detect wet waste, dry waste and segregate them accordingly, and ultrasonic sensors to check if anyone nearby and 2 servo motors for segregation and opening dustbin lid. \n\n4. Currently working on 2 projects - traffic monitoring and control project for CEP where my team is working to dynamically change signal timings and accordingly display timings and signal 🚦 as per traffix situation. In cases of less traffic flow from one side it reduces the timers to effectively manage the traffic. \nOther project where i am working in a team is IIT Bombay E-Yantra robotics challenge where me and my team currently are learning about linux, python, ros humble and gazebo to implement in our halo battalion project where we have to autonomously manage cold storage. ','None ','2-3 hours ',0,1,1,6.5,'Absent'),
('Harshad Torave ','toraveharshad2005@gmail.com','SE','22447','SE8','8624937521',0,1,1,0,0,0,'.','As l am interested in the electronic and mechanical part and l am very passionate about learning them and l think this is the best club where I can learn thing properly ','No','Automobile club','1.30hr',0,0,1,5.5,'Absent'),
('Aditya Patil','adityapatil.anp@gmail.com','DSE','22460','F8','8767422617',1,0,0,0,0,0,'Computer','To gets hands on knowledge of robotics and impact of programming in it.','N/A','1','1 hour',0,1,0,6.5,'Absent'),
('Nakul Ganesh Jadhav','nakuljadhav2231@gmail.com','DSE','22476','SY 8','09637651263',1,1,0,1,0,0,'Electronics and Telecommunication ','I want to join robotics club because i m passionate about technology and engineering. I enjoy working with machines and programming.','N/A','1','1 hour and 30 minutes',0,1,1,5.5,'Absent'),
('Samarth kiran pawar','samarthkpawar7166@gmail.com','DSE','22477','8','8010814934',1,1,0,1,0,0,'Electronics ','To Learn practical applications of electronics, coding, and mechanical design. I enjoy working on innovative projects, and robotics combines all these skills','Na','1','1.30 hour',0,1,1,5.5,'Absent'),
('Yash Sarjerao Patil','yashpatil6944@gmail.com','DSE','22478','SY-8','9850419120',0,1,0,0,0,0,'Electronics and telecommunication ','Develop practical skills in electronics, computer programming, and AI as you work with different motors, sensors, and coding software to find complex solutions.','I have done two Projects during diploma \n1) Multi-functional Alphabot-2AR(Arduino UNO based)\nIn which, Bot perform various operations like line following, obstacle detection and also I implement servo motor based robotic arm to pick and place the object and ESP32 cam module for survilience.\nTools use for it: Arduino UNO, ESP32, HC-05 bluetooth module.\n\n2)Automated bell system with user interface \nIn which, we create a system that rung the bell automatically as per user input time in serial monitor.\nIf user input and real-time/current time is matches results rings the bell.\nTools used for it: Arduino UNO, DS3231 rtc','None','Depends on tasks ',0,1,0,5.5,'Absent'),
('Aditya Nitin Wargade ','adityawargade90@gmail.com','DSE','22480','S8','9421061985',1,0,0,0,0,0,'Computer Science ','To learn more about robots, improve my skills, and work with others on interesting projects.','N/A','0','1hrs',0,1,0,5.5,'Absent'),
('Prathmesh Sanjay Shinde ','prathmeshss94143@gmail.com','DSE','22487','VIII','9322131168',1,1,0,0,0,0,'Computer science ','I want to join the Robotics Club because I have always been passionate about robotics, coding, and building innovative projects. In school, my institution had a tie-up with STEM Robotics, where I actively participated and created several projects that gave me hands-on experience in the field. Later, I pursued a diploma in Computer Engineering, where I further developed my coding skills Robotics combines both my interests in hardware and software, and I believe being part of this club will allow me to learn, collaborate, and contribute to impactful projects while enhancing my skills.','N/A','1','1 hour',0,1,0,5.5,'Absent'),
('Om Lawand','omlawand101@gmail.com','DSE','22488','SY-8','9130387975',1,1,1,0,0,0,'As I have completed my Diploma in Mechatronics Engineering, my domain is associated with the integration of electronics, mechanical systems, and programming.','Due to my strong interest in IoT and Embedded Systems, and being fond of robotics, I want to join the Robotics Club., ','Yes. I have worked on Sahyog, a robotic artificial hand designed to assist differently-abled people, focusing on mechanical design, actuation, and control. I also developed ChakraVolt, a prototype for wireless EV charging using a 12V battery system, NodeMCU (ESP8266), LCD display, and IoT integration for monitoring battery status.','Currently Zero','1hr',1,0,0,6.5,'Absent'),
('Anjali Sawant','anjalisawantt5@gmail.com','DSE','22498','8','7385133946',1,1,0,0,1,0,'Computer engineering ','I’m fascinated to join robotics club as I want to explore the hardware world and how the real world projects are made using arduino, raspberry pi, jetson nano and more.','N/A','1','1-2 hours ',0,0,1,4.5,'Absent'),
('Laxman Gaidhankar ','laxmangaidhankar44@gmail.com','DSE','22501','8','8855013674',1,0,0,0,0,0,'Computer Engineering ','I\'m interested in joining the Robotics Club because I\'m curious to learn about robotics and its applications. I believe that participating in robotics projects will not only help me gain technical knowledge but also improve my communication and soft skills, such as teamwork, problem-solving, and time management. I\'m excited to work with like-minded individuals, share ideas, and learn from their experiences. I\'m looking forward to developing my skills and gaining a new perspective on robotics and its potential.\n','N/A','0','I can dedicate around 1-2 hours daily to the club.',1,1,1,5.5,'Absent'),
('Bhushan Abhimanyu More','bhushanmore999000@gmail.com','SE','23155','9','7558328680',1,1,0,0,0,1,'N/A','I want to join this club to learn new technologies in robotics. Currently I have zero knowlegde about robotics. I want to join this club in first year but for some reason I was unable to submit registration form.Recently I heard about ROS and I think that would be the great technology explore and learn. And also your recent achievement in ISRO gives me motivation to join this club and contribute to this club.','N/A','1','2 hrs ',0,0,1,6.5,'Absent'),
('Muskan Trisal','muskantrisal13@gmail.com','SE','23256','SY-10','6005398063',1,1,1,1,1,0,'N/A','A few months ago, my seniors were testing their drone for a competition, and I really enjoyed watching it. I have always been fascinated by this club although I don’t have any knowledge of robotics yet or know which domain I might be interested in. I have never done anything in this field before, but I want to explore it and find out whether it is truly something I want to pursue or just a fascination. I am also not sure what I can contribute right now, but I am willing to work hard and give my best if something catches my interest. ','N/A','Right now none','It depends',0,0,1,6.5,'Absent'),
('Rucha Katte','ruchakatte@gmail.com','SE','23286','10','9021325787',1,0,0,0,0,0,'N/A','I\'m super excited about robots and want to explore this domain. Would love to work upon robots.','N/A','1','1 hr ',0,0,1,4.5,'Absent'),
('Ishwari Sanjay Dyahadi ','ishwaridyahadi@gmail.com','SE','23309','Sy-11','9766901201',1,0,0,0,0,1,'NA','I want to join the Robotics Club because I’m interested in coding and want to use it to build bots. I’m excited to learn more about programming for automation and work with others on cool projects.','NA','One','3-4 hours',0,0,1,6.5,'Absent'),
('Onkar Nanaware ','onkarnanaware999@gmail.com','DSE','23363','SY11','9028624783',1,0,0,0,0,0,'Computer engineering ','I aim to join the Robotics Club to innovate, collaborate, and gain hands-on experience in building intelligent robotic systems that solve real-world problems','N/A','0','I can dedicate 2–3 hours daily and additional time on weekends to actively contribute to robotics projects and events',0,1,1,4.5,'Absent'),
('Soham Sunil Patil','patilsohamsunil@gmail.com','DSE','24185','SY-12 ','9082732904',1,0,0,0,1,0,'Computer Engineering ','I want to join this Club because I am really very very interested in learning how AI and hardware come together to solve  real world or physical problems.\nI am ready to contribute with my problem solving and programming skills and my time .\nBeing a part of this club will give me a opportunity to learn and grow.','No','0','Hour',1,0,0,4.5,'Absent'),
('Isha Suryawanshi ','suryawanshiisha143@gmail.com','SE','25123','13','9960938004',1,1,0,0,0,0,'N/A','I wanted to join in the first year but I was too scared of the interview, and I really regretted not joining it after knowing how hard everyone works there. So I\'m gonna try this year because I really wanna be a part of a community that works with a purpose. I\'m hoping to find like minded people and dedicate as much time as I can to it. ','N/A','One ','1 hr ',0,0,1,6.5,'Absent'),
('Sarang Gajanan Rao ','raosarang2006@gmail.com','SE','25156','G 13','9421140800',1,0,0,0,1,0,'NA','I love drones to be really honest and I am a weapons enthusiast this I love this tech where we can actually see the result rather than the abstract coding','Created a bluetooth controlled car using ultrasonic and bluetooth module ir sensors .  ','PASC, ART CIRCLE','not sure',0,0,1,4.5,'Absent'),
('Vikas Somuse','somuse.vikas34@gmail.com','SE','25170','SY-13','9421580157',1,1,0,0,0,0,'N/A','Im curious about robots and there working mainlly rovers which are used in space missions and I would like to learn buliding them in team','N/A','2','2 hrs',1,0,0,6.5,'Absent'),
('Shivam Ranjit Bhuskute ','bhuskuteshivam8@gmail.com','DSE','25178','SY13','9420836345',1,0,0,0,0,0,'Computer engineering ','I want to join the Robotics Club because I am deeply interested in the fundamental connection between software and hardware. I\'m passionate about low-level programming and I\'ve also been teaching myself about compiler design and assemblers and currently working on building a custom assembler too. So I\'m really interested in application of low level programming in robotics and see how our code directly transforms into physical actions and this club represents the perfect opportunity to combine my software knowledge on building real-world projects, and learn and do something innovative.','N/A','0','2hrs',0,0,1,5.5,'Absent'),
('Parth Thakre','parthakre114@gmail.com','DSE','25187','A','7020625024',1,1,0,0,0,0,'Branch: IT (But I have been working in cybersecurity for these 3 years of diploma)','I want to work on hardware. I have a lot of experience in software side, but I always wondered how these things work. In my diploma i was part of a lot of tech clubs & communities in Nagpur. Being a DSE in Pict now I want to explore and connect with good people who share this kind of enthusiasm about tech like me. ','In my diploma, with the hardware kit provided to the college by IIT Bombay E yantra team, I assembled the robo, it had IR sensors with 4 wheels (like a car). I programmed the Arduino to make it run as a motion sensing car. I tried multiple variations manipulating the speed of each of the 4 wheels. It was a great experience of project based learning.','1(Artcircle)','1-2 Hrs',1,1,1,4.5,'Absent'),
('ferris bueller','N/A','DSE','69696','N/A','6969696969',0,1,1,1,0,NULL,'N/A','N/A','N/A','N/A','69 ours',NULL,NULL,NULL,NULL,'Present'),
('Pratik Vijay Dhaktode ','pratikd1707@gmail.com','DSE','CE21465','SY-4','9356972408',1,0,0,0,0,0,'Information Technology ','Curious and Excited about building real worlds projects ','I have worked on various real world AI-ML-DL projects \n\n1] Sar Image Colorization using Deep Learning [SIH\'24 Winning Project of mine] \n\n2] Real time tracking of Truck container filling and not filling, Hyper tuned Yolo v3 on my custom dataset gained me 98% accuracy\n\n3] Real time number identifier using open CV which access our camera and identify the number \n\n4] Now currently I am working on RAG + LLM Hyper tunning Project for our upcoming SIH\'25','Here in Pict I am not in any club ','Depends on how much work is their for me sometimes whole days or some time few hours ',0,0,1,4.5,'Absent');
/*!40000 ALTER TABLE `sy` ENABLE KEYS */;
UNLOCK TABLES;
commit;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2025-09-17 23:03:04
