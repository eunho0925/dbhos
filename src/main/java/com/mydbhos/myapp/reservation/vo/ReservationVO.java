package com.mydbhos.myapp.reservation.vo;

import java.util.Date;

import org.springframework.format.annotation.DateTimeFormat;

public class ReservationVO {
    private int id;
    
    private String memberId;
    private String hospitalName;
    private int hospitalId;
    @DateTimeFormat(pattern = "yyyy-MM-dd")
    private Date reservationDate;
    
    private String reservationTime;
    private String status;
    private Date createdAt;
	public ReservationVO() {
		
	}
	public int getId() {
		return id;
	}
	public void setId(int id) {
		this.id = id;
	}
	public String getMemberId() {
		return memberId;
	}
	public void setMemberId(String memberId) {
		this.memberId = memberId;
	}
	public int getHospitalId() {
		return hospitalId;
	}
	
	public void setHospitalId(int hospitalId) {
		this.hospitalId = hospitalId;
	}
	public String getHospitalName() {
	    return hospitalName;
	}
	public void setHospitalName(String hospitalName) {
	    this.hospitalName = hospitalName;
	}
	public Date getReservationDate() {
		return reservationDate;
	}
	public void setReservationDate(Date reservationDate) {
		this.reservationDate = reservationDate;
	}
	public String getReservationTime() {
		return reservationTime;
	}
	public void setReservationTime(String reservationTime) {
		this.reservationTime = reservationTime;
	}
	public String getStatus() {
		return status;
	}
	public void setStatus(String status) {
		this.status = status;
	}
	public Date getCreatedAt() {
		return createdAt;
	}
	public void setCreatedAt(Date createdAt) {
		this.createdAt = createdAt;
	}
	@Override
	public String toString() {
	    return "ReservationVO [id=" + id 
	            + ", memberId=" + memberId 
	            + ", hospitalId=" + hospitalId 
	            + ", hospitalName=" + hospitalName
	            + ", reservationDate=" + reservationDate 
	            + ", reservationTime=" + reservationTime 
	            + ", status=" + status 
	            + ", createdAt=" + createdAt + "]";
	}

  
}
