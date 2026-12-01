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
<title>Taller de celulares | Mi reparación</title>
</head>
<%@ page import="java.util.List"%>
<%@ page import="com.app.logica.Consultas"%>

<body>

	<header class="barra">
		<div>
			<strong>Taller de celulares</strong>
			<nav>
				<a href="index.jsp" aria-current="page">Inicio</a><a
					href="nueva-consulta.html">Nueva consulta</a><a
					href="consultar.jsp">Ver mi reparación</a><a href="Bienvenida.jsp">Salir</a>
			</nav>
		</div>
	</header>

	<main>

		<h1 data-entrada>Estado de tu reparación</h1>

		<section class="panel" data-entrada>
			<form id="form-buscar" action="SvListarConsulta" method="get">

				<label for="telefono">Teléfono con el que te registraste</label> <input
					id="telefono" name="telefono" type="tel" inputmode="tel"
					maxlength="25" required>

				<button class="boton" type="submit">Buscar</button>

			</form>
		</section>

		<%
		List<Consultas> consultas = (List<Consultas>) request.getAttribute("consulta");
		%>

		<%
		if (consultas != null && !consultas.isEmpty()) {
			for (Consultas c : consultas) {
		%>

		<article class="panel">

			<div class="consulta-cabecera">

				<h2><%=c.getModelo_Celular()%></h2>

				<span class="estado pendiente"> <%=c.getEstado()%>
				</span>

			</div>

			<dl class="datos">

				<div>
					<dt>Fecha de registro</dt>
					<dd><%=c.getFecha_registro().format(java.time.format.DateTimeFormatter.ofPattern("dd/MM/yyyy"))%></dd>
				</div>

				<div>
					<dt>Problema que informaste</dt>
					<dd><%=c.getDescripcion_Problema()%></dd>
				</div>

			</dl>

			<div class="candado">

				<svg width="28" height="28" viewBox="0 0 24 24" fill="none"
					stroke="#9A6A00" stroke-width="2" aria-hidden="true">

                    <rect x="5" y="11" width="14" height="10" rx="2" />
                    <path d="M8 11V7a4 4 0 0 1 8 0v4" />

                </svg>

				<p style="margin: 0">Para saber a detalle preséntese
					presencialmente en nuestro local con el equipo.</p>

			</div>

			<div class="acciones">
				<form action="SvEliminarConsulta" method="post">
					<input type="hidden" name="id" value="<%=c.getID_Consulta()%>">
					<input type="hidden" name="telefono" value="<%= request.getParameter("telefono") %>">
					<button class="boton peligro" type="submit">Eliminar
						consulta</button>
				</form>

				<%
				if ("Pendiente".equals(c.getEstado())) {
				%>
				<form action="SvEditarConsulta" method="get">
					<input type="hidden" name="id" value="<%=c.getID_Consulta()%>">
					<input type="hidden" name="telefono" value="<%= request.getParameter("telefono") %>">
					<button class="boton editar" type="submit">Editar consulta</button>
				</form>
				<%
				}
				%>
			</div>


		</article>

		<%
		}
		}
		%>

		<p class="vacio" hidden>
			No encontramos consultas con ese teléfono. Revisá el número o <a
				href="nueva-consulta.html">creá una nueva consulta</a>.
		</p>

	</main>

	<script src="Js/Animaciones.js"></script>

</body>
</html>
<%@ page import="java.util.List"%>
<%@ page import="com.app.logica.Consultas"%>
```
