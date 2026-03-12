
<%@page import="com.oreilly.servlet.multipart.DefaultFileRenamePolicy"%>
<%@page import="com.oreilly.servlet.MultipartRequest"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>

<style>

body{
    font-family: Arial;
    background-color: #f2f2f2;
    display:flex;
    justify-content:center;
    align-items:center;
    height:100vh;
}

.container{
    width:350px;
    background:white;
    padding:30px;
    border-radius:10px;
    box-shadow:0 5px 15px rgba(0,0,0,0.2);
    text-align:center;
}

h1{
    margin-bottom:20px;
}

.info{
    text-align:center;
    margin:10px 0;
    font-size:16px;
}

.result{
    margin-top:15px;
    font-size:20px;
    font-weight:bold;
    color:#2c7be5;
}

button{
    margin-top:20px;
    padding:10px 20px;
    border:none;
    background:#4CAF50;
    color:white;
    border-radius:5px;
    cursor:pointer;
}

button:hover{
    background:#43a047;
}

</style>
</head>
<body>
<%
			String path = request.getServletContext().getRealPath("uploadFile");
			System.out.println(path);

			// 2. mr 객체 생성
		MultipartRequest mr = new MultipartRequest(request, path , 1024*1024*20,"utf-8", new DefaultFileRenamePolicy());
          // 값 받기
		
            String n = mr.getParameter("name");
			double h =	 Double.parseDouble(mr.getParameter("height")) / 100;
			double w =    Double.parseDouble(mr.getParameter("weight"));

			String imgF = mr.getFilesystemName("imgFile");
			
			double bmi = w/(h*h);
			String result = "";
			if(bmi >=25){
				result= "비만";	
			}else if(bmi >=23){
				result= "과체중";
			}else if(bmi >= 18.5){
				result = "정상";
			}else if (bmi < 18.5){
				result = "저체중";
			}

			String r = String.format("%.2f", bmi);
			%>



<div class="container">
<h2>BMI 결과</h2>
	<div class= "items frist">
	<div>
	<img id = "img" style = "width: 200px" src= "uploadFile/<%=imgF %>">
	
	</div>
	</div>

이름 <br>
<div class= "info"> <%=n %> </div><br>

키(cm) <br>
<div class= "info"> <%=h %> </div><br>

체중(kg) <br>
<div class= "info"> <%=w %> </div><br>

BMI<br>
<div class= "info"> <%=r %> </div><br>

결과<br>
<div class= "info"> <%=result %> </div><br>

</div>



</body>
</html>