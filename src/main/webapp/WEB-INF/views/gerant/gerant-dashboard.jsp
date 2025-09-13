<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Dashboard Gérant</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
</head>
<body class="bg-gray-100 flex">

<!-- Sidebar -->
<%@ include file="/WEB-INF/views/includes/sidebar.jsp" %>
<!-- Contenu principal -->
<div class="flex-1 ml-64 p-8">

    <h1 class="text-3xl font-bold mb-6 text-center text-blue-600">Bienvenue, ${user.prenom}</h1>

    <!-- KPI Cards -->
    <div class="grid grid-cols-1 md:grid-cols-4 gap-6 mb-8">
        <div class="bg-white p-6 rounded-xl shadow-lg hover:shadow-xl transition">
            <h2 class="text-gray-500 font-semibold">Immeubles</h2>
            <p class="text-3xl font-bold mt-2 text-blue-600">${nbImmeubles}</p>
        </div>
        <div class="bg-white p-6 rounded-xl shadow-lg hover:shadow-xl transition">
            <h2 class="text-gray-500 font-semibold">Appartements</h2>
            <p class="text-3xl font-bold mt-2 text-green-600">${nbAppartements}</p>
        </div>
        <div class="bg-white p-6 rounded-xl shadow-lg hover:shadow-xl transition">
            <h2 class="text-gray-500 font-semibold">Locations en cours</h2>
            <p class="text-3xl font-bold mt-2 text-yellow-600">${nbLocationsEnCours}</p>
        </div>
        <div class="bg-white p-6 rounded-xl shadow-lg hover:shadow-xl transition">
            <h2 class="text-gray-500 font-semibold">Appartements libres</h2>
            <p class="text-3xl font-bold mt-2 text-red-600">
                ${immeubles.stream().flatMap(i -> i.getAppartements().stream()).filter(a -> "LIBRE".equalsIgnoreCase(a.getStatut())).count()}
            </p>
        </div>
    </div>

    <!-- Graphique des locations -->
    <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-6 mb-8">
        <c:forEach var="immeuble" items="${immeubles}">
            <div class="bg-white rounded-xl shadow-lg overflow-hidden hover:shadow-2xl transition">
                <c:choose>
                    <c:when test="${not empty immeuble.image}">
                        <c:choose>
                            <c:when test="${fn:contains(immeuble.image, '/')}">
                                <img src="${pageContext.request.contextPath}/${immeuble.image}" alt="${immeuble.nom}" class="w-full h-48 object-cover">
                            </c:when>
                            <c:otherwise>
                                <img src="${pageContext.request.contextPath}/uploads/immeubles/${immeuble.image}" alt="${immeuble.nom}" class="w-full h-48 object-cover">
                            </c:otherwise>
                        </c:choose>
                    </c:when>
                    <c:otherwise>
                        <img src="${pageContext.request.contextPath}/images/placeholder-building.svg" alt="${immeuble.nom}" class="w-full h-48 object-cover bg-gray-50">
                    </c:otherwise>
                </c:choose>
                <div class="p-4">
                    <h2 class="text-xl font-bold text-gray-700">${immeuble.nom}</h2>
                    <p class="text-gray-500 text-sm mb-2">${immeuble.adresse}</p>
                    <p class="text-gray-600 font-semibold mb-4">Appartements : ${immeuble.appartements.size()}</p>
                    <a href="${pageContext.request.contextPath}/gerant/immeuble-details?id=${immeuble.id}"
                       class="bg-blue-600 text-white px-4 py-2 rounded hover:bg-blue-700 transition text-center block">Voir détails</a>
                </div>
            </div>
        </c:forEach>
    </div>

    <!-- Tableau appartements -->
    <div class="bg-white p-6 rounded-xl shadow-lg mb-8 overflow-x-auto">
        <h2 class="text-xl font-bold mb-4 text-gray-700">Mes Appartements</h2>
        <table class="min-w-full table-auto border-collapse border border-gray-200">
            <thead class="bg-blue-100">
            <tr>
                <th class="px-4 py-2 border">Nom Immeuble</th>
                <th class="px-4 py-2 border">Appartement</th>
                <th class="px-4 py-2 border">Statut</th>
                <th class="px-4 py-2 border">Loyer</th>
                <th class="px-4 py-2 border">Chambres</th>
                <th class="px-4 py-2 border">Actions</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="immeuble" items="${immeubles}">
                <c:forEach var="app" items="${immeuble.appartements}">
                    <tr class="hover:bg-gray-50">
                        <td class="px-4 py-2 border">${immeuble.nom}</td>
                        <td class="px-4 py-2 border">${app.numero}</td>
                        <td class="px-4 py-2 border">
                            <span class="${app.statut eq 'LIBRE' ? 'text-green-600 font-semibold' : 'text-red-600 font-semibold'}">${app.statut}</span>
                        </td>
                        <td class="px-4 py-2 border">${app.loyer} F CFA</td>
                        <td class="px-4 py-2 border">${app.nbChambres}</td>
                        <td class="px-4 py-2 border">
                            <a href="${pageContext.request.contextPath}/gerant/edit-appartement?id=${app.id}" class="text-blue-600 hover:underline">Modifier</a>
                        </td>
                    </tr>
                </c:forEach>
            </c:forEach>
            </tbody>
        </table>
    </div>

    <!-- Notifications / Actions rapides -->
    <div class="grid grid-cols-1 md:grid-cols-2 gap-6 mb-8">
        <div class="bg-white p-6 rounded-xl shadow-lg">
            <h2 class="text-xl font-bold mb-4 text-gray-700">Notifications</h2>
            <ul class="list-disc pl-5">
                <li>Alerte: 2 locations fin de contrat ce mois-ci</li>
                <li>Nouvelle demande de location</li>
                <li>Appartements vacants à remplir</li>
            </ul>
        </div>
        <div class="bg-white p-6 rounded-xl shadow-lg">
            <h2 class="text-xl font-bold mb-4 text-gray-700">Actions rapides</h2>
            <div class="flex flex-col gap-2">
                <a href="${pageContext.request.contextPath}/gerant/add-immeuble" class="bg-blue-600 text-white px-4 py-2 rounded hover:bg-blue-700 text-center">Ajouter un immeuble</a>
                <a href="${pageContext.request.contextPath}/gerant/add-appartement" class="bg-green-600 text-white px-4 py-2 rounded hover:bg-green-700 text-center">Ajouter un appartement</a>
                <a href="${pageContext.request.contextPath}/gerant/add-location" class="bg-yellow-600 text-white px-4 py-2 rounded hover:bg-yellow-700 text-center">Ajouter une location</a>
            </div>
        </div>
    </div>

</div>
</body>
</html>
