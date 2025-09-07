//       <%--FUNCIONA AGREGAR TARJETAS--%>
   var cart = [];

   function addToCart(productId, nombre, precio) {
    console.log("Agregando producto:", { productId, nombre, precio });

    if (productId === 0) {
        console.error("El ProductoId es 0, revisa la fuente de los datos.");
        return;
    }

    var existingItem = cart.find(item => item.productId === productId);
    if (existingItem) {
        existingItem.cantidad += 1;
        existingItem.total = existingItem.precio * existingItem.cantidad;
    } else {
        cart.push({ 
            productId: productId, 
            nombre: nombre, 
            precio: precio, 
            cantidad: 1, 
            total: precio 
        });
    }
    updateCartMenu();
}
    
//    <%--FUNCION ITEMS CARRITO --%>

function updateCartMenu() {
    var cartItemsDiv = document.getElementById('cartItems');
    cartItemsDiv.innerHTML = '';

    var total = 0;

    if (cart.length > 0) {
        cart.forEach(function(item) {
            var cartItemDiv = document.createElement('div');
            cartItemDiv.classList.add('cart-item');
            cartItemDiv.innerHTML = `${item.productId} ${item.nombre} x${item.cantidad} - $${(item.precio * item.cantidad).toFixed(2)}`;
            cartItemsDiv.appendChild(cartItemDiv);

            total += item.precio * item.cantidad;
        });

        document.getElementById('emptyCartMessage').style.display = 'none';
        document.getElementById('cartTotal').innerHTML = `Total: $${total.toFixed(2)}`;
    } else {
        document.getElementById('emptyCartMessage').style.display = 'block';
        document.getElementById('cartTotal').innerHTML = `Total: $0.00`;
    }
}


//        <%--FUNCION ITEMS BOTÓN FINALIZAR COMPRA --%>

        function checkout() {
            var xhr = new XMLHttpRequest();
            xhr.open("POST", "Pedidos.aspx", true);
            xhr.setRequestHeader("Content-Type", "application/json;charset=UTF-8");

            var dataToSend = {
                sourcePage: "Catalogo.aspx",  // Indica la página de origen
                cart: cart
            };

            console.log("Datos enviados:", dataToSend);  // Verifica que los datos enviados sean correctos
            xhr.onreadystatechange = function () {
                if (xhr.readyState === 4 && xhr.status === 200) {
                    window.location.href = "Pedidos.aspx";
                } else if (xhr.readyState === 4 && xhr.status !== 200) {
                    alert("Hubo un error al procesar el pedido.");
                }
            };

            xhr.send(JSON.stringify(dataToSend));
        }