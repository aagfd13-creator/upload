<%@page import="java.util.HashMap"%>
<%@page import="java.util.Map"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<%
	String [] s =request.getParameterValues("chk");
	
	
	
	
	for(String ss : s ){%>
		<h1><%=ss %></h1>
	<% }%>
	

<hr>
version2.

<%
   Map<String, String> vals = new HashMap();
	vals.put("soccer", "축구");
	vals.put("basketball", "농구");
	vals.put("badminton", "배드민턴");

for(String ee:s){%>
	<h1><%=vals.get(ee) %></h1>
	
<% }%>






</body>
</html>