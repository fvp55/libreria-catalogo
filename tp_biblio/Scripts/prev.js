
        function previewImage(input) {
            if (input.files && input.files[0]) {
                var reader = new FileReader();
                reader.onload = function (e) {
                    var img = document.getElementById('<%= Image1.ClientID %>');
                    img.src = e.target.result;

                    // Crear una imagen temporal para obtener sus dimensiones
                    var tempImg = new Image();
                    tempImg.onload = function () {
                        // Calcular las proporciones
                        var imgWidth = tempImg.width;
                        var imgHeight = tempImg.height;
                        var maxWidth = 200; // Ajusta el máximo ancho deseado
                        var maxHeight = 200; // Ajusta el máximo alto deseado
                        var ratio = Math.min(maxWidth / imgWidth, maxHeight / imgHeight);

                        // Establecer el tamaño del control de imagen para mantener la proporción
                        img.style.width = imgWidth * ratio + 'px';
                        img.style.height = imgHeight * ratio + 'px';
                    };
                    tempImg.src = e.target.result;

                    img.style.display = 'block'; // Mostrar la imagen
                }
                reader.readAsDataURL(input.files[0]);
            }
        }



     function resizeImageOnLoad() {
         var img = document.getElementById('<%= Image1.ClientID %>');
         img.onload = function () {
             var maxWidth = 300;  // Ajusta el máximo ancho
             var maxHeight = 300; // Ajusta el máximo alto
             var ratio = Math.min(maxWidth / img.naturalWidth, maxHeight / img.naturalHeight);

             img.width = img.naturalWidth * ratio;
             img.height = img.naturalHeight * ratio;
         };
     }
     window.onload = resizeImageOnLoad;