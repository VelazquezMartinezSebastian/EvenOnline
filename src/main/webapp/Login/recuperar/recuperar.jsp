<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EvenOnline - Recuperar Contraseña</title>


    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Raleway:wght@400;500;600;700&display=swap" rel="stylesheet">


    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">


    <link rel="stylesheet" href="${pageContext.request.contextPath}/Login/recuperar/recuperar.css">
</head>
<body class="d-flex justify-content-center align-items-center min-vh-100 py-4">

<main class="container">
    <div class="row tarjeta-recuperar bg-crema mx-auto g-0 shadow-lg rounded-4 overflow-hidden">


        <div class="col-12 col-md-6">
            <img src="${pageContext.request.contextPath}/Login/img/login.jpg" alt="Evento de noche" class="imagen-recuperar w-100 h-100 object-fit-cover d-block">
        </div>


        <div class="col-12 col-md-6 d-flex flex-column justify-content-center align-items-center p-4 p-md-5 z-2">


            <div class="w-100 text-center" style="max-width: 450px;">


                <div class="mb-4">
                    <h2 class="fs-3 fw-bold text-oscuro mb-1">¿Olvidaste tu contraseña?</h2>
                    <p class="text-dorado-oscuro" style="font-size: 14px;">No te preocupes, podemos ayudarte a restablecerla</p>
                </div>


                <div class="d-flex justify-content-center mb-4">
                    <img src="${pageContext.request.contextPath}/Login/img/candado.jpg" alt="Icono de candado" class="imagen-candado object-fit-contain">
                </div>


                <p class="fw-medium text-oscuro px-3 mb-4" style="font-size: 14px; line-height: 1.5;">
                    Ingresa tu correo electrónico y te enviaremos un enlace para que puedas crear una nueva contraseña
                </p>


                <form action="${pageContext.request.contextPath}/RecuperarServlet" method="POST" class="w-100 mx-auto text-start" style="max-width: 360px;">

                    <div class="mb-4">
                        <label for="email" class="form-label fw-semibold text-oscuro" style="font-size: 13px;">Correo electrónico</label>
                        <input type="email" id="email" name="email" class="form-control form-control-custom rounded-3" placeholder="Ingresa tu correo electrónico" required>
                    </div>

                    <button type="submit" class="btn btn-recuperar w-100 rounded-pill fw-bold py-2 mb-4">Enviar enlace de recuperación</button>

                    <div class="text-center">
                        <a href="${pageContext.request.contextPath}/Login/InicioLogin/login.jsp" class="enlace-regreso fw-bold text-decoration-none" style="font-size: 13px;">
                            Volver al inicio de sesión
                        </a>
                    </div>

                </form>

            </div>
        </div>
    </div>
</main>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>