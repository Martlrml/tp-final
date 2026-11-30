<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link
	href="https://fonts.googleapis.com/css2?family=Bricolage+Grotesque:wght@600;800&family=IBM+Plex+Sans:wght@400;600&display=swap"
	rel="stylesheet">
<link rel="stylesheet" href="css/estilos.css">
<title>Taller de celulares | Bienvenido</title>
</head>
<body>
	<main class="acceso franja oscura">
		<div class="contenedor">
			<span class="etiqueta" data-entrada>Servicio técnico de
				celulares</span>
			<h1 data-entrada>¿Cómo querés ingresar?</h1>
			<p data-entrada style="margin-inline: auto">Elegí una opción para
				continuar.</p>

			<div class="opciones">
				<section class="opcion" data-entrada>
					<h2>Soy cliente</h2>
					<p>Conocé el servicio, registrá la consulta de tu celular y
						seguí el estado de tu reparación. No necesitás cuenta.</p>
					<a class="boton" href="index.jsp">Entrar como cliente</a>
				</section>

				<section class="opcion dueno" data-entrada>
					<h2>Soy el dueño</h2>
					<p>Administrá las consultas, cargá diagnósticos y controlá qué
						ve cada cliente.</p>
					<form id="form-dueno" autocomplete="off">
						<label for="clave">Contraseña</label> <input id="clave"
							name="clave" type="password" required>
						<p id="aviso-clave" role="alert"></p>
						<button class="boton" type="submit">Ingresar al panel</button>
					</form>
				</section>
			</div>
		</div>
	</main>
	<script src="js/acceso.js"></script>
	<script src="js/Animaciones.js"></script>
</body>
</html>
