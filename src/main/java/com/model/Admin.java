package com.model;

public class Admin {
	private int adminid;
	private String adminname;
	private String password;
	private String email;
	private long mobile;
	
	public Admin() {
		
	}

	public Admin(int adminid, String adminname, String password, String email, long mobile) {
		super();
		this.adminid = adminid;
		this.adminname = adminname;
		this.password = password;
		this.email = email;
		this.mobile = mobile;
	}

	public int getAdminid() {
		return adminid;
	}

	public void setAdminid(int adminid) {
		this.adminid = adminid;
	}

	public String getAdminname() {
		return adminname;
	}

	public void setAdminname(String adminname) {
		this.adminname = adminname;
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

	public long getMobile() {
		return mobile;
	}

	public void setMobile(long mobile) {
		this.mobile = mobile;
	}

	@Override
	public String toString() {
		return "Admin [adminid=" + adminid + ", adminname=" + adminname + ", password=" + password + ", email=" + email
				+ ", mobile=" + mobile + "]";
	}
	
	
}
