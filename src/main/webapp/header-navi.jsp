<%@ page pageEncoding="UTF-8" %>
<%
    // ログインしていない場合はログイン画面へ
    String userId = (String) session.getAttribute("userId");
    if (userId == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
%>
<header class="header-container">
    <div class="header-left"><%= userId.replace("&", "&amp;").replace("<", "&lt;") %> さん</div>
    <div class="header-center"><a href="select.jsp">Barça Store</a></div>
    <nav class="header-right">
        <a href="cart.jsp">カート</a>
        <a href="logout-servlet">ログアウト</a>
    </nav>
</header>
