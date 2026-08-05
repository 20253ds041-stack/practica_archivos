<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet"
          integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
    <title>Bienvenido</title>
</head>
<body>
<c:if test="${not empty requestScope.error}">
    <div class="alert alert-${requestScope.error ? 'success' : 'danger'} mb-3">
            ${requestScope.error}
    </div>
</c:if>
<div class="card">
    <div class="row justify-content-center">
        <div class="col-m6 col-lg-6">
<h1 class="primary color:white"> Inicio de sesión</h1>
<br/>
<form method="POST" action="loginServlet" class="p-4 border">
    <div class="row">
        <label for="usuario" class="form-label">Usuario:</label>
    </div>
    <div class="row">
        <div class="col-m6 col-lg-6">

    <input type="text" name="usuario" placeholder="Usuario" required  class="form-control"/>
        </div>
    </div>
    <div class="row">
        <label for="password" class="form-label">Contraseña:</label>
    </div>
        <div class="row">
        <div class="col-m6 col-lg-6">

    <input type="password" name="password" placeholder="******"required  class="form-control"/>
        </div>
    </div>
        <div class="row">
            <div class="col-m6 col-lg-6">
    <button type="submit" class="btn btn-primary">Entrar</button>
            </div>
        </div>
</form>
        </div>
        </div>
</div>
</body>
</html>