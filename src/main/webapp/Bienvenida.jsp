
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="es">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link
	href="https://fonts.googleapis.com/css2?family=Bricolage+Grotesque:wght@600;700;800&family=IBM+Plex+Sans:wght@400;500;600;700&display=swap"
	rel="stylesheet">

<link rel="stylesheet" href="css/estilos.css">
<link rel="stylesheet" href="css/bienvenida.css">

<title>Taller de celulares | Bienvenido</title>
</head>

<body>

	<main class="acceso bienvenida">

		<div class="bienvenida-contenedor">

			<header class="bienvenida-marca" data-entrada>
				<div class="marca-icono">ST</div>
				<div>
					<strong>Servicio Técnico</strong> <span>Gestión de
						reparaciones</span>
				</div>
			</header>

			<section class="bienvenida-intro">
				<span class="etiqueta" data-entrada>BIENVENIDO A NUESTRO
					TALLER</span>

				<h1 data-entrada>
					Tu celular en<br> <span>buenas manos.</span>
				</h1>

				<p data-entrada>Gestionamos cada reparación con atención,
					transparencia y compromiso. Elegí cómo querés ingresar para
					continuar.</p>

				<div class="bienvenida-detalle" data-entrada>
					<span class="detalle-punto"></span> <span>Atención y
						seguimiento de reparaciones</span>
				</div>
			</section>

			<section class="opciones">

				<article class="opcion opcion-cliente" data-entrada>

					<div class="opcion-icono">
						<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
							stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">
                            <rect x="6" y="2" width="12" height="20"
								rx="2" />
                            <path d="M10 18h4" />
                        </svg>
					</div>

					<span class="opcion-etiqueta">ACCESO PARA CLIENTES</span>

					<h2>Soy cliente</h2>

					<p>Registrá una nueva consulta, conocé nuestros servicios y
						consultá el estado de tu reparación.</p>

					<a class="boton bienvenida-boton" href="index.jsp"> Entrar como
						cliente <span aria-hidden="true">→</span>
					</a> <span class="opcion-nota">No necesitás crear una cuenta</span>

				</article>

				<article class="opcion opcion-dueno" data-entrada>

					<div class="opcion-icono">
						<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
							stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">
                            <rect x="3" y="11" width="18" height="11"
								rx="2" />
                            <path d="M7 11V7a5 5 0 0 1 10 0v4" />
                            <circle cx="12" cy="16.5" r="1" />
                        </svg>
					</div>

					<span class="opcion-etiqueta">ACCESO PRIVADO</span>

					<h2>Soy el dueño</h2>

					<p>Accedé al panel de administración para gestionar consultas y
						controlar las reparaciones.</p>

					<form id="form-dueno" autocomplete="off">

						<label for="clave">Contraseña de acceso</label> <input id="clave"
							name="clave" type="password" placeholder="Ingresá tu contraseña"
							required>

						<p id="aviso-clave" role="alert"></p>

						<button class="boton bienvenida-boton" type="submit">
							Ingresar al panel <span aria-hidden="true">→</span>
						</button>

					</form>

					<span class="opcion-nota">Área exclusiva de administración</span>

				</article>

			</section>

			<footer class="bienvenida-footer" data-entrada>
				<span>Servicio Técnico de Celulares</span> <span>Atención ·
					Confianza · Compromiso</span>
			</footer>

		</div>

	</main>

	<script src="Js/acceso.js"></script>
	<script src="Js/Animaciones.js"></script>

</body>
</html>
