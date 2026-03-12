package com.jw.test;

import javax.servlet.http.HttpServletRequest;

public class Model {
    public static void makeInfo(HttpServletRequest request) {
       String name = request.getParameter("name");
       String age =  request.getParameter("age");
       String gd =  request.getParameter("gd");
       String [] hb =  request.getParameterValues("hb");

       String hb2="";
       for (String h : hb) {
           System.out.println(h);
           hb2+=h + "/";
       }

       Bean b =new Bean();
        b.setName(name);
        b.setAge(age);
        b.setGd(gd);
        b.setHb(hb2);

        Bean b1 = new Bean(name , age , gd, hb2);
        request.setAttribute("bean",b1);
    }
}
