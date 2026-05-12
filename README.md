# Pedro_PérezMartínez_LM_UD7

# Práctica UD7 - Conversión y adaptación de documentos

La temática elegida para esta práctica ha sido un catálogo de coches. Se ha trabajado con varios modelos de distintas marcas, incluyendo información como marca, modelo, año, tipo, precio y especificaciones técnicas, para disponer de un conjunto de datos estructurado y con cierta complejidad interna, tal y como exige la práctica [1].

En la carpeta `datos/` se incluye el archivo original `datos.xml`, su conversión a `datos.json` y el script `conversion.py` utilizado para realizar la transformación entre XML y JSON mediante Python, que es uno de los requisitos principales del ejercicio [1].

En la carpeta `xslt/` se incluye el archivo `plantilla.xslt`, el script `transformar.py` para aplicar la transformación y el archivo `salida.html` generado a partir del XML, permitiendo visualizar los datos en formato HTML mediante XSLT [1].

En la carpeta `js/` se incluye una segunda visualización de los datos a partir de `datos.json`, utilizando `index.html`, `app.js` y `styles.css`, de forma que los coches se cargan dinámicamente en la página con JavaScript, tal y como pide el enunciado de la práctica [1].