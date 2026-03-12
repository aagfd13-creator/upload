<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
double num = Double.parseDouble(request.getParameter("num"));
String trans = request.getParameter("trans");

double result = 0;
String unit = "";
String unit2 ="";
if(trans.equals("a")){
    result = num / 2.54;
    unit = "inch";
    unit2 = "cm";
}
else if(trans.equals("b")){
    result = num / 3.3058;
    unit = "평";
    unit2 = "㎡ ";
}
else if(trans.equals("c")){
    result = num * 1.8 + 32;
    unit = "℉";
    unit2 = "℃ ";
}
else if(trans.equals("d")){
    result = num * 0.621371;
    unit = "mi/h";
    unit2 = "km/h";
}

String r = String.format("%.2f", result);
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>변환 결과</title>

<style>

body{
    margin:0;
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:#f3f3f3;
    font-family: Arial;
}

/* 결과 박스 */
.result-box{
    width:420px;
    border:1px solid gray;
    background:#dcd9f4;
    text-align:center;
}

/* 제목 */
.title{
    background:white;
    font-size:32px;
    font-weight:bold;
    padding:20px;
}

/* 값 */
.value{
    font-size:26px;
    padding:30px;
}

/* 화살표 */
.arrow{
    font-size:50px;
}

/* 결과값 */
.result{
    font-size:28px;
    padding:20px;
}

/* 버튼 */
button{
    width:80%;
    padding:15px;
    font-size:22px;
    border:none;
    background:white;
    margin:20px;
    cursor:pointer;
}

button:hover{
    background:#eee;
}

</style>

</head>

<body>

<div class="result-box">

<div class="title">변환결과</div>

<div class="value">
<%=num%> <%=unit2 %>
</div>

<div class="arrow">↓</div>

<div class="result">
<%=r%> <%=unit%>
</div>

<button onclick="history.back()">돌아가기</button>

</div>

</body>
</html>
