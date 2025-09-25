import React, { useState, useEffect } from "react";
import "./AdminCandidateList.css";

const host = "61.2.229.140:34758";//"192.168.1.53:25566";

export default function AdminCandidateList() {
    const initialCandidates = [];

    const initialMessages = [{interviewer: "Hrushikesh", interviewee: "XYZ", room: "A3-007"}];

    const [search, setSearch] = useState("");
    const [candidates, setCandidates] = useState(initialCandidates);
    const [messages, setMessages] = useState(initialMessages);
    
    const [count, setCount] = useState(0);

    useEffect(() => {
	// This function will run every 2 seconds
	let prev = count;
	const intervalId = setInterval(() => {
	    setCount(prev++); // Update state
	}, 2000); // 2000 milliseconds = 2 seconds

	// Cleanup function: This runs when the component unmounts
	// or when the dependencies of useEffect change (in this case, an empty array means it runs once)
	return () => {
	    clearInterval(intervalId);
	};
    }, []); // Empty dependency array means this effect runs only once on mount

    useEffect(() => {

	const fetchFunc = async () => {

	    const response1 = await fetch("http://" + host + "/getMessages");

	    if (!response1.ok)
		return

	    const result1 = await response1.json();
	    console.log(result1);

	    setMessages(result1);

	    	    
	    const response = await fetch("http://" + host + "/getCandidates");

	    if (!response.ok)
		return

	    const result = await response.json();
	    console.log(result);

	    let cand_list = []
	    
	    for (const entry of result)
	    {
		if (entry["status"] === "Absent" || entry["status"] === "Present")
		    cand_list.push({
			name : entry["name"],
			roll : entry["roll_number"],
			present : entry["status"] === "Present"
		    });
	    }

	    setCandidates(cand_list);
	};

	fetchFunc();
    }, [count]);
    
    const togglePresent = (roll) => {
	for (const c of candidates)
	{
	    if (c.roll === roll)
	    {
		if (c.present)
		    fetch("http://" + host + "/markAbsent/" + c.roll)
		else
		    fetch("http://" + host + "/markPresent/" + c.roll)
	    }
	}
	
	setCandidates((prev) =>
	    prev.map((c) =>
		c.roll === roll ? { ...c, present: !c.present } : c
	    )
	);
    };

    const filtered = candidates
	  .filter((c) =>
	      c.name.toLowerCase().includes(search.toLowerCase())
	  )
	  .sort((a, b) => {
	      if (a.present === b.present) {
		  return a.roll.localeCompare(b.roll);
	      }
	      return a.present ? -1 : 1; // Present first
	  });

    return (
	<div className="admin-page">
	    <header className="admin-header">
		<div className="logo">CL</div>
		<div className="header-text">
		    <div className="title">Candidate List</div>
		    <div className="subtitle">Administrator View</div>
		</div>
	    </header>

	    <div className="admin-main">
		<div className="admin-content">
		    <div className="search-bar">
			<input
			    type="text"
			    placeholder="Search by name..."
			    value={search}
			    onChange={(e) => setSearch(e.target.value)}
			/>
		    </div>

		    <div className="candidate-list">
			<table>
			    <thead>
				<tr>
				    <th>Roll No</th>
				    <th>Name</th>
				    <th>Status</th>
				    <th>Action</th>
				</tr>
			    </thead>
			    <tbody>
				{filtered.map((c) => (
				    <tr key={c.roll}>
					<td>{c.roll}</td>
					<td>{c.name}</td>
					<td>
					    {c.present ? (
						<span className="status present">Present</span>
					    ) : (
						<span className="status absent">Absent</span>
					    )}
					</td>
					<td>
					    <button
						className={c.present ? "unmark-btn" : "mark-btn"}
						onClick={() => togglePresent(c.roll)}
					    >
						{c.present ? "Unmark" : "Mark Present"}
					    </button>
					</td>
				    </tr>
				))}
				{filtered.length === 0 && (
				    <tr>
					<td colSpan="4" className="no-results">
					    No candidates found
					</td>
				    </tr>
				)}
			    </tbody>
			</table>
		    </div>
		</div>

		{/* Static Sidebar */}
		<div className="candidate-sidebar">
		    <h3>Messages</h3>
		    
		    {messages.map((c) => (
			<div className="info-box">
			    <p> Please send {c.interviewee} to {c.interviewer} in room {c.room} </p>
			    <button
				className="accept-btn"
				onClick={() => {fetch("http://" + host + "/sentCandidate/" + c.interviewer + "/" + c.interviewee)}}
			    >
				Done
			    </button>
			</div>
		    ))}
		    
		</div>
	    </div>
	</div>
    );
}
