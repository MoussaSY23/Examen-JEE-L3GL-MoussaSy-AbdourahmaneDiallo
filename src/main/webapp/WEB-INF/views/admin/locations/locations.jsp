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

<%@ include file="/WEB-INF/views/includes/navbar.jsp" %>

<div class="container mx-auto py-12 px-4 max-w-6xl">

    <!-- Statistiques -->
    <div class="grid grid-cols-1 md:grid-cols-4 gap-6 mb-12">
        <div class="bg-blue-500 text-white p-6 rounded-xl shadow-md">
            <h3 class="text-xl font-bold">Total Locations</h3>
            <p class="text-3xl font-semibold mt-2">${totalLocations}</p>
        </div>
        <div class="bg-green-500 text-white p-6 rounded-xl shadow-md">
            <h3 class="text-xl font-bold">Locations en cours</h3>
            <p class="text-3xl font-semibold mt-2">${locationsEnCours}</p>
        </div>
        <div class="bg-yellow-500 text-white p-6 rounded-xl shadow-md">
            <h3 class="text-xl font-bold">Montant total payé</h3>
            <p class="text-3xl font-semibold mt-2">${montantTotal}</p>
        </div>
        <div class="bg-red-500 text-white p-6 rounded-xl shadow-md">
            <h3 class="text-xl font-bold">Locations annulées</h3>
            <p class="text-3xl font-semibold mt-2">${locationsAnnulees}</p>
        </div>
    </div>

    <!-- Recherche et filtre -->
    <div class="flex flex-col md:flex-row justify-between items-center mb-8 gap-4">
        <input type="text" placeholder="Rechercher locataire, appartement..." class="w-full md:w-1/2 p-2 rounded-lg border border-gray-300 focus:ring-2 focus:ring-blue-400 focus:outline-none">
        <select class="w-full md:w-1/4 p-2 rounded-lg border border-gray-300 focus:ring-2 focus:ring-blue-400 focus:outline-none">
            <option value="">Tous les statuts</option>
            <option value="EN_COURS">En cours</option>
            <option value="TERMINE">Terminé</option>
            <option value="ANNULE">Annulé</option>
        </select>
        <a href="${pageContext.request.contextPath}/admin/locations?action=new"
           class="bg-blue-600 text-white px-6 py-2 rounded-lg font-semibold hover:bg-blue-700 transition">
            Ajouter une Location
        </a>
    </div>

    <!-- Liste des locations -->
    <div class="grid grid-cols-1 md:grid-cols-3 lg:grid-cols-4 gap-6">
        <c:forEach var="loc" items="${locations}">
            <div class="bg-white rounded-xl shadow-md overflow-hidden transition transform hover:-translate-y-1 hover:shadow-lg">
                <img src="${pageContext.request.contextPath}/uploads/appartements/${loc.appartement.image}" alt="${loc.appartement.numero}" class="w-full h-48 object-cover">
                <div class="p-4">
                    <h3 class="font-bold text-lg text-blue-600">${loc.appartement.numero} - ${loc.appartement.immeuble.nom}</h3>
                    <p class="text-gray-600">Locataire: ${loc.locataire.nom} ${loc.locataire.prenom}</p>
                    <p class="text-gray-600">Montant: ${loc.montant} FCFA</p>
                    <p class="text-gray-600">Statut:
                        <span class="${loc.statut == 'EN_COURS' ? 'text-green-600' : (loc.statut == 'TERMINE' ? 'text-gray-600' : 'text-red-600')} font-semibold">
                                ${loc.statut}
                        </span>
                    </p>
                    <div class="mt-4 flex justify-between">
                        <a href="${pageContext.request.contextPath}/admin/locations?action=details&id=${loc.id}" class="text-blue-600 hover:underline">Détails</a>
                        <a href="${pageContext.request.contextPath}/admin/locations?action=edit&id=${loc.id}" class="text-yellow-600 hover:underline">Modifier</a>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>

    <!-- Pagination -->
    <div class="flex justify-center mt-12 gap-2">
        <button class="px-4 py-2 bg-gray-300 rounded hover:bg-gray-400">Précédent</button>
        <button class="px-4 py-2 bg-gray-300 rounded hover:bg-gray-400">1</button>
        <button class="px-4 py-2 bg-gray-300 rounded hover:bg-gray-400">2</button>
        <button class="px-4 py-2 bg-gray-300 rounded hover:bg-gray-400">Suivant</button>
    </div>

    <!-- Section services -->
    <div class="bg-blue-50 mt-16 py-16 rounded-xl px-8 flex flex-col md:flex-row items-center gap-8">
        <div class="md:w-1/2">
            <h2 class="text-3xl font-bold mb-4 text-blue-600">Nos Services</h2>
            <p class="text-gray-700 mb-4">Location simple, rapide et sécurisée pour tous types d’appartements. Paiements sécurisés et support client 24/7.</p>
            <ul class="list-disc list-inside text-gray-700 space-y-2">
                <li>Paiements en ligne sécurisés</li>
                <li>Support client 24/7</li>
                <li>Appartements vérifiés et garantis</li>
            </ul>
        </div>
        <div class="md:w-1/2">
            <img src="${pageContext.request.contextPath}/images/1662507304421.jpeg" alt="Services" class="w-full rounded-lg shadow-md">
        </div>
    </div>

</div>
<%@ include file="/WEB-INF/views/includes/footer.jsp" %>
</body>
</html>
