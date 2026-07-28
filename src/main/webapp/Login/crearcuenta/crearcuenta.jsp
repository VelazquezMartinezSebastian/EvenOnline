<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EvenOnline - Crear Cuenta</title>


    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Raleway:wght@400;500;600;700&display=swap" rel="stylesheet">


    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">


    <link rel="stylesheet" href="${pageContext.request.contextPath}/Login/crearcuenta/crearcuenta.css">
</head>
<body class="d-flex justify-content-center align-items-center min-vh-100 py-4">

<main class="container">

    <div class="row tarjeta-registro bg-crema mx-auto g-0 shadow-lg rounded-4 overflow-hidden">

        <div class="col-12 col-md-6">
            <img src="${pageContext.request.contextPath}/VistaPrincipal/img/jardinnini.jpeg" alt="Jardín para eventos decorado" class="imagen-registro w-100 h-100 object-fit-cover d-block">
        </div>


        <div class="col-12 col-md-6 d-flex flex-column justify-content-center align-items-center p-4 p-md-5 z-2">


            <div class="text-center mb-4">
                <h2 class="fs-3 fw-bold text-oscuro mb-1">Crear cuenta</h2>
                <p class="text-dorado-oscuro" style="font-size: 14px;">Únete y comienza a planear eventos increíbles</p>
            </div>


            <form id="formRegistro" action="${pageContext.request.contextPath}/RegisterServlet" method="POST" class="w-100 mx-auto text-start" style="max-width: 380px;">


                <div class="row mb-3 g-2">
                    <div class="col-6">
                        <label for="nombre" class="form-label fw-semibold text-oscuro mb-1" style="font-size: 13px;">Nombre</label>
                        <input type="text" id="nombre" name="nombre" class="form-control form-control-custom rounded-3" placeholder="Ingresa tu nombre" required>
                    </div>
                    <div class="col-6">
                        <label for="apellidos" class="form-label fw-semibold text-oscuro mb-1" style="font-size: 13px;">Apellidos</label>
                        <input type="text" id="apellidos" name="apellidos" class="form-control form-control-custom rounded-3" placeholder="Ingresa tus apellidos" required>
                    </div>
                </div>


                <div class="mb-3">
                    <label for="email" class="form-label fw-semibold text-oscuro mb-1" style="font-size: 13px;">Correo electrónico</label>
                    <input type="email" id="email" name="email" class="form-control form-control-custom rounded-3" placeholder="Ingresa tu correo electrónico" required>
                </div>


                <div class="mb-3">
                    <label for="telefono" class="form-label fw-semibold text-oscuro mb-1" style="font-size: 13px;">Teléfono</label>
                    <input type="tel" id="telefono" name="telefono" class="form-control form-control-custom rounded-3" placeholder="Ingresa tu número de teléfono" required>
                </div>


                <div class="mb-3">
                    <label for="password" class="form-label fw-semibold text-oscuro mb-1" style="font-size: 13px;">Contraseña</label>
                    <input type="password" id="password" name="password" class="form-control form-control-custom rounded-3" placeholder="Ingresa tu contraseña" required>
                </div>



                <div class="mb-4">
                    <label for="confirmPassword" class="form-label fw-semibold text-oscuro mb-1" style="font-size: 13px;">Confirmar contraseña</label>
                    <input type="password" id="confirmPassword" name="confirmPassword" class="form-control form-control-custom rounded-3" placeholder="Confirma tu contraseña" required>
                </div>



                <div class="text-center mb-3">
                    <button type="submit" class="btn btn-crear w-100 rounded-pill fw-bold py-2">Crear cuenta</button>
                </div>



                <div class="text-center d-flex flex-column gap-2 mt-3">
                    <a href="${pageContext.request.contextPath}/Login/InicioLogin/login.jsp" class="enlace-custom fw-semibold text-decoration-none" style="font-size: 13px;">
                        ¿Ya tienes cuenta? <span class="fw-bold">Iniciar sesión</span>
                    </a>

                    <a href="${pageContext.request.contextPath}/Login/registroProveedor.jsp" class="enlace-custom fw-semibold text-decoration-none" style="font-size: 13px;">
                        Únete como proveedor
                    </a>
                </div>

            </form>

        </div>

    </div>
</main>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>