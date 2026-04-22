package com.mydbhos.myapp.reservation.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.mydbhos.myapp.reservation.dao.IReservationDAO;
import com.mydbhos.myapp.reservation.vo.ReservationVO;

@Service
public class ReservationService {
	@Autowired
	private IReservationDAO dao;
	   public void insertReservation(ReservationVO vo) throws Exception {
	        int result = dao.insertReservation(vo);
	        if (result == 0) {
	            throw new Exception("예약 등록 실패");
	        }
	   
	   }
	   public List<ReservationVO> getReservationsByMemberId(String memberId) {
	        return dao.getReservationsByMemberId(memberId);
	    }
	   public int updateReservationStatus(int id, String status) {
		   return dao.updateReservationStatus(id, status);
	   }
	   
	   public int deleteReservation(int id) {
		   return dao.deleteReservation(id);
	   }
	   public List<Integer> getHospitalIdsByMemberId(String memberId) {
		    return dao.getHospitalIdsByMemberId(memberId);
		}
}
