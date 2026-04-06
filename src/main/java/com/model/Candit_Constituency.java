package com.model;

public class Candit_Constituency {
	
	private int canconsid;
	private int canditid;
	private int constid;
	
	public Candit_Constituency() {
		
	}

	public Candit_Constituency(int canconsid, int canditid, int constid) {
		super();
		this.canconsid = canconsid;
		this.canditid = canditid;
		this.constid = constid;
	}

	public int getCanconsid() {
		return canconsid;
	}

	public void setCanconsid(int canconsid) {
		this.canconsid = canconsid;
	}

	public int getCanditid() {
		return canditid;
	}

	public void setCanditid(int canditid) {
		this.canditid = canditid;
	}

	public int getConstid() {
		return constid;
	}

	public void setConstid(int constid) {
		this.constid = constid;
	}

	@Override
	public String toString() {
		return "Candit_Constituency [canconsid=" + canconsid + ", canditid=" + canditid + ", constid=" + constid + "]";
	}
	
}
