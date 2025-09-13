<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Détails Appartement</title>
    <%@ include file="/WEB-INF/views/includes/head.jspf" %>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100">

<c:choose>
<c:when test="${sessionScope.user.role == 'GERANT'}">
<%@ include file="/WEB-INF/views/includes/sidebar.jsp" %>
<div class="min-h-screen pl-64">
    </c:when>
    <c:otherwise>
        <%@ include file="/WEB-INF/views/includes/navbar.jsp" %>
    <div class="min-h-screen">
        </c:otherwise>
        </c:choose>

        <div class="container mx-auto px-4 py-12 max-w-5xl">
            <div class="bg-white shadow-lg rounded-2xl overflow-hidden">
                <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                    <div>
                        <img src="${pageContext.request.contextPath}/uploads/appartements/${appartement.image != null ? appartement.image : 'placeholder-building.svg'}"
                             alt="Appartement" class="w-full h-64 md:h-96 object-cover rounded-lg">
                    </div>
                    <div class="p-6 md:p-8 flex flex-col justify-between">
                        <div>
                            <h2 class="text-2xl md:text-3xl font-bold text-blue-600 mb-4">Appartement ${appartement.numero}</h2>
                            <p class="text-gray-700 mb-2"><span class="font-semibold">Immeuble :</span> ${appartement.immeuble.nom}</p>
                            <p class="text-gray-700 mb-2"><span class="font-semibold">Adresse :</span> ${appartement.immeuble.adresse}</p>
                            <p class="text-gray-700 mb-2"><span class="font-semibold">Superficie :</span> ${appartement.superficie} m²</p>
                            <p class="text-gray-700 mb-2"><span class="font-semibold">Nombre de chambres :</span> ${appartement.nbChambres}</p>
                            <p class="text-green-600 font-bold text-lg md:text-xl mb-4">Loyer : ${appartement.loyer} € / mois</p>
                            <p class="text-gray-700 mb-4"><span class="font-semibold">Statut :</span> ${appartement.statut}</p>
                        </div>
                        <div class="flex flex-col sm:flex-row gap-4 mt-6">
                            <c:choose>
                                <c:when test="${sessionScope.user.role == 'GERANT'}">
                                    <a href="${pageContext.request.contextPath}/gerant/appartements?action=edit&id=${appartement.id}"
                                       class="bg-yellow-400 hover:bg-yellow-500 text-white px-6 py-2 rounded-lg font-semibold transition text-center">
                                        Modifier
                                    </a>
                                    <a href="${pageContext.request.contextPath}/gerant/appartements"
                                       class="bg-gray-300 hover:bg-gray-400 text-gray-800 px-6 py-2 rounded-lg font-semibold transition text-center">
                                        Retour
                                    </a>
                                </c:when>
                                <c:otherwise>
                                    <a href="${pageContext.request.contextPath}/admin/appartements?action=edit&id=${appartement.id}"
                                       class="bg-yellow-400 hover:bg-yellow-500 text-white px-6 py-2 rounded-lg font-semibold transition text-center">
                                        Modifier
                                    </a>
                                    <a href="${pageContext.request.contextPath}/admin/appartements"
                                       class="bg-gray-300 hover:bg-gray-400 text-gray-800 px-6 py-2 rounded-lg font-semibold transition text-center">
                                        Retour
                                    </a>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </div>
                </div>
            </div>
        </div>

    </div>
</body>
</html>
