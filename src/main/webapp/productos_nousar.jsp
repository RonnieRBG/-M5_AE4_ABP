<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.skillnest.web.models.Producto" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Listado de Productos</title>
</head>
<body>

<%
    List<Producto> productos = (List<Producto>) request.getAttribute("productos");
%>

<table border="1">
  <tr>
    <th>ID</th>
    <th>Nombre</th>
    <th>Precio</th>
    <th>Descripcion</th>
    <th> Accion </th>	
  </tr>

  <%
    if (productos != null) {
        for (Producto u : productos) {
  %>
  <tr>
    <td><%= u.getId() %></td>
    <td><%= u.getNombre() %></td>
    <td><%= u.getPrecio() %></td>
    <td><%= u.getDescripcion() %></td>
    <td>    <form action="EliminarProductoServlet" method="post">
        <input type="hidden" name="id" value="<%= u.getId() %>">
        <input type="submit" value="Eliminar">
    </form>
</td>
  </tr>
  <%
        }
    } else {
  %>
      <tr>
        <td colspan="3">No hay productos disponibles</td>
      </tr>
  <%
    }
  %>

</table>

<form action="RegistrarProductoServlet" method="get">
                <input type="submit" value="Registrar">

</body>
</html>
