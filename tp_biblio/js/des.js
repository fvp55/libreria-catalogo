$(document).ready(function () {
    // Evento para desplegar o retraer solo cuando se haga clic en el encabezado
    $("#toggleButton").click(function (event) {
        $("#panelContent").slideToggle();
    });

    // Prevenir que el clic en los elementos internos cierre el panel
    $("#panelContent").click(function (event) {
        event.stopPropagation();
    });
});
