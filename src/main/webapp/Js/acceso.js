// Acceso del dueño (solo demostración). Reemplazar por un Servlet cuando se quiera algo real.
(function () {
  "use strict";
  const CLAVE = "taller123"; // contraseña de demostración: cambiala acá
  const form = document.getElementById("form-dueno");
  const aviso = document.getElementById("aviso-clave");
  const caja = document.querySelector(".opcion.dueno");
  if (!form) return;

  form.addEventListener("submit", function (e) {
    e.preventDefault();
    if (form.elements.clave.value === CLAVE) {
      window.location.href = "admin.jsp";
    } else {
      aviso.textContent = "Contraseña incorrecta.";
      caja.classList.remove("error");
      void caja.offsetWidth;
      caja.classList.add("error");
      form.elements.clave.select();
    }
  });
  caja.addEventListener("animationend", function () { caja.classList.remove("error"); });
})();