document.addEventListener("DOMContentLoaded", function () {
const el = document.querySelector("#<%= btnAbrirModal.ClientID %>");
});
    const modal = document.querySelector("#modal");
    const backdrop = document.querySelector("#modal-backdrop");
    
    // Obtener el ClientID después de que se haya procesado el servidor
    const el = document.querySelector("[id='<%= btnAbrirModal.ClientID %>']");

    const btnCerrarModal = document.querySelector("#<%= btnCerrarModal.ClientID %>");

    // Función para abrir el modal
    function abrirModal() {
        console.log("Modal abierto");
        modal.style.display = "block";
        backdrop.style.display = "block";
    }

    // Función para cerrar el modal
    function cerrarModal() {
        console.log("Modal cerrado");
        modal.style.display = "none";
        backdrop.style.display = "none";
    }

    // Asignar eventos a los botones
    if (btnAbrirModal) {
        btnAbrirModal.addEventListener("click", abrirModal);
    }
    if (btnCerrarModal) {
        btnCerrarModal.addEventListener("click", cerrarModal);
    }

    // Cerrar el modal haciendo clic en el fondo oscuro
    backdrop.addEventListener("click", cerrarModal);

    // Prevenir el cierre del modal al hacer clic dentro de él
    modal.addEventListener("click", (event) => {
        event.stopPropagation();  // Prevenir que el evento de clic se propague al fondo
    });
});
