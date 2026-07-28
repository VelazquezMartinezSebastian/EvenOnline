<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EvenOnline - Tu evento perfecto</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Raleway:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.8/dist/umd/popper.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.min.js"></script>

    <link rel="stylesheet" href="${pageContext.request.contextPath}/VistaPrincipal/style.css">
</head>
<body class="d-flex flex-column">


<header class="bg-dorado border-bottom border-dorado px-4 py-3 d-flex justify-content-between align-items-center">
    <div class="d-flex align-items-center">
        <div class="fs-2"></div>
        <div class="ms-2">
            <h1 class="fs-4 fw-bold m-0">EvenOnline</h1>
            <p class="fs-6 fw-medium text-dorado-oscuro m-0">Tu evento perfecto</p>
        </div>
    </div>

    <div>
        <%

            com.example.evenonlinejdk21.modelo.Usuario usuarioLogueado =
                    (com.example.evenonlinejdk21.modelo.Usuario) session.getAttribute("usuarioLogueado");

            if (usuarioLogueado == null) {
        %>

        <a href="${pageContext.request.contextPath}/Login/InicioLogin/login.jsp" class="btn btn-descubrir rounded-pill px-4 py-2 fw-semibold text-decoration-none">
            Iniciar sesión
        </a>
        <% } else { %>

        <a href="${pageContext.request.contextPath}/VistaPrincipal/perfil.jsp" class="d-flex align-items-center text-decoration-none">
            <img src="${pageContext.request.contextPath}/VistaPrincipal/img/usuario.jpg" alt="Perfil" class="rounded-circle border-dorado border border-2 object-fit-cover me-2" style="width: 45px; height: 45px;">
            <span class="fw-bold" style="color: #151004;">
                    <%= usuarioLogueado.getNombre() %>
                </span>
        </a>
        <% } %>
    </div>
</header>


<section class="seccion-buscador position-relative z-3 d-flex justify-content-center mb-5">
    <form class="bg-white px-4 py-2 rounded-pill shadow-sm border border-dorado d-flex flex-column flex-md-row align-items-center" id="formBusqueda">
        <div class="grupo-input px-3 d-flex flex-column text-center text-md-start mb-2 mb-md-0">
            <label for="fecha" class="fw-semibold text-dorado-oscuro" style="font-size: 12px;">Cuándo</label>
            <input type="date" id="fecha" class="fs-6" required>
        </div>
        <div class="separador-linea mx-2"></div>
        <div class="grupo-input px-3 d-flex flex-column text-center text-md-start mb-3 mb-md-0">
            <label for="personas" class="fw-semibold text-dorado-oscuro" style="font-size: 12px;">Quiénes</label>
            <input type="number" id="personas" class="fs-6" placeholder="Personas" min="1" required>
        </div>
        <button type="submit" class="btn btn-personalizado rounded-pill fw-semibold px-4 py-2">Buscar</button>
    </form>
</section>


<main class="container mb-5">

    <section class="row g-4 mb-5">
        <div class="col-md-4">
            <article class="card tarjeta-evento rounded-4 h-100">
                <img src="${pageContext.request.contextPath}/VistaPrincipal/img/jardin.jpeg" class="card-img-top imagen-lugar object-fit-cover" alt="Jardín">
                <div class="card-body d-flex flex-column">
                    <h3 class="fs-5 fw-bold">Jardín Los Cerezos</h3>
                    <p class="text-dorado-oscuro flex-grow-1">Bajo las estrellas no solo es un espacio íntimo y privado, sino también el lugar donde harás realidad el sueño de tu evento.</p>
                    <div class="d-flex justify-content-between fw-bold mt-2">
                        <span>$10,000.00</span>
                        <span class="text-dorado-oscuro">Cuernavaca</span>
                    </div>
                </div>
            </article>
        </div>

        <div class="col-md-4">
            <article class="card tarjeta-evento rounded-4 h-100">
                <img src="${pageContext.request.contextPath}/VistaPrincipal/img/jardinnini.jpeg" class="card-img-top imagen-lugar object-fit-cover" alt="Jardín nini">
                <div class="card-body d-flex flex-column">
                    <h3 class="fs-5 fw-bold">Jardín Orquidea</h3>
                    <p class="text-dorado-oscuro flex-grow-1">Relájate en esta hermosa locación cerca de Cuernavaca ideal para eventos familiares y reuniones especiales.</p>
                    <div class="d-flex justify-content-between fw-bold mt-2">
                        <span>$2,000.00</span>
                        <span class="text-dorado-oscuro">Cuernavaca</span>
                    </div>
                </div>
            </article>
        </div>

        <div class="col-md-4">
            <article class="card tarjeta-evento rounded-4 h-100">
                <img src="${pageContext.request.contextPath}/VistaPrincipal/img/nuevolaredo.jpeg" class="card-img-top imagen-lugar object-fit-cover" alt="Nuevo Laredo">
                <div class="card-body d-flex flex-column">
                    <h3 class="fs-5 fw-bold">Nuevo Laredo</h3>
                    <p class="text-dorado-oscuro flex-grow-1">Jardín amplio y equipado para todo tipo de eventos masivos, bodas y graduaciones con excelente vista.</p>
                    <div class="d-flex justify-content-between fw-bold mt-2">
                        <span>$3,000.00</span>
                        <span class="text-dorado-oscuro">Xochitepec</span>
                    </div>
                </div>
            </article>
        </div>
    </section>

    <section class="bg-crema border border-dorado rounded-4 text-center p-4 p-md-5 mb-5 shadow-sm">
        <h2 class="fw-bold">Tipos de Eventos</h2>
        <p class="text-dorado-oscuro mb-4">Encuentra espacios y servicios adaptados a tus necesidades</p>

        <div class="row g-3 text-start text-md-center">
            <div class="col-6 col-md">
                <h4 class="fs-6 fw-bold">Bodas</h4>
                <p class="text-dorado-oscuro" style="font-size: 14px;">Espacios románticos y elegantes para que tu gran día sea inolvidable.</p>
            </div>
            <div class="col-6 col-md">
                <h4 class="fs-6 fw-bold">Jardines</h4>
                <p class="text-dorado-oscuro" style="font-size: 14px;">Hermosas áreas verdes al aire libre ideales para convivir en la naturaleza.</p>
            </div>
            <div class="col-6 col-md">
                <h4 class="fs-6 fw-bold">XV Años</h4>
                <p class="text-dorado-oscuro" style="font-size: 14px;">Lugares amplios y seguros para celebrar a lo grande con familia.</p>
            </div>
            <div class="col-6 col-md">
                <h4 class="fs-6 fw-bold">Fiestas</h4>
                <p class="text-dorado-oscuro" style="font-size: 14px;">Opciones versátiles para cumpleaños, graduaciones y reuniones privadas.</p>
            </div>
            <div class="col-6 col-md">
                <h4 class="fs-6 fw-bold">Servicios</h4>
                <p class="text-dorado-oscuro" style="font-size: 14px;">Encuentra música, banquetes, decoración y todo lo necesario.</p>
            </div>
        </div>

        <div class="mt-4">
            <a href="${pageContext.request.contextPath}/VistaPrincipal/otra-pagina.jsp" class="btn btn-descubrir rounded-pill px-4 py-2 fw-semibold text-decoration-none">
                Descubrir más
            </a>
        </div>
    </section>


    <section class="row align-items-center mb-5">
        <div class="col-md-6 mb-4 mb-md-0">
            <h2 class="fw-bold">Obtén las <span style="color: #96721D;">OFERTAS</span> de EvenOnline</h2>
            <p class="text-dorado-oscuro">Recibe ofertas exclusivas en tu bandeja de entrada, aprovecha todas las tarifas y promociones disponibles para ti.</p>
            <form class="d-flex mt-3" id="formOfertas">
                <input type="email" class="form-control me-2" placeholder="Correo electrónico" required>
                <button type="submit" class="btn btn-personalizado fw-semibold px-4">Enviar</button>
            </form>
        </div>
        <div class="col-md-6">
            <img src="${pageContext.request.contextPath}/VistaPrincipal/img/oferta.jpg" class="img-fluid rounded-4 shadow-sm" alt="Ofertas EvenOnline">
        </div>
    </section>
</main>

<footer class="bg-dorado border-top border-dorado py-4 mt-auto">
    <div class="container">
        <div class="row mb-3">
            <div class="col-md-6 mb-3 mb-md-0">
                <nav class="enlaces-pie fw-semibold mb-2 d-flex gap-3">
                    <a href="#" class="text-decoration-none">Inicio</a>
                    <a href="#" class="text-decoration-none">Eventos</a>
                    <a href="#" class="text-decoration-none">Experiencia</a>
                </nav>
                <div>
                    <p class="mb-1" style="color: #40310C;"> 7779867145</p>
                    <p class="mb-0" style="color: #40310C;"> EvenOnline@outlook.com</p>
                </div>
            </div>
            <div class="col-md-6 text-md-end">
                <h3 class="fs-5 fw-bold mb-1">EvenOnline</h3>
                <p class="mb-0" style="color: #40310C;">Síguenos</p>
            </div>
        </div>
        <div class="text-center pt-3 mt-3 border-top border-dark" style="color: #40310C;">
            <p class="mb-0 text-sm">© 2026 Todos los derechos reservados</p>
        </div>
    </div>
</footer>

</body>
</html>