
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
<title>Taller de celulares | Servicio técnico</title>
</head>
<body>
	<header class="barra">
		<div>
			<strong>Taller de celulares</strong>
			<nav>
				<a href="index.jsp" aria-current="page">Inicio</a><a
					href="nueva-consulta.html">Nueva consulta</a><a
					href="consultar.jsp">Ver mi reparación</a><a 
					href="Bienvenida.jsp">Salir</a>
			</nav>
		</div>
	</header>

	<section class="franja oscura">
		<div class="contenedor hero-grid">
			<div>
				<span class="etiqueta" data-entrada>Servicio técnico
					especializado</span>
				<h1 data-entrada>Tu celular, de vuelta en tus manos.</h1>
				<p data-entrada>Reparamos celulares con diagnóstico claro,
					repuestos de calidad y un seguimiento online para que sepas en qué
					está tu equipo sin tener que llamar.</p>
				<div class="botones" data-entrada>
					<a class="boton" href="nueva-consulta.html">Hacer una consulta</a>
					<a class="boton secundario" href="consultar.jsp">Ver mi
						reparación</a>
				</div>
			</div>
			<ul class="hero-puntos" data-entrada>
				<li>Diagnóstico profesional<span>Revisamos el equipo y
						te contamos qué tiene realmente.</span></li>
				<li>Presupuesto antes de reparar<span>Sabés el costo y
						el tiempo estimado desde el principio.</span></li>
				<li>Seguimiento online<span>Consultá el estado de tu
						reparación cuando quieras.</span></li>
			</ul>
		</div>
	</section>

	<section class="franja clara">
		<div class="contenedor">
			<span class="etiqueta">Qué hacemos</span>
			<h2 class="titulo-seccion">Reparaciones para los problemas más
				comunes</h2>
			<div class="rejilla">
				<article class="servicio">
					<h3>Cambio de pantalla</h3>
					<p>Pantallas rotas, con manchas, líneas o táctil que no
						responde. Reemplazo del módulo completo.</p>
				</article>
				<article class="servicio">
					<h3>Cambio de batería</h3>
					<p>Si tu celular se apaga solo, dura poco o la batería está
						hinchada, la reemplazamos.</p>
				</article>
				<article class="servicio">
					<h3>Puerto de carga</h3>
					<p>Cable que no hace contacto o equipo que no carga: limpieza o
						cambio del puerto.</p>
				</article>
				<article class="servicio">
					<h3>Daños por agua y humedad</h3>
					<p>Limpieza interna y revisión de la placa. Cuanto antes lo
						traigas, más chances hay de salvarlo.</p>
				</article>
				<article class="servicio">
					<h3>Cámara, audio y botones</h3>
					<p>Parlante, micrófono, cámaras, vibrador y botones físicos que
						fallan o no funcionan.</p>
				</article>
				<article class="servicio">
					<h3>Software y datos</h3>
					<p>Equipo lento, trabado o que no enciende por el sistema:
						actualización, formateo y recuperación de información.</p>
				</article>
			</div>
		</div>
	</section>

	<section class="franja">
		<div class="contenedor">
			<span class="etiqueta">Cómo trabajamos</span>
			<h2 class="titulo-seccion">Cuatro pasos, sin vueltas</h2>
			<ol class="pasos">
				<li><h3>Contanos el problema</h3>
					<p>Completá el formulario en la web con tus datos, el modelo y
						qué le pasa al celular.</p></li>
				<li><h3>Traé tu equipo</h3>
					<p>Te esperamos en el local. El técnico lo revisa físicamente y
						encuentra la falla real.</p></li>
				<li><h3>Presupuesto y tiempos</h3>
					<p>Te informamos el diagnóstico, el costo, los repuestos y el
						tiempo estimado de entrega.</p></li>
				<li><h3>Seguimiento y retiro</h3>
					<p>Seguí el estado desde la web: pendiente, en revisión, en
						reparación y listo para retirar.</p></li>
			</ol>
		</div>
	</section>

	<section class="franja clara">
		<div class="contenedor dos-col">
			<div>
				<span class="etiqueta">Tu información, protegida</span>
				<h2>El detalle de tu reparación se entrega en persona</h2>
				<p>Cuando registrás una consulta desde la web, ves los datos que
					cargaste y el estado general. El diagnóstico, el presupuesto y los
					repuestos se habilitan cuando el técnico lo decide, después de
					revisar tu equipo en el local.</p>
				<p>Y si cambiás de opinión, podés eliminar tu consulta cuando
					quieras.</p>
			</div>
			<div class="nota-candado">
				<svg width="34" height="34" viewBox="0 0 24 24" fill="none"
					stroke="#9A6A00" stroke-width="2" aria-hidden="true">
                    <rect x="5" y="11" width="14" height="10" rx="2" />
                    <path d="M8 11V7a4 4 0 0 1 8 0v4" /></svg>
				<p>
					<strong>Candado digital.</strong> Nadie accede al diagnóstico de tu
					equipo hasta que el técnico lo habilita. Es una forma de cuidar tus
					datos y de que el presupuesto se hable cara a cara.
				</p>
			</div>
		</div>
	</section>

	<section class="franja">
		<div class="contenedor faq">
			<span class="etiqueta">Preguntas frecuentes</span>
			<h2 class="titulo-seccion">Antes de venir, quizás te interese
				saber</h2>
			<details>
				<summary>¿Necesito crear una cuenta?</summary>
				<p>No. Solo cargás tu nombre y teléfono en el formulario. Con
					ese teléfono después consultás tu reparación.</p>
			</details>
			<details>
				<summary>¿Cuánto cuesta el diagnóstico?</summary>
				<p>El técnico revisa el equipo y te pasa el presupuesto antes de
					empezar. No se repara nada sin que lo sepas.</p>
			</details>
			<details>
				<summary>¿Por qué no veo el diagnóstico en la web?</summary>
				<p>Por seguridad, el detalle se habilita cuando el técnico lo
					decide, luego de revisar tu equipo en el local. Hasta entonces ves
					la información inicial.</p>
			</details>
			<details>
				<summary>¿Cuánto tarda una reparación?</summary>
				<p>Depende de la falla y de la disponibilidad del repuesto. El
					tiempo estimado se informa en el presupuesto.</p>
			</details>
			<details>
				<summary>¿Puedo cancelar una consulta?</summary>
				<p>Sí. Desde "Ver mi reparación" podés eliminarla si decidís no
					continuar.</p>
			</details>
		</div>
	</section>

	<section class="franja clara">
		<div class="contenedor">
			<span class="etiqueta">Dónde encontrarnos</span>
			<h2 class="titulo-seccion">Visitanos en el local</h2>
			<div class="contacto">
				<div>
					<h3>Dirección</h3>
					<p>
						<span class="completar">Completar dirección</span>
					</p>
				</div>
				<div>
					<h3>Horarios</h3>
					<p>
						<span class="completar">Completar horarios</span>
					</p>
				</div>
				<div>
					<h3>Contacto</h3>
					<p>
						<span class="completar">Completar teléfono / WhatsApp</span>
					</p>
				</div>
			</div>
		</div>
	</section>

	<section class="franja oscura" style="text-align: center">
		<div class="contenedor">
			<h2>¿Tu celular tiene un problema?</h2>
			<p style="margin-inline: auto">Registrá tu consulta en menos de
				un minuto.</p>
			<a class="boton" href="nueva-consulta.html">Hacer una consulta</a>
		</div>
	</section>

	<footer class="pie">Taller de celulares · Proyecto de
		demostración</footer>
	<script src="Js/Animaciones.js"></script>
</body>
</html>
