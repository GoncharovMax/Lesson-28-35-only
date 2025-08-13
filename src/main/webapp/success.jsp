<%--
  Created by IntelliJ IDEA.
  User: Максим
  Date: 13.08.2025
  Time: 17:54
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String name = (String) session.getAttribute("name");
    String message = (String) session.getAttribute("message");
%>
<html>
<head>
    <title>Верная заявка</title>
</head>
<body>
<h2>Заявка успешно сохранена</h2>

<p><strong>Имя:</strong> <%= name %></p>
<p><strong>Сообщение:</strong> <%= message %></p>

<a href="<%=request.getContextPath()%>/save-request.jsp">Вернуться к форме</a>
</body>
</html>