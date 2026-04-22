package com.mydbhos.myapp.member.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.DataAccessException;
import org.springframework.dao.DuplicateKeyException;
import org.springframework.stereotype.Service;

import com.mydbhos.myapp.member.dao.IMemberDAO;
import com.mydbhos.myapp.member.vo.MemberVO;
@Service
public class MemberService {
	
	@Autowired
	
	IMemberDAO dao;
	
	public void insertMember(MemberVO vo) throws  DuplicateKeyException
    												,DataAccessException
    												,Exception {
		int result = dao.insertMember(vo);
		if(result == 0) {
		throw new Exception();
			}
		}
	
	public MemberVO getMemberById(MemberVO vo) throws Exception {
		
		MemberVO user =dao.getMemberById(vo);
		System.out.println(user);
		if(user == null) {
			throw new Exception();
		}
		return user;		
	}

}
