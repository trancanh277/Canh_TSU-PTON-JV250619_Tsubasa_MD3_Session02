
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Danh sách sản phẩm</title>
    <style>
        body{
            font-family: Arial, sans-serif;
            margin: 20px;
            background-color: #f4f4f4;
        }
        h1{
            text-align: center;
            color: #333;
        }
        button{
            display: block;
            margin: 20px auto;
            padding: 10px 15px;
            background-color: #007bff;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s;
        }
        button:hover{
            background-color: #0056b3;
        }
        table{
            margin: auto;
            border-collapse: collapse;
            width: 50%;
            background: #fff;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }
        th, td{
            border: 1px solid #ccc;
            padding: 10px;
            text-align: center;
        }
        th{
            background-color: #f9f9f9;
        } th {
              background-color: #007bff;
              color: white;
          }

        tr:hover {
            background-color: #f1f1f1;
        }

        img {
            max-width: 100px;
            max-height: 100px;
        }

        a {
            color: red;
            text-decoration: none;
        }

        a:hover {
            text-decoration: underline;
        }


    </style>
<body>
<button onclick="window.location.href='baitap05.jsp'">Thêm sản phẩm</button>
<h1>Danh sách sản phẩm</h1>
<table>
    <tr>
        <th>STT</th>
        <th>NAME</th>
        <th>DESCRIPTION</th>
        <th>PRICE</th>
        <th>IMAGE</th>
        <th>ACTION</th>
    </tr>
    <c:forEach var="product" items="${products}" varStatus="status">
    <tr>
        <td>${status.index + 1}</td>
        <td>${product.name}</td>
        <td>${product.description}</td>
        <td>${product.price}</td>
        <td><img src="${product.image}" alt=""></td>
        <td><a href="baitap06?id=${product.id}">Xóa</a></td>
    </tr>
    </c:forEach>
</table>
</body>
</html>
