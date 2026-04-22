package com.mydbhos.myapp.hospitial.vo;

public class HospitialVO {
    private int id;
    private String name;
    private String category;
    private String address;
    private String tel;
    private String openHours;

    public HospitialVO() {}

    public int getId() {
        return id;
    }
    public void setId(int id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }
    public void setName(String name) {
        this.name = name;
    }

    public String getCategory() {
        return category;
    }
    public void setCategory(String category) {
        this.category = category;
    }

    public String getAddress() {
        return address;
    }
    public void setAddress(String address) {
        this.address = address;
    }

    public String getTel() {
        return tel;
    }
    public void setTel(String tel) {
        this.tel = tel;
    }

    public String getOpenHours() {
        return openHours;
    }
    public void setOpenHours(String openHours) {
        this.openHours = openHours;
    }

    @Override
    public String toString() {
        return "HospitialVO [id=" + id + ", name=" + name + ", category=" + category +
               ", address=" + address + ", tel=" + tel + ", openHours=" + openHours + "]";
    }
}
