
document.addEventListener("DOMContentLoaded", function () {

    const formulario = document.getElementById("form-editar");

    if (formulario) {

        formulario.addEventListener("submit", function (event) {

            const confirmar = confirm(
                "¿Estás seguro de que querés guardar los cambios?"
            );

            if (!confirmar) {
                event.preventDefault();
            }

        });

    }

});
