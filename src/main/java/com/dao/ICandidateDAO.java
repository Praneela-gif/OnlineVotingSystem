package com.dao;

import java.util.List;

import com.model.Candidate;

public interface ICandidateDAO {
	public boolean insertCandidate(Candidate c);
	//public Candidate selectCandidate(Candidate c);
	public List<Candidate> getAllCandidates();
	public Candidate getCandidateById(int id);
	public boolean deleteCandidate(int id);
	public boolean updateCandidate(Candidate c);
	public List<Candidate> getCandidatesByConstituency(int constid);
	
}
