package com.mydbhos.myapp.board.web;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.SessionAttribute;

import com.mydbhos.myapp.board.service.BoardService;
import com.mydbhos.myapp.board.vo.BoardVO;
import com.mydbhos.myapp.member.vo.MemberVO;

@Controller
@RequestMapping("/board")
public class BoardController {

    @Autowired
    private BoardService boardService;


 // 글 목록 조회 (블럭 기반 페이지네이션 포함)
    @GetMapping("/list")
    public String getAllBoards(@RequestParam(value = "page", defaultValue = "1") int page, Model model) {
        try {
            int pageSize = 10;      // 한 페이지당 게시글 수
            int blockSize = 5;      // 페이지 번호 몇 개씩 보여줄지
            int offset = (page - 1) * pageSize;

            List<BoardVO> boards = boardService.getBoardsByPage(offset, pageSize);
            int totalBoardCount = boardService.getTotalBoardCount();
            int totalPages = (int) Math.ceil((double) totalBoardCount / pageSize);

            // 블럭 시작 페이지, 끝 페이지 계산
            int startPage = ((page - 1) / blockSize) * blockSize + 1;
            int endPage = startPage + blockSize - 1;
            if (endPage > totalPages) endPage = totalPages;

            // 모델에 데이터 추가
            model.addAttribute("boards", boards);
            model.addAttribute("totalPages", totalPages);
            model.addAttribute("currentPage", page);
            model.addAttribute("startPage", startPage);
            model.addAttribute("endPage", endPage);

            return "board/list";
        } catch (Exception e) {
            e.printStackTrace();
            model.addAttribute("error", "게시글 목록을 불러오는 데 실패했습니다.");
            return "error";
        }
    }




    // 글 상세 조회
    @GetMapping("/view")
    public String getBoardById(@RequestParam("id") int id, Model model) {
        try {
            BoardVO board = boardService.getBoardById(id);  // Service 호출
            model.addAttribute("board", board);
            return "board/view";  // board/view.jsp로 전달
        } catch (Exception e) {
            e.printStackTrace();
            model.addAttribute("error", "게시글을 찾을 수 없습니다.");
            return "error";  // 에러 처리 페이지
        }
    }

    // 글 등록 폼
    @GetMapping("/write")
    public String writeBoardForm() {
        return "board/write";  // board/write.jsp로 전달
    }

 // 글 등록 처리
    @PostMapping("/write")
    public String insertBoard(BoardVO board, @SessionAttribute("loginUser") MemberVO loginUser, Model model) {
        try {
            // 로그인한 사용자만 글을 작성할 수 있도록 처리
            if (loginUser == null) {
                model.addAttribute("error", "로그인 후 글을 작성할 수 있습니다.");
                return "member/login";  // 로그인 페이지로 리다이렉트
            }

            // 작성자(writer) 필드에 로그인한 사용자의 아이디를 설정
            board.setWriter(loginUser.getId());

            boardService.insertBoard(board);  // 글 등록
            return "redirect:/board/list";  // 등록 후 게시글 목록 페이지로 리다이렉트
        } catch (Exception e) {
            e.printStackTrace();
            model.addAttribute("error", "게시글 등록에 실패했습니다.");
            return "board/write";  // 등록 페이지로 돌아가기
        }
    }


    // 글 수정 폼
    @GetMapping("/edit")
    public String editBoardForm(@RequestParam("id") int id, Model model) {
        try {
            BoardVO board = boardService.getBoardById(id);  // Service 호출
            model.addAttribute("board", board);
            return "board/edit";  // board/edit.jsp로 전달
        } catch (Exception e) {
            e.printStackTrace();
            model.addAttribute("error", "게시글 수정 실패");
            return "error";  // 에러 처리 페이지
        }
    }

    // 글 수정 처리
    @PostMapping("/edit")
    public String updateBoard(BoardVO board, Model model) {
        try {
            boardService.updateBoard(board);  // Service 호출
            return "redirect:/board/list";  // 글 목록 페이지로 리디렉션
        } catch (Exception e) {
            e.printStackTrace();
            model.addAttribute("error", "게시글 수정 실패");
            return "board/edit";  // 수정 페이지로 이동
        }
    }

    // 글 삭제
    @GetMapping("/delete")
    public String deleteBoard(@RequestParam("id") int id) {
        try {
            boardService.deleteBoard(id);  // Service 호출
            return "redirect:/board/list";  // 글 목록 페이지로 리디렉션
        } catch (Exception e) {
            e.printStackTrace();
            return "error";  // 에러 처리 페이지
        }
    }
}
