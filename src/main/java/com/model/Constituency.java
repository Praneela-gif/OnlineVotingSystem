package com.model;

public class Constituency {
	private int constid;
	private String conname;
	
	public Constituency() {
		
	}

	public Constituency(int constid, String conname) {
		super();
		this.constid = constid;
		this.conname = conname;
	}

	public int getConstid() {
		return constid;
	}

	public void setConstid(int constid) {
		this.constid = constid;
	}

	public String getConname() {
		return conname;
	}

	public void setConname(String conname) {
		this.conname = conname;
	}

	@Override
	public String toString() {
		return "Constituency [constid=" + constid + ", conname=" + conname + "]";
	}
	
}
