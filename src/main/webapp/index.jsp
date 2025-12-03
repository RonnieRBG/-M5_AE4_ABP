<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Registro</title>
</head>

<body>
 <form action="MenuServlet" method="post">
 
        <label for="user">Usuario:</label>
        <input type="text" name="user" id="user" required><br>
        
         <label for="password">Password:</label>
        <input type="text" name="password" id="password" required><br>
        
           
                     
          <input type="submit" value="Registrar"> 
    </form>
</body>
</html>