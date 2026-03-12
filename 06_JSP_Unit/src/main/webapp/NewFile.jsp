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
double num = Double.parseDouble(request.getParameter("num"));
String trans = request.getParameter("trans");

double result = 0;
String unit = "";

if(trans.equals("a")){
    result = num / 2.54;
    unit = "inch";
}
else if(trans.equals("b")){
    result = num / 3.3058;
    unit = "평";
}
else if(trans.equals("c")){
    result = num * 1.8 + 32;
    unit = "℉";
}
else if(trans.equals("d")){
    result = num * 0.621371;
    unit = "mi/h";
}

String r = String.format("%.2f", result);
%>

<h1>결과</h1>
<h2><%=num%> → <%=r%> <%=unit%></h2>
</body>
</html>

