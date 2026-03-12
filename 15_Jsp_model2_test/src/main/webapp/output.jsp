<%@ page import="com.jw.test.Bean" %><%--
  Created by IntelliJ IDEA.
  User: soldesk
  Date: 2026-03-12
  Time: 오전 10:43
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <%
        Bean bb= (Bean) request.getAttribute("bean");
    %>

    이름 : <%=bb.getName()%><br>
    나이 : <%=bb.getAge()%><br>

    성별 : <%=bb.getGd()%><br>
    취미 : <%=bb.getHb()%><br>
</head>
<body>

</body>
</html>
