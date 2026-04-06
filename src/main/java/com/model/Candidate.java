package com.model;

public class Candidate {

	private int canditid;
	private String cname;
	private String password;
	private String email;
	private String partyname;
	private long mobile;
	private int constid;
	private int votes;
	 
	public Candidate() {
		
	}

	public Candidate(int canditid, String cname, String password, String email, String partyname, long mobile,int constid,int votes) {
		super();
		this.canditid = canditid;
		this.cname = cname;
		this.password = password;
		this.email = email;
		this.partyname = partyname;
		this.mobile = mobile;
		this.constid=constid;
		this.votes=votes;
	}

	public int getCanditid() {
		return canditid;
	}

	public void setCanditid(int canditid) {
		this.canditid = canditid;
	}

	public String getCname() {
		return cname;
	}

	public void setCname(String cname) {
		this.cname = cname;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getPartyname() {
		return partyname;
	}

	public void setPartyname(String partyname) {
		this.partyname = partyname;
	}

	public long getMobile() {
		return mobile;
	}

	public void setMobile(long mobile) {
		this.mobile = mobile;
	}

	public int getConstid() {
		return constid;
	}

	public void setConstid(int constid) {
		this.constid = constid;
	}

	public int getVotes() {
		return votes;
	}

	public void setVotes(int votes) {
		this.votes = votes;
	}

	@Override
	public String toString() {
		return "Candidate [canditid=" + canditid + ", cname=" + cname + ", password=" + password + ", email=" + email
				+ ", partyname=" + partyname + ", mobile=" + mobile + ", constid=" + constid + ", votes=" + votes + "]";
	}

	
	
}
