package com.mydbhos.myapp.reservation.dao;

import java.util.List;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import com.mydbhos.myapp.reservation.vo.ReservationVO;

@Mapper
public interface IReservationDAO {

    // 1. 예약 생성
    public int insertReservation(ReservationVO reservation);

    // 2. 특정 회원의 예약 목록 조회
    public List<ReservationVO> getReservationsByMemberId(String memberId);

  

    // 5. 예약 상태 업데이트
    int updateReservationStatus(@Param("id") int id, @Param("status") String status);

    // 6. 예약 삭제
    public int deleteReservation(int id);

    List<Integer> getHospitalIdsByMemberId(String memberId);
    
}
