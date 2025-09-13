<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Gestion des Locations</title>
    <%@ include file="/WEB-INF/views/includes/head.jspf" %>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 text-gray-800">

<div class="flex min-h-screen">

    <!-- Sidebar -->
    <div class="w-64 bg-white shadow-md">
        <%@ include file="/WEB-INF/views/includes/sidebar.jsp" %>
    </div>

    <!-- Contenu principal -->
    <div class="flex-1 p-6">

        <!-- Header / Breadcrumb -->
        <div class="flex justify-between items-center mb-8">
            <div>
                <h1 class="text-3xl font-bold text-blue-600">Demandes de Location</h1>
                <nav class="text-gray-500 text-sm mt-1">
                    Dashboard &gt; Locations &gt; Demandes
                </nav>
            </div>
            <div class="flex items-center space-x-4">
                <span class="text-gray-700 font-medium">Bonjour, ${sessionScope.user.nom}</span>
                <img src="${pageContext.request.contextPath}/images/avatar.png" alt="Profil" class="w-10 h-10 rounded-full">
            </div>
        </div>

        <!-- KPI / Statistiques -->
        <div class="grid grid-cols-1 md:grid-cols-4 gap-4 mb-8">
            <div class="bg-white p-4 rounded-xl shadow flex flex-col items-center">
                <span class="text-gray-500">Demandes en attente</span>
                <span class="text-2xl font-bold text-blue-600">${pendingDemandesCount}</span>
            </div>
            <div class="bg-white p-4 rounded-xl shadow flex flex-col items-center">
                <span class="text-gray-500">Locations en cours</span>
                <span class="text-2xl font-bold text-green-600">${ongoingLocationsCount}</span>
            </div>
            <div class="bg-white p-4 rounded-xl shadow flex flex-col items-center">
                <span class="text-gray-500">Appartements libres</span>
                <span class="text-2xl font-bold text-green-500">${availableAppartementsCount}</span>
            </div>
            <div class="bg-white p-4 rounded-xl shadow flex flex-col items-center">
                <span class="text-gray-500">Total des demandes</span>
                <span class="text-2xl font-bold text-purple-600">${totalDemandesCount}</span>
            </div>
        </div>

        <!-- Filtres et recherche -->
        <div class="bg-white p-4 rounded-xl shadow mb-6 flex flex-col md:flex-row justify-between items-center space-y-4 md:space-y-0">
            <input type="text" placeholder="Rechercher par locataire, appartement, statut..."
                   class="flex-grow border border-gray-300 rounded-lg px-4 py-2 focus:ring-2 focus:ring-blue-400 focus:outline-none">
            <select class="border border-gray-300 rounded-lg px-4 py-2 focus:ring-2 focus:ring-blue-400">
                <option value="">Tous les statuts</option>
                <option value="EN_ATTENTE">En attente</option>
                <option value="ACCEPTEE">Acceptée</option>
                <option value="REFUSEE">Refusée</option>
            </select>
            <button class="bg-blue-600 text-white px-6 py-2 rounded-lg hover:bg-blue-700 transition font-semibold">
                Filtrer
            </button>
        </div>

        <!-- Tableau des demandes -->
        <div class="overflow-x-auto bg-white rounded-xl shadow mb-12">
            <table class="min-w-full divide-y divide-gray-200">
                <thead class="bg-gray-50">
                <tr>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">ID</th>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Locataire</th>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Appartement</th>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Date demande</th>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Statut</th>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Actions</th>
                </tr>
                </thead>
                <tbody class="bg-white divide-y divide-gray-200">
                <c:forEach var="demande" items="${demandes}">
                    <tr>
                        <td class="px-6 py-4 whitespace-nowrap">${demande.id}</td>
                        <td class="px-6 py-4 whitespace-nowrap">${demande.locataire.nom} ${demande.locataire.prenom}</td>
                        <td class="px-6 py-4 whitespace-nowrap">${demande.appartement.numero} - ${demande.appartement.immeuble.nom}</td>
                        <td class="px-6 py-4 whitespace-nowrap">${demande.dateDemande}</td>
                        <td class="px-6 py-4 whitespace-nowrap">
                            <span class="px-2 inline-flex text-xs leading-5 font-semibold rounded-full
                                ${demande.statut == 'EN_ATTENTE' ? 'bg-yellow-200 text-yellow-800' :
                                demande.statut == 'ACCEPTEE' ? 'bg-green-200 text-green-800' :
                                'bg-red-200 text-red-800'}">
                                    ${demande.statut}
                            </span>
                        </td>
                        <td class="px-6 py-4 whitespace-nowrap flex space-x-2">
                            <c:if test="${sessionScope.user.role == 'ADMIN' || sessionScope.user.role == 'GERANT'}">
                                <form method="post" action="${pageContext.request.contextPath}/gerant/locations">
                                    <input type="hidden" name="action" value="accepter" />
                                    <input type="hidden" name="demandeId" value="${demande.id}" />
                                    <button type="submit" class="text-green-600 hover:underline">Accepter</button>
                                </form>
                                <form method="post" action="${pageContext.request.contextPath}/gerant/locations">
                                    <input type="hidden" name="action" value="refuser" />
                                    <input type="hidden" name="demandeId" value="${demande.id}" />
                                    <button type="submit" class="text-red-600 hover:underline">Refuser</button>
                                </form>
                            </c:if>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>

        <!-- Pagination -->
        <div class="flex justify-center mb-12">
            <nav class="inline-flex">
                <a href="#" class="px-4 py-2 bg-gray-200 text-gray-700 rounded-l-lg hover:bg-gray-300">Préc</a>
                <a href="#" class="px-4 py-2 bg-blue-600 text-white hover:bg-blue-700">1</a>
                <a href="#" class="px-4 py-2 bg-gray-200 text-gray-700 hover:bg-gray-300">2</a>
                <a href="#" class="px-4 py-2 bg-gray-200 text-gray-700 rounded-r-lg hover:bg-gray-300">Suiv</a>
            </nav>
        </div>

        <!-- Section Suggestions Appartements libres -->
        <div class="mb-12">
            <h2 class="text-3xl font-bold mb-6 text-blue-600">Appartements disponibles</h2>
            <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-6">
                <c:forEach var="app" items="${suggestions}">
                    <div class="bg-white rounded-xl shadow-lg overflow-hidden hover:shadow-2xl transition">
                        <img src="${pageContext.request.contextPath}/uploads/appartements/${app.image}"
                             alt="Appartement" class="w-full h-48 object-cover">
                        <div class="p-4">
                            <h3 class="text-xl font-semibold mb-2 text-blue-600">${app.numero}</h3>
                            <p class="text-gray-600 mb-1">Immeuble: ${app.immeuble.nom}</p>
                            <p class="text-gray-600 mb-1">Superficie: ${app.superficie} m²</p>
                            <p class="text-gray-600 mb-1">Chambres: ${app.nbChambres}</p>
                            <p class="text-lg font-bold text-green-600 mb-2">${app.loyer} FCFA</p>
                            <span class="inline-block px-3 py-1 rounded-full text-sm font-semibold
                                 ${app.statut == 'LIBRE' ? 'bg-green-200 text-green-800' : 'bg-red-200 text-red-800'}">
                                    ${app.statut}
                            </span>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </div>

    </div> <!-- fin contenu principal -->

</div> <!-- fin flex principal -->

</body>
</html>
