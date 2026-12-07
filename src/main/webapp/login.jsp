<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <title>ログイン</title>
    <link rel="stylesheet" href="style.css">
</head>
<body class="auth">
<div class="auth-title">
    <h1>Barça Store</h1>
    <p>ログイン</p>
</div>
<div class="focus_mid">
    <%
        String loginError = (String) session.getAttribute("loginError");
        if (loginError != null) {
            session.removeAttribute("loginError");
    %>
    <p class="error"><%= loginError %></p>
    <% } %>
    <form action="login-servlet" method="post">
        <label for="userId">ユーザID</label>
        <input type="text" id="userId" name="userId" required>
        <label for="password">パスワード</label>
        <input type="password" id="password" name="userpw" required>
        <input type="submit" value="ログイン" class="button wide">
    </form>
    <a class="back-link" href="join.jsp">会員登録はこちら</a>
</div>
</body>
</html>
