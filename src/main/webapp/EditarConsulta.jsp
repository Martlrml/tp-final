
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="com.app.logica.Consultas"%>

<%
Consultas c = (Consultas) request.getAttribute("consulta");
%>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Editar consulta | Servicio Técnico</title>

<link rel="stylesheet"
	href="<%=request.getContextPath()%>/css/editar-consulta.css">
</head>

<body>

	<main class="contenedor-edicion">

		<section class="tarjeta-edicion">

			<div class="encabezado">
				<span class="etiqueta">SERVICIO TÉCNICO</span>
				<h1>Editar consulta</h1>
				<p>Modificá los datos de tu solicitud.</p>
			</div>

			<%
			if (c == null) {
			%>

			<div class="mensaje-error">No se recibió ninguna consulta para
				editar.</div>

			<a class="boton boton-secundario"
				href="<%=request.getContextPath()%>/SvListarConsulta"> Volver al
				listado </a>

			<%
			} else {
			%>

			<div class="informacion-consulta">
				<span>Consulta N.º</span> <strong>#<%=c.getID_Consulta()%></strong>
				<span class="estado-pendiente">Pendiente</span>
			</div>

			<form id="form-editar"
				action="<%=request.getContextPath()%>/SvEditarConsulta"
				method="post">

				<input type="hidden" name="id" value="<%=c.getID_Consulta()%>">

				<input type="hidden" name="telefono"
					value="<%=request.getParameter("telefono")%>">

				<div class="grupo-campo">
					<label for="modelo">Modelo del celular</label> <input type="text"
						id="modelo" name="modelo" value="<%=c.getModelo_Celular()%>"
						placeholder="Ej: Samsung Galaxy A54" required>
				</div>

				<div class="grupo-campo">
					<label for="descripcion">Descripción del problema</label>

					<textarea id="descripcion" name="descripcion" rows="5"
						placeholder="Describí el problema de tu dispositivo..." required><%=c.getDescripcion_Problema()%></textarea>
				</div>

				<div class="nota-informativa">
					<strong>Importante</strong>
					<p>Solo podés modificar tu solicitud mientras se encuentre
						pendiente.</p>
				</div>

				<div class="acciones">
					<a class="boton boton-secundario"
						href="<%=request.getContextPath()%>/SvListarConsulta">
						Cancelar </a>

					<button type="submit" class="boton boton-principal">
						Guardar cambios</button>
				</div>

			</form>

			<%
			}
			%>

		</section>

		<footer> Sistema de Gestión de Servicio Técnico </footer>

	</main>

	<script src="<%=request.getContextPath()%>/Js/editar-consulta.js"></script>

</body>
</html>
