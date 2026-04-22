package com.mydbhos.myapp.hospitial.web;

import com.mydbhos.myapp.hospitial.dao.IHospitialDAO;
import com.mydbhos.myapp.hospitial.service.HospitialService;
import com.mydbhos.myapp.hospitial.vo.HospitialVO;
import com.mydbhos.myapp.member.vo.MemberVO;
import com.mydbhos.myapp.reservation.service.ReservationService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import javax.servlet.http.HttpSession;
import java.util.List;

@Controller
public class HospitialController {

    @Autowired
    private HospitialService service;

    @Autowired
    private IHospitialDAO dao;

    @Autowired
    private ReservationService reservationService;

    // 전체 병원 목록 조회
    @GetMapping("/hospitals")
    public String getHospitalList(Model model) {
        List<HospitialVO> hospitalList = dao.getAllHospitals();
        model.addAttribute("hospitalList", hospitalList);
        return "hospitalList"; 
    }

    // 로그인한 사용자의 예약 병원만 지도에 마커 표시
    @GetMapping("/hospital/map")
    public String showHospitalMap(HttpSession session, Model model) {

        // 로그인 여부 확인
        MemberVO loginMember = (MemberVO) session.getAttribute("loginUser"); // 또는 loginMember

        List<HospitialVO> hospitalList;

        // 로그인 X → 전체 병원 표시
        if (loginMember == null) {
            hospitalList = service.getAllHospitals();
        } else {
            // 로그인 O → 예약 병원 조회
            String memberId = loginMember.getId();
            List<Integer> reservedHospitalIds = reservationService.getHospitalIdsByMemberId(memberId);

            // 예약 O → 예약 병원만 표시 / 예약 X → 전체 병원 표시
            if (reservedHospitalIds == null || reservedHospitalIds.isEmpty()) {
                hospitalList = service.getAllHospitals();
            } else {
                hospitalList = service.getHospitalsByIds(reservedHospitalIds);
            }
        }

        // openHours 정리
        for (HospitialVO hosp : hospitalList) {
            String hours = hosp.getOpenHours();
            if (hours == null || "null".equalsIgnoreCase(hours.trim())) {
                hosp.setOpenHours("정보 없음");
            }
        }

        model.addAttribute("hospitalList", hospitalList);
        return "hospitalMap";
    }
}
