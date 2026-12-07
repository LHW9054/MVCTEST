<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<%@ page import="model.Product" %>
<%@ page import="model.Moperation" %>
<%@ page import="java.util.List" %>

<html>
<head>
<meta charset="UTF-8">
<title>商品ページ</title>
<link rel="stylesheet" href="style.css">
</head>
<body>
    <%@ include file="header-navi.jsp" %>
    
    <h2 class="page-title">商品一覧</h2>
    
    <div class="category-buttons">
        <form action="<%= request.getContextPath() %>/select.jsp" method="GET">
            <button class="button" type="submit" name="category" value="1">シャツ</button>
            <button class="button" type="submit" name="category" value="2">パンツ</button>
            <button class="button" type="submit" name="category" value="3">その他</button>
        </form>
    </div>

    <div class="product-container">
    <%
        // カテゴリ値を取得します
        String category = request.getParameter("category");
        if (category == null || !category.matches("[123]")) {
            category = "1"; // 基本的に「シャツ」カテゴリに設定します
        }

        // カテゴリ別フォルダパス設定
        String imageFolder = "";
        switch (category) {
            case "1": imageFolder = "シャツ"; break;
            case "2": imageFolder = "パンツ"; break;
            case "3": imageFolder = "その他"; break;
        }

        // Moperationオブジェクト
        Moperation mOperation = new Moperation();

        // DBから該当カテゴリの商品リストを取得します
        List<Product> products = mOperation.getProductsByCategory(Integer.parseInt(category));

        // セッションに商品リストを保存
        if (products != null) {
            session.setAttribute("products", products);
        }
        // セッションからカテゴリ別の商品リストを取得
        products = (List<Product>) session.getAttribute("products");

        if (products != null) {
            for (Product product : products) {
            	String imagePath = request.getContextPath() + "/resource/image/" + imageFolder + "/" + product.getProductPic() + ".png";
    %>
    <div class="product-card">
    <img src="<%= imagePath %>" alt="<%= product.getProductName() %>" class="product-img">
    <div class="product-info">
        <h3><%= product.getProductName() %></h3>
        <p class="price">¥<%= String.format("%,d", product.getProductPrice()) %></p>
        <form action="AddProdServlet" method="POST">
            <input type="hidden" name="productId" value="<%= product.getProductId() %>">  <!-- 상품 ID 전달 -->
            <input type="hidden" name="productIdx" value="<%= product.getProductIdx() %>"> <!-- 카테고리 IDX 전달 -->
            <button type="submit" class="select-btn">カートに入れる</button>
        </form>
    </div>
</div>

    <% 
            }
        }
    %>
    </div>

<jsp:include page="footer.jsp" />
</body>


</html>
