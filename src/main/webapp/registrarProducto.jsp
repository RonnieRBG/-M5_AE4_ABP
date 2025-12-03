<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Registro de Productos</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5 p-4 bg-white rounded shadow-sm col-md-6">
    <h2 class="text-center text-primary mb-4">📝 Registro de Productos</h2>
    <p class="text-center text-muted">Por favor, completa el siguiente formulario</p>

    <form action="RegistrarProductoServlet" method="post">
        <div class="mb-3">
            <label for="nombre" class="form-label">Nombre del producto</label>
            <input type="text" id="nombre" name="nombre" class="form-control" required>
        </div>

        <div class="mb-3">
            <label for="precio" class="form-label">Precio</label>
            <input type="number" id="precio" name="precio" class="form-control" required min="0">
            <c:if test="${precio < 0}"> <p style="color:red;">⚠️ El precio no puede ser negativo.</p> </c:if>
        </div>
 		 <div class="mb-3">
            <label for="descripcion" class="form-label">Descripcion del producto</label>
            <input type="text" id="descripcion" name="descripcion" class="form-control" required>
        </div>
       
        <div class="d-grid">
            <input type="submit" value="Registrar" class="btn btn-primary btn-lg">
        </div>
    </form>

    <div class="text-center mt-4">
        <a href="index.jsp" class="text-decoration-none">&larr; Volver al inicio</a>
    </div>
</div>


</body>
</html>