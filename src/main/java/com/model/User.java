package com.model;

public class User {
	private int userid;
	private String password;
	private String fullname;
	private String username;
	private int age;
	private String email;
	private long mobile;
	private int constid;
	
	public User() {
		
	}
	public int getUserid() {
		return userid;
	}
	public void setUserid(int userid) {
		this.userid = userid;
	}
	public String getPassword() {
		return password;
	}
	public void setPassword(String password) {
		this.password = password;
	}
	public String getFullname() {
		return fullname;
	}
	public void setFullname(String fullname) {
		this.fullname = fullname;
	}
	public String getUsername() {
		return username;
	}
	public void setUsername(String username) {
		this.username = username;
	}
	public int getAge() {
		return age;
	}
	public void setAge(int age) {
		this.age = age;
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
	public int getConstid() {
		return constid;
	}
	public void setConstid(int constid) {
		this.constid = constid;
	}
	public User(int userid, String password, String fullname, String username, int age, String email, long mobile,
			int constid) {
		super();
		this.userid = userid;
		this.password = password;
		this.fullname = fullname;
		this.username = username;
		this.age = age;
		this.email = email;
		this.mobile = mobile;
		this.constid = constid;
	}
	@Override
	public String toString() {
		return "User [userid=" + userid + ", password=" + password + ", fullname=" + fullname + ", username=" + username
				+ ", age=" + age + ", email=" + email + ", mobile=" + mobile + ", constid=" + constid + "]";
	}

	
}
