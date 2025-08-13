<%--
  Created by IntelliJ IDEA.
  User: Максим
  Date: 13.08.2025
  Time: 17:55
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    Boolean error = (Boolean) request.getAttribute("error");
    String name = (String) request.getAttribute("name");
    String message = (String) request.getAttribute("message");
%>
<html>
<head>
    <title>Сохранить заявку</title>
</head>
<body>
<h2>Форма заявки</h2>

<% if (error != null && error) { %>
<p style="color: red;">Пожалуйста, заполните все поля!</p>
<% } %>

<form action="<%=request.getContextPath()%>/SaveRequest" method="post">
    <label>Имя: </label><br>
    <input type="text" name="name" value="<%= name != null ? name : "" %>"><br><br>

    <label>Сообщение: </label><br>
    <textarea name="message"><%= message != null ? message : "" %></textarea><br><br>

    <input type="submit" value="Отправить заявку">
</form>

</body>
</html>