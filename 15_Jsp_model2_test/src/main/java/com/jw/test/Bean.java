package com.jw.test;


public class Bean {
    private String name;
    private String age;
    private String gd;
    private String hb;

    public Bean() {

    }


    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getAge() {
        return age;
    }

    public void setAge(String age) {
        this.age = age;
    }

    public String getGd() {
        return gd;
    }

    public void setGd(String gd) {
        this.gd = gd;
    }

    public String getHb() {
        return hb;
    }

    public void setHb(String hb) {
        this.hb = hb;
    }

    public Bean(String name, String age, String gd, String hb) {
        this.name = name;
        this.age = age;
        this.gd = gd;
        this.hb = hb;
    }
}

