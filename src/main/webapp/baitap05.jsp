
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Thêm mới sản phẩm</title>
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
        form{
            background: #fff;
            padding: 20px;
            border-radius: 5px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            max-width: 400px;
            margin: auto;
        }
        label{
            display: block;
            margin-bottom: 10px;
            font-weight: bold;
        }
        input[type="text"], input[type="number"]{
            width: 100%;
            padding: 8px;
            margin-bottom: 15px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }
        input[type="submit"]{
            width: 100%;
            padding: 10px;
            background-color: #28a745;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s;
        }
        input[type="submit"]:hover{
            background-color: #216188;}
        button{
            display: block;
            margin: 20px auto;
            padding: 10px 15px;
            background-color: #12c930;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s;
        }
        button:hover{
            background-color: #218888;
        }
    </style>
</head>
<body>
<form action="baitap05" method="post" >
    <button onclick="window.location.href='baitap04'">Quay lại</button>
    <label >Mã sản phẩm:</label>
    <input type="text" name="id" required>
    <label >Tên sản phẩm:</label>
    <input type="text" name="name" required>
    <label >Mô tả sản phẩm:</label>
    <input type="text" name="description" required>
    <label >Giá sản phẩm:</label>
    <input type="number" name="price" required>
    <label >Đường dẫn ảnh</label>
    <input type="text" name="image" required>
    <input type="submit" value="Thêm sản phẩm">
</form>

</body>
</html>
