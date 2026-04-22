package com.mydbhos.myapp.hospitial.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.mydbhos.myapp.hospitial.dao.IHospitialDAO;
import com.mydbhos.myapp.hospitial.vo.HospitialVO;

@Service
public class HospitialService {
    @Autowired
    private IHospitialDAO dao;

    public List<HospitialVO> getAllHospitals() {
        return dao.getAllHospitals();
    }

    public List<HospitialVO> getHospitalsByIds(List<Integer> reservedHospitalIds) {
        return dao.getHospitalsByIds(reservedHospitalIds);
    }

    
    
}
