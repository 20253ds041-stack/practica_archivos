
<%--
  Created by IntelliJ IDEA.
  User: CA2-MAYO
  Date: 05/08/2026
  Time: 01:25 p.m.
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!doctype html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Subir Imagen</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet"
          integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
</head>
<body>

<c:if test="${not empty requestScope.mensaje}">
    <div class="alert alert-${requestScope.exito ? 'success' : 'danger'} mb-3">
            ${requestScope.mensaje}
    </div>
</c:if>
<div class="container">
    <div class="row justify-content-center">
        <div class="col-m9 col-lg-6">
<form action="CargarArchivoServlet" method="POST" enctype="multipart/form-data" class="p-4 border">
    <div class="mb-3">
        <label for="fileDocumento" class="form-label">Selecciona una imagen (PNG o JPG, máx 2 MB):</label>
        <input type="file" name="fileDocumento" id="fileDocumento" class="form-control" required>
    </div>
    <button type="submit" class="btn btn-primary">Cargar Archivo</button>
    <a class="btn btn-danger" href="index.jsp" role="button">Regresar</a>
</form>
        </div>
    </div>
</div>
<%-- Mostrar la imagen subida si la variable 'nombreArchivo' está presente --%>
<c:if test="${not empty requestScope.nombreArchivo}">
<div class="container">
    <div class="row justify-content-center">
        <div class="col-m9 col-lg-6">
    <div class="mt-4 card p-3 style=width: 100px;border-radius: 10px;">
    <h5>Vista previa de la imagen guardada:</h5>
    <p>${usuario}</p>
    <!-- Apuntamos la fuente de la imagen (src) hacia la URL de nuestro Servlet descargador -->
    <img src="DescargarArchivoServlet?nombre=${requestScope.nombreArchivo}"
         alt="Imagen cargada"
         class="img-fluid rounded border my-2">

    <p class="text-muted small">
        URL servida: <code>DescargarArchivoServlet?nombre=${requestScope.nombreArchivo}</code>
    </p>
    </div>
        </div>
        </div>
</c:if>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI"
        crossorigin="anonymous"></script>
</body>
</html>
