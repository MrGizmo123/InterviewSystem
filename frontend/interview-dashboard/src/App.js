import React, { useEffect, useState, useRef } from "react";

import "./CandidateDashboard.css";

const host = "61.2.229.140:34758";//"192.168.1.53:25566";
const fetch = require('fetch-retry')(global.fetch);

export default function CandidateInterviewDashboard() {
    const [candidate, setCandidate] = useState({
	name: "Aisha Patel",
	phone: "9999999999",
	daily_time: "1 hour",
	year: "DSE",
	roll_number: "22249",
	skills: ["React", "TypeScript", "CSS", "Accessibility", "Testing"],
	attended_last_year_workshop: "Attended last years workshop",
	misc: [{topic : "notes", content : "asdfasdf"}]
    });

    const [scores, setScores] = useState({
	technical: 1,
	communication: 1,
	culture: 1,
	problemSolving: 1,
    });

    const [comments, setComments] = useState("");
    const [interviewer, setInterviewer] = useState({ roll_number: "" , room_number: ""});
    const [loggedIn, setLoggedIn] = useState(false);
    const [noCandidate, setNoCandidate] = useState(true);

    const START_SECONDS = 60 * 10;
    const [secondsLeft, setSecondsLeft] = useState(START_SECONDS);
    const timerRef = useRef(null);
    const [isRunning, setIsRunning] = useState(true);

    
    const fetchFunc = async () => {
	
	if (loggedIn)
	{

	    const response1 = await fetch("http://" + host + "/requestNewCandidate/" + interviewer.roll_number + "/" + interviewer.room_number, {retries:3, retryDelay:800})

	    const result1 = await response1.json();
	    console.log(result1["roll_number"]);
	    
	    if (result1["roll_number"] === "No SYs")
	    {
		setNoCandidate(true);
		return;
	    }

	    setNoCandidate(false);
	    const response = await fetch("http://" + host + "/getData/" + result1["roll_number"], {retries:3, retryDelay:800});

	    if (!response.ok)
		setCandidate({...candidate, name: "Error"});

	    const result = await response.json();
	    console.log(result);

	    let skills = [];
	    
	    if (result["coding"])
		skills.push("Coding");
	    if (result["electronics"])
		skills.push("Electronics");
	    if (result["mechanical"])
		skills.push("Mechanical");
	    if (result["video_editing"])
		skills.push("Video Editing");
	    if (result["sponsorship"])
		skills.push("Sponsorship");

	    let misc_info = [];

	    if (result["reason_for_applying"].length > 7)
		misc_info.push({topic: "Reason For Applying", content: result["reason_for_applying"]});
	    if (result["describe_projects"].length > 7)
		misc_info.push({topic: "Projects", content: result["describe_projects"]});
	    if (result["diploma_domain"].length > 7)
		misc_info.push({topic: "Diploma Domain", content: result["diploma_domain"]});

	    let last_year_workshop =
		result["attended_last_workshop"] ?
		"Attended last years workshop" :
		"Did not attend last years workshop";

	    setSecondsLeft((s) => 600);

	    setScores({
		technical: 1,
		communication: 1,
		culture: 1,
		problemSolving: 1,
	    });

	    setComments("");
	    
	    setCandidate({...candidate,
			  attended_last_year_workshop: last_year_workshop, 
			  roll_number: result["roll_number"],
			  year: result["year"],
			  daily_time: result["hom_much_time_for_robotic"],
			  misc: misc_info,
			  phone: result["contact"],
			  skills: skills,
			  name: result["name"]});
	}
    };
    
    useEffect(() => {
	if (isRunning) {
	    timerRef.current = setInterval(() => {
		setSecondsLeft((s) => {
		    if (s <= 1) {
			clearInterval(timerRef.current);
			setIsRunning(false);
			return 0;
		    }
		    return s - 1;
		});
	    }, 1000);
	}
	return () => clearInterval(timerRef.current);
    }, [loggedIn, noCandidate]);

    useEffect(() => {


	fetchFunc();
    }, [loggedIn, interviewer]);

    const formatTime = (secs) => {
	const m = Math.floor(secs / 60).toString().padStart(2, "0");
	const s = (secs % 60).toString().padStart(2, "0");
	return `${m}:${s}`;
    };

    const handleScoreChange = (key, value) => {
	const num = Number(value);
	if (Number.isNaN(num)) return;
	const clamped = Math.max(0, Math.min(100, Math.round(num)));
	setScores((prev) => ({ ...prev, [key]: clamped }));
    };

    const handleWheel = (key, e) => {
	e.preventDefault();
	const delta = e.deltaY < 0 ? 1 : -1;
	setScores((prev) => {
	    const newScore = Math.max(0, Math.min(100, prev[key] + delta));
	    return { ...prev, [key]: newScore };
	});
    };

    const avgScore = Math.round(
	(scores.technical + scores.communication + scores.culture + scores.problemSolving) / 4
    );

    const addFiveMinutes = () => setSecondsLeft((s) => s + 300);
    const progressPercent = (secondsLeft / START_SECONDS) * 100;

    const submitEval = async () => {

	
	
	const url = "http://" + host + "/submitEval"; 
	
	const dataToSend = {
	    technical_rating: scores['technical'],
	    communication_rating: scores['communication'],
	    co_domain_rating: scores['culture'],
	    problem_solving_rating: scores['problemSolving'],
	    comment: comments,
	    interviewer: interviewer['roll_number'],
	    interviewee: candidate['roll_number']
	};

	const options = {
	    method: 'POST', 
	    headers: {
		'Content-Type': 'application/json' 
	    },
	    body: JSON.stringify(dataToSend)
	};

	await fetch(url, options);

	fetchFunc();
	
    };

    const handleChange = (e) => {
	const { name, value, type, checked } = e.target;
	
	setInterviewer((prev) => {
	    if (checked)
		return { ...prev, room_number: value };
	    else
		return prev;
	});

    };

    if (!loggedIn) {
	return (
	    <div className="login-form">
		<h2>Interviewer Login</h2>
		<div className="form-group">
		    <label>Roll Number</label>
		    <input
			type="text"
			value={interviewer.name}
			onChange={(e) => setInterviewer({ ...interviewer, roll_number: e.target.value })}
			placeholder="Enter your roll number"
		    />
		    <div className="login-radio-container">
			<label>
			    <input
				type="radio"
				name="room"
				value="A1-111"
				checked={interviewer.room_number === "A1-111"}
				onChange={handleChange}
			    />
			    A1-111
			</label>
			<label>
				  <input
				      type="radio"
				      name="room"
				      value="A1-112"
				      checked={interviewer.room_number === "A1-112"}
				      onChange={handleChange}
				  />
			    A1-112
			</label>
			<label>
				  <input
				      type="radio"
				      name="room"
				      value="A1-115"
				      checked={interviewer.room_number === "A1-115"}
				      onChange={handleChange}
				  />
			    A1-115
			</label>
		    </div>
		</div>
		<button onClick={() => setLoggedIn(true)}>Start Interview</button>
	    </div>
	);
    }

    if (noCandidate)
    {
	return(
	    <div className="login-form">
		<h2>Interviewer Login</h2>
		<div className="form-group">
		    <label>No candidates matching your domains are present</label>
		</div>
		<button onClick={() => fetchFunc()}>Retry</button>
	  </div>
	);
    }

    return (
	<div className="dashboard">
	    <div className="container">
		<header
		    className="topbar"
		    style={{
			background: `linear-gradient(to right, #f48fb1 ${progressPercent}%, #fce4ec ${progressPercent}%)`,
		    }}
		>
		    <div className="title-section">
			<div className="logo">CI</div>
			<div>
			    <div className="title">Candidate Interview</div>
			    <div className="subtitle">Panel: Frontend Team</div>
			</div>
		    </div>

		    <div className="timer-section">
			<div className="timer-label">Time left</div>
			<div className="timer-display">{formatTime(secondsLeft)}</div>
			<div className="timer-controls">
			     <button onClick={addFiveMinutes}>+5 mins</button>
			</div>
		    </div>
		</header>

		<div className="content">
		    <aside className="sidebar wider">
			<div className="sidebar-header">
			    <img
				src={`https://ui-avatars.com/api/?name=${encodeURIComponent(candidate.name)}&background=EDE7F6&color=6B21A8&size=128`}
				alt="avatar"
				className="avatar"
			    />
			    <div className="candidate-info">
				<div className="candidate-name">{candidate.name}</div>
				<div className="candidate-role">{candidate.roll_number}, {candidate.year}</div>
			    </div>
			</div>

			<div className="sidebar-details">
			    <div>
				<strong>Domains:</strong>
				<div className="skills">
				    {candidate.skills.map((s) => (
					<span key={s} className="skill-tag">{s}</span>
				    ))}
				</div>
				<br></br>
				<div><strong>Daily Time Contribution:</strong><br></br>{candidate.daily_time}</div>
				<br></br>
				<div><strong>{candidate.attended_last_year_workshop}</strong></div>
			    </div>

			    {candidate.misc.map((s) => (
				<div key={s.topic} className="info-box">
				    <div className="info-title">{s.topic}</div>
				    <div className="info-content">{s.content}</div>
				</div>
			    ))}
			</div>
		    </aside>

		    <main className="main-content">
			<div className="evaluation-header">
			    <h2>Evaluation</h2>
			    <div className="avg-score">Average score: {avgScore}</div>
			</div>

			<div className="evaluation-section">
			    <div className="attribute">
				<label>Domain Knowledge</label>
				<div className="progress-bar">
				    <div style={{ width: `${scores.technical * 10}%` }} className="fill technical"></div>
				</div>
				<input
				    type="number"
				    min={0}
				    max={10}
				    value={scores.technical}
				    onChange={(e) => handleScoreChange("technical", e.target.value)}
				    className="score-input"
				/>
			    </div>

			    <div className="attribute">
				<label>Communication</label>
				<div className="progress-bar">
				    <div style={{ width: `${scores.communication * 10}%` }} className="fill communication"></div>
				</div>
				<input
				    type="number"
				    min={0}
				    max={10}
				    value={scores.communication}
				    onChange={(e) => handleScoreChange("communication", e.target.value)}
				    className="score-input"
				/>
			    </div>

			    <div className="attribute">
				<label>Co Domain Knowledge</label>
				<div className="progress-bar">
				    <div style={{ width: `${scores.culture * 10}%` }} className="fill culture"></div>
				</div>
				<input
				    type="number"
				    min={0}
				    max={10}
				    value={scores.culture}
				    onChange={(e) => handleScoreChange("culture", e.target.value)}
				    className="score-input"
				/>
			    </div>

			    <div className="attribute">
				<label>Problem Solving</label>
				<div className="progress-bar">
				    <div style={{ width: `${scores.problemSolving * 10}%` }} className="fill problem"></div>
				</div>
				<input
				    type="number"
				    min={0}
				    max={10}
				    value={scores.problemSolving}
				    onChange={(e) => handleScoreChange("problemSolving", e.target.value)}
				    className="score-input"
				/>
			    </div>

			    <div className="comments">
				<label>Comments</label>
				<textarea
				    value={comments}
				    onChange={(e) => setComments(e.target.value)}
				    rows={4}
				    placeholder="Write interviewer notes..."
				/>
			    </div>

			    <div className="actions">
				<button className="submit" onClick={() => { submitEval(); }}>Submit</button>
				<button
				    onClick={() => {
					setScores({ technical: 0, communication: 0, culture: 0, problemSolving: 0 });
					setComments("");
				    }}
				    className="clear"
				>
				    Clear
				</button>
			    </div>
			</div>
		    </main>
		</div>
	    </div>
	</div>
    );
}
