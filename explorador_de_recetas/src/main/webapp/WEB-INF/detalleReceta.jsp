<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
    <head>
        <title>Detalle de Receta</title>
        <link rel="stylesheet" href="<c:url value='/css/estilos.css'/>">
    </head>
    <body>
        <div class="card">
            <h1>Detalle de Receta</h1>
            <c:choose>
                <c:when test="${encontrada}">
                    <h2>${nombreReceta}</h2>
                    <h3>Ingredientes:</h3>
                    <ul>
                        <c:forEach var="ing" items="${ingredientes}">
                            <li>${ing}</li>
                        </c:forEach>
                    </ul>
                    <p><a href="<c:url value='/recetas'/>">Volver a la lista</a></p>
                </c:when>
                <c:otherwise>
                    <p style="color:red;">
                        <c:out value="${mensajeError}" />
                    </p>
                    <p><a href="<c:url value='/recetas'/>">Volver a la lista</a></p>
                </c:otherwise>
            </c:choose>
        </div>
    </body>
</html>