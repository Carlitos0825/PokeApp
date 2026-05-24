<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Registro Pokedex</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="pokedex.css" rel="stylesheet">
</head>
<body class="d-flex align-items-center justify-content-center">
    <div class="pokedex-screen text-center shadow-lg" style="max-width: 400px; width: 90%;">
        <div class="mb-4">
            <div style="width: 80px; height: 80px; background: white; border-radius: 50%; margin: 0 auto; border: 8px solid #27ae60; position: relative;">
                <div style="width: 100%; height: 8px; background: #27ae60; position: absolute; top: 50%; transform: translateY(-50%);"></div>
            </div>
        </div>
        <h2 class="mb-4" style="color: #2ecc71; font-weight: bold;">NUEVO ENTRENADOR</h2>
        
        <form action="RegistrarServlet" method="POST">
            <input type="text" name="txtUser" class="form-control mb-3 bg-dark text-white border-success" placeholder="ID Entrenador" required>
            <input type="password" name="txtPass" class="form-control mb-4 bg-dark text-white border-success" placeholder="Código Secreto" required>
            <button type="submit" class="btn btn-pokedex w-100 text-white" style="background-color: #27ae60;">CREAR PERFIL</button>
        </form>
        
        <div class="mt-4">
            <a href="login.jsp" class="text-warning text-decoration-none small">&lt; Volver al acceso seguro</a>
        </div>
    </div>
</body>
</html>