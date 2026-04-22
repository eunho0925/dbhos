package com.mydbhos.myapp.board.dao;

import java.util.List;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import com.mydbhos.myapp.board.vo.BoardVO;

@Mapper
public interface IBoardDAO {

    List<BoardVO> getAllBoards();  // 글 목록

    BoardVO getBoardById(int id);  // 글 상세

    int insertBoard(BoardVO board);  // 글 등록 (성공 시 1, 실패 시 0)

    int updateBoard(BoardVO board);  // 글 수정 (성공 시 1, 실패 시 0)

    int deleteBoard(int id);  // 글 삭제 (성공 시 1, 실패 시 0)

    // 페이징 처리 추가: offset, pageSize를 @Param으로 전달
    List<BoardVO> getBoardsByPage(@Param("offset") int offset, @Param("pageSize") int pageSize);

    int getTotalBoardCount();  // 총 게시글 수 조회
}
