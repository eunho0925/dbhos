package com.mydbhos.myapp.member.dao;

import java.util.List;

import org.apache.ibatis.annotations.Mapper;
import com.mydbhos.myapp.member.vo.MemberVO;

@Mapper
public interface IMemberDAO {

    // 회원가입
    public int insertMember(MemberVO member);

    // 로그인용 ID 조회
    public MemberVO getMemberById(MemberVO vo);

   
}
