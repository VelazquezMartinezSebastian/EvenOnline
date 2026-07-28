<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EvenOnline - Iniciar Sesión</title>


    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Raleway:wght@400;500;600;700&display=swap" rel="stylesheet">


    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>


    <link rel="stylesheet" href="${pageContext.request.contextPath}/Login/InicioLogin/login.css">
</head>
<body class="d-flex justify-content-center align-items-center min-vh-100 py-4">

<main class="container">
    <div class="row tarjeta-login bg-crema mx-auto g-0 shadow-lg rounded-4 overflow-hidden">


        <div class="col-12 col-md-6">
            <img src="${pageContext.request.contextPath}/Login/img/login1.jpg" alt="Jardín para eventos" class="imagen-login w-100 h-100 object-fit-cover d-block">
        </div>


        <div class="col-12 col-md-6 position-relative d-flex flex-column justify-content-center align-items-center p-4 p-md-5">

            <a href="${pageContext.request.contextPath}/VistaPrincipal/index.jsp" class="enlace-regreso text-decoration-none fw-semibold position-absolute top-0 start-0 m-4" style="font-size: 13px;">
                 Volver al inicio
            </a>


            <div class="text-center mb-4 mt-4 mt-md-0">
                <h2 class="fs-3 fw-bold text-oscuro mb-1">Bienvenido nuevamente</h2>
                <p class="text-dorado-oscuro" style="font-size: 14px;">Reserva los mejores servicios para tus eventos</p>
            </div>


            <form id="formAcceso" action="${pageContext.request.contextPath}/LoginServlet" method="POST" class="w-100" style="max-width: 320px;">


                <p class="text-danger fw-bold text-center mb-3" style="font-size: 14px; display: ${not empty error ? 'block' : 'none'};">
                    Datos incorrectos. Intenta de nuevo.
                </p>


                <div class="mb-3">
                    <label for="correo" class="form-label fw-semibold text-oscuro" style="font-size: 13px;">Correo electrónico</label>
                    <input type="email" id="correo" name="correo" class="form-control form-control-custom rounded-3" placeholder="Ingresa tu correo electrónico" required>
                </div>


                <div class="mb-3">
                    <label for="password" class="form-label fw-semibold text-oscuro" style="font-size: 13px;">Contraseña</label>
                    <input type="password" id="password" name="password" class="form-control form-control-custom rounded-3" placeholder="Ingresa tu contraseña" required>
                </div>


                <button type="submit" class="btn btn-principal w-100 rounded-pill fw-bold py-2 mt-2">Iniciar sesión</button>


                <div class="text-center w-100 mt-2 mb-4">
                    <a href="${pageContext.request.contextPath}/Login/recuperar/recuperar.jsp" class="enlace-olvido fw-bold" style="font-size: 13px;">
                        ¿Olvidaste tu contraseña?
                    </a>
                </div>


                <div class="text-center w-100">
                    <p class="text-oscuro fw-bold mb-2" style="font-size: 13px;">¿No tienes cuenta?</p>
                    <a href="${pageContext.request.contextPath}/Login/crearcuenta/crearcuenta.jsp" class="btn btn-secundario w-100 rounded-pill fw-bold py-2 text-decoration-none">
                        Crear cuenta nueva
                    </a>
                </div>

            </form>

        </div>
    </div>
</main>

</body>
</html>