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
	String area =request.getParameter("area");
	String result = "";
	if(area.equals("서울")){
		result = "당신의 지역은 서울 입니다";
	}else if(area.equals("경주")){
		result = "당신의 지역은 경주 입니다";
	}else if(area.equals("부산")){
		result = "당신의 지역은 부산 입니다";
	}
	
	
	%>


<h1><%=result %></h1>




</body>
</html>