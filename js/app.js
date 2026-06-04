async function cargarCoches() {
    const contenedor = document.getElementById("contenedor-coches");

    try {
        const respuesta = await fetch("datos-2.json");

        if (!respuesta.ok) {
            throw new Error("No se pudo cargar el archivo JSON.");
        }

        const datos = await respuesta.json();
        const coches = datos.catalogoCoches.coche;

        contenedor.innerHTML = "";

        coches.forEach((coche) => {
            const tarjeta = document.createElement("article");
            tarjeta.className = "tarjeta-coche";

            tarjeta.innerHTML = `
                <h2>${coche.marca} ${coche.modelo}</h2>
                <p><strong>Año:</strong> ${coche.anio}</p>
                <p><strong>Tipo:</strong> ${coche.tipo}</p>
                <p><strong>Precio:</strong> ${coche.precio["#text"]} ${coche.precio["@moneda"]}</p>
                <div class="especificaciones">
                    <h3>Especificaciones</h3>
                    <p><strong>Motor:</strong> ${coche.especificaciones.motor}</p>
                    <p><strong>Combustible:</strong> ${coche.especificaciones.combustible}</p>
                    <p><strong>Potencia:</strong> ${coche.especificaciones.potenciaCV} CV</p>
                    <p><strong>Transmisión:</strong> ${coche.especificaciones.transmision}</p>
                    <p><strong>Consumo:</strong> ${coche.especificaciones.consumo}</p>
                </div>
            `;

            contenedor.appendChild(tarjeta);
        });
    } catch (error) {
        contenedor.innerHTML = `<p class="error">Error: ${error.message}</p>`;
    }
}

cargarCoches();