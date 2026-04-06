package com.model;

public class User_Vote {
	
	private int sno;
	private int userid;
	private int constid;
	
	public User_Vote() {
		
	}

	public User_Vote(int sno, int userid, int constid) {
		super();
		this.sno = sno;
		this.userid = userid;
		this.constid = constid;
	}

	public int getSno() {
		return sno;
	}

	public void setSno(int sno) {
		this.sno = sno;
	}

	public int getUserid() {
		return userid;
	}

	public void setUserid(int userid) {
		this.userid = userid;
	}

	public int getConstid() {
		return constid;
	}

	public void setConstid(int constid) {
		this.constid = constid;
	}

	@Override
	public String toString() {
		return "User_Vote [sno=" + sno + ", userid=" + userid + ", constid=" + constid + "]";
	}

	
}
