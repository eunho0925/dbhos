package com.mydbhos.myapp.member.web;

import com.mydbhos.myapp.member.service.MemberService;
import com.mydbhos.myapp.member.vo.MemberVO;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller

public class MemberController {

    @Autowired
    private MemberService memberService;

    // 회원가입 폼 이동
    @GetMapping("/signup")
    public String signupForm() {
        return "member/signup";  // => /WEB-INF/views/member/signup.jsp
    }

    // 회원가입 처리
    @PostMapping("/signup")
    public String signup(MemberVO vo, Model model) {
        try {
            memberService.insertMember(vo);
            model.addAttribute("message", "회원가입 성공!");
            return "redirect:/";  // 가입 후 홈으로 이동
        } catch (Exception e) {
            model.addAttribute("error", "회원가입 실패 😥");
            return "member/signup";
        }
    }

    // 로그인 폼
    @GetMapping("/login")
    public String loginForm() {
        return "member/login";
    }

    // 로그인 처리
 // 로그인 처리
    @PostMapping("/login")
    public String login(MemberVO vo, HttpSession session, Model model) {
        try {
            MemberVO user = memberService.getMemberById(vo);
            if (user != null && user.getPassword().equals(vo.getPassword())) {
                session.setAttribute("loginUser", user); // 전체 객체 저장
                session.setAttribute("memberId", user.getId()); // ✅ 아이디만 따로 저장 (중요!)
                return "redirect:/";
            } else {
                model.addAttribute("error", "아이디 또는 비밀번호 오류");
                return "member/login";
            }
        } catch (Exception e) {
            model.addAttribute("error", "로그인 실패");
            return "member/login";
        }
    }


    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate(); // ✅ 세션 비우기
        return "redirect:/";
    }

    
}
