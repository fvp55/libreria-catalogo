function consultarWhatsApp() {
    var cartItems = cart.map(item => `${item.nombre} x${item.cantidad}`).join(", ");
    var totalPrice = document.getElementById('cartTotal').innerText;
    var message = `Hola, me gustaría consultar sobre los siguientes productos: ${cartItems}. El total es ${totalPrice}.`;


    // Enlace para abrir WhatsApp en la app o versión online
    var whatsappUrl = `https://wa.me/+5493573499613?text=${encodeURIComponent(message)}`;

    window.open(whatsappUrl, '_blank');
}