package com.mydbhos.myapp.board.service;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.DataAccessException;
import org.springframework.dao.DuplicateKeyException;
import org.springframework.stereotype.Service;

import com.mydbhos.myapp.board.dao.IBoardDAO;
import com.mydbhos.myapp.board.vo.BoardVO;

@Service
public class BoardService {

    @Autowired
    private IBoardDAO dao; // BoardMapper는 사용하지 않고 IBoardDAO만 사용

    // 글 등록
    public void insertBoard(BoardVO board) throws DuplicateKeyException, DataAccessException, Exception {
        int result = dao.insertBoard(board);
        if (result == 0) {
            throw new Exception("게시글 등록 실패!");
        }
    }

    // 글 목록
    public List<BoardVO> getAllBoards() {
        return dao.getAllBoards();
    }

    // 글 상세 조회
    public BoardVO getBoardById(int id) throws Exception {
        BoardVO board = dao.getBoardById(id);
        if (board == null) {
            throw new Exception("해당 게시글이 존재하지 않습니다.");
        }
        return board;
    }

    // 글 수정
    public void updateBoard(BoardVO board) throws Exception {
        int result = dao.updateBoard(board);
        if (result == 0) {
            throw new Exception("게시글 수정 실패!");
        }
    }

    // 글 삭제
    public void deleteBoard(int id) throws Exception {
        int result = dao.deleteBoard(id);
        if (result == 0) {
            throw new Exception("게시글 삭제 실패!");
        }
    }	

    // 게시글 목록 조회 (페이징 처리)
    public List<BoardVO> getBoardsByPage(int offset, int pageSize) {
        return dao.getBoardsByPage(offset, pageSize); // IBoardDAO에서 처리
    }

    // 총 게시글 수 조회
    public int getTotalBoardCount() {
        return dao.getTotalBoardCount(); // IBoardDAO에서 처리
    }
}
