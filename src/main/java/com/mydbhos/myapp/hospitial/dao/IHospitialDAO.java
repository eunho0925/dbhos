package com.mydbhos.myapp.hospitial.dao;

import java.util.List;

import org.apache.ibatis.annotations.Mapper;

import com.mydbhos.myapp.hospitial.vo.HospitialVO;

@Mapper
public interface IHospitialDAO {
    public List<HospitialVO> getAllHospitals();

	public List<HospitialVO> getHospitalsByIds(List<Integer> reservedHospitalIds);

 
}
