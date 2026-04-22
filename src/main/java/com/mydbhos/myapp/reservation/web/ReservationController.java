package com.mydbhos.myapp.reservation.web;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.mydbhos.myapp.hospitial.dao.IHospitialDAO;
import com.mydbhos.myapp.hospitial.vo.HospitialVO;
import com.mydbhos.myapp.reservation.service.ReservationService;
import com.mydbhos.myapp.reservation.vo.ReservationVO;

@Controller
public class ReservationController {

    @Autowired
    private ReservationService service;

    @Autowired
    private IHospitialDAO dao; // 병원 DAO

    @GetMapping("/new")
    public String showReservationForm(Model model, HttpSession session) {
        List<HospitialVO> hospitals = dao.getAllHospitals();
        model.addAttribute("hospitalList", hospitals);

        String now = new SimpleDateFormat("yyyy-MM-dd HH:mm").format(new Date());
        model.addAttribute("serverTime", now);

        // ✅ 로그인 사용자 정보에서 memberId 추출
        Object loginUserObj = session.getAttribute("loginUser"); // 또는 loginMember

        String memberId = null;
        if (loginUserObj == null) {
            return "redirect:/login"; // 로그인 안 했으면 로그인 페이지로
        }
        if (loginUserObj != null) {
            memberId = ((com.mydbhos.myapp.member.vo.MemberVO) loginUserObj).getId();
        }

        model.addAttribute("memberId", memberId); // JSP로 전달

        return "reservation/form";
    }

    // 예약 등록 처리
    @PostMapping("/new")
    public String createReservation(ReservationVO vo, Model model) {
        try {
            service.insertReservation(vo);
            model.addAttribute("message", "예약완료.");
            return "redirect:/";
        } catch (Exception e) {
            model.addAttribute("error", "예약 실패: " + e.getMessage());
            return "reservation/form";
        }
    }

    // 내 예약 목록 보기
    @GetMapping("/myReservations")
    public String viewMyReservations(HttpSession session, Model model) {
        String formattedDate = new SimpleDateFormat("yyyy-MM-dd HH:mm").format(new Date());
        model.addAttribute("serverTime", formattedDate);

        String memberId = (String) session.getAttribute("memberId");
        if (memberId == null) {
            return "redirect:/login";
        }

        // 예약 목록 조회
        List<ReservationVO> reservations = service.getReservationsByMemberId(memberId);

        // 병원 목록 조회 및 ID → 이름 매핑
        List<HospitialVO> hospitals = dao.getAllHospitals();
        Map<Integer, String> hospitalMap = new HashMap<>();
        for (HospitialVO hosp : hospitals) {
            hospitalMap.put(hosp.getId(), hosp.getName());
        }

        // 각 예약에 병원 이름 붙이기
        for (ReservationVO res : reservations) {
            res.setHospitalName(hospitalMap.get(res.getHospitalId()));
        }

        model.addAttribute("reservations", reservations);
        return "reservation/myReservations";
    }

    // 예약 상태 변경
    @PostMapping("/reservation/updateStatus")
    public String updateReservationStatus(@RequestParam("id") int id,
                                          @RequestParam("status") String status) {
        service.updateReservationStatus(id, status);
        return "redirect:/myReservations";
    }

    // 예약 삭제
    @PostMapping("/reservation/delete")
    public String deleteReservation(@RequestParam("id") int id) {
        service.deleteReservation(id);
        return "redirect:/myReservations";
    }
}
