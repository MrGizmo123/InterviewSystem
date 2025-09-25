import React, { useState } from "react";
import "./CandidateForm.css";

const host = "61.2.229.140:34758";//"192.168.1.51:25566"

export default function CandidateForm() {
    const [formData, setFormData] = useState({
	name: "",
	year: "SE",
	roll: "",
	contact: "",
	domains: [],
	time: "",
    });

    const handleChange = (e) => {
	const { name, value, type, checked } = e.target;

	if (type === "checkbox") {
	    setFormData((prev) => {
		const updatedDomains = checked
		      ? [...prev.domains, value]
		      : prev.domains.filter((d) => d !== value);
		return { ...prev, domains: updatedDomains };
	    });
	} else {
	    setFormData((prev) => ({ ...prev, [name]: value }));
	}
    };

    const handleSubmit = (e) => {
	e.preventDefault();
	console.log("Candidate Info:", formData);

	const url = "http://" + host + "/addNewCandidate"; 
	
	const options = {
	    method: 'POST', 
	    headers: {
		'Content-Type': 'application/json' 
	    },
	    body: JSON.stringify(formData) 
	};

	setFormData({
	    name: "",
	    year: "SE",
	    roll: "",
	    contact: "",
	    domains: [],
	    time: "",
	});
	
	fetch(url, options);
    };

    return (
	<div className="form-page">
	    <header className="form-header">
		<div className="logo">CF</div>
		<div className="header-text">
		    <div className="title">Candidate Form</div>
		    <div className="subtitle">Onspot Registration</div>
		</div>
	    </header>

	    <div className="form-container">
		<form className="candidate-form" onSubmit={handleSubmit}>
		    <label>
			Name:
			<input
			    type="text"
			    name="name"
			    value={formData.name}
			    onChange={handleChange}
			    required
			/>
		    </label>

		    <div className="radio-group">
			<span>Year:</span>
			<label>
			    <input
				type="radio"
				name="year"
				value="SE"
				checked={formData.year === "SE"}
				onChange={handleChange}
			    />
			    SE
			</label>
			<label>
			    <input
				type="radio"
				name="year"
				value="DSE"
				checked={formData.year === "DSE"}
				onChange={handleChange}
			    />
			    DSE
			</label>
		    </div>

		    <label>
			Roll Number:
			<input
			    type="text"
			    name="roll"
			    value={formData.roll}
			    onChange={handleChange}
			    required
			/>
		    </label>

		    <label>
			Contact Number:
			<input
              type="text"
              name="contact"
              value={formData.contact}
              onChange={handleChange}
              required
            />
          </label>

          <div className="checkbox-group">
            <span>Domains:</span>
            {["Coding", "Electronics", "Mechanical", "Video Editing and Designing", "Sponsorships"].map(
              (domain) => (
                <label key={domain}>
                  <input
                    type="checkbox"
                    name="domains"
                    value={domain}
                    checked={formData.domains.includes(domain)}
                    onChange={handleChange}
                  />
                  {domain}
                </label>
              )
            )}
          </div>

          <label>
            Daily Time Commitment:
            <input
              type="text"
              name="time"
              placeholder="e.g., 2 hours"
              value={formData.time}
              onChange={handleChange}
              required
            />
          </label>

          <button type="submit" className="submit-btn">
            Submit
          </button>
        </form>
      </div>
    </div>
  );
}
