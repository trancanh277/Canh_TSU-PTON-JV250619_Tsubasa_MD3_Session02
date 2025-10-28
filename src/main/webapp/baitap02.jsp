<%--
  Created by IntelliJ IDEA.
  User: 0000
  Date: 2025-10-23
  Time: 9:06 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Baitap02</title>
</head>
<body>
<h1> Tuổi của bạn là: ${age}</h1>
<c:if test="${age < 12}">
<h2> Bạn là trẻ em</h2>
</c:if>
<c:if test="${age >= 12 and age <=18 }">
<h2> Bạn là thiếu nhi </h2>
</c:if>
<c:if test="${age >18 }">
<h2> Bạn là người lớn </h2>
</c:if>

</body>
</html>