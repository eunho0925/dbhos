package com.mydbhos.myapp.board.vo;

import java.text.SimpleDateFormat;
import java.util.Date;

public class BoardVO {
    private int id;             // 게시글 ID
    private String title;       // 제목
    private String content;     // 내용
    private String writer;      // 작성자
    private Date regdate;       // 작성일 (Date 타입)

    // Getter & Setter
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getContent() {
        return content;
    }

    public void setContent(String content) {
        this.content = content;
    }

    public String getWriter() {
        return writer;
    }

    public void setWriter(String writer) {
        this.writer = writer;
    }

    public Date getRegdate() {
        return regdate;
    }

    public void setRegdate(Date regdate) {
        this.regdate = regdate;
    }

    // regdate를 포맷하여 String으로 반환
    public String getFormattedRegdate() {
        if (this.regdate != null) {
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm");
            return sdf.format(this.regdate);
        }
        return "";  // regdate가 null일 경우 빈 문자열 반환
    }

    @Override
    public String toString() {
        return "BoardVO [id=" + id + ", title=" + title + ", content=" + content + ", writer=" + writer + ", regdate=" + regdate + "]";
    }
}
