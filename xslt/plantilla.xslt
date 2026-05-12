<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <xsl:template match="/">
        <html>
            <head>
                <meta charset="UTF-8" />
                <title>Catálogo de coches</title>
                <style>
                    body { font-family: Arial, sans-serif; margin: 20px; }
                    table { border-collapse: collapse; width: 100%; }
                    th, td { border: 1px solid #ccc; padding: 8px; text-align: left; }
                    th { background: #f2f2f2; }
                </style>
            </head>
            <body>
                <h1>Catálogo de coches</h1>
                <table>
                    <tr>
                        <th>Marca</th>
                        <th>Modelo</th>
                        <th>Año</th>
                        <th>Tipo</th>
                        <th>Precio</th>
                        <th>Motor</th>
                        <th>Combustible</th>
                        <th>Potencia</th>
                        <th>Transmisión</th>
                        <th>Consumo</th>
                    </tr>
                    <xsl:for-each select="catalogoCoches/coche">
                        <tr>
                            <td><xsl:value-of select="marca"/></td>
                            <td><xsl:value-of select="modelo"/></td>
                            <td><xsl:value-of select="anio"/></td>
                            <td><xsl:value-of select="tipo"/></td>
                            <td><xsl:value-of select="precio"/></td>
                            <td><xsl:value-of select="especificaciones/motor"/></td>
                            <td><xsl:value-of select="especificaciones/combustible"/></td>
                            <td><xsl:value-of select="especificaciones/potenciaCV"/></td>
                            <td><xsl:value-of select="especificaciones/transmision"/></td>
                            <td><xsl:value-of select="especificaciones/consumo"/></td>
                        </tr>
                    </xsl:for-each>
                </table>
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>