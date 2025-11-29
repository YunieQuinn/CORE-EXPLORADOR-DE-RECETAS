<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <title>Explorador de Recetas</title>
    <link rel="stylesheet" href="<c:url value='/css/estilos.css'/>">
</head>
<body>
    <div class="card">
        <h1>Lista de Recetas</h1>
        <ul>
            <c:forEach var="receta" items="${listaRecetas}">
                <li>
                    <a href="<c:url value='/recetas/${receta}' />">${receta}</a>
                </li>
            </c:forEach>
        </ul>
    </div>
</body>
</html>