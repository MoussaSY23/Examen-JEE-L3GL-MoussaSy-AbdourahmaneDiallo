<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Détails Location</title>
    <%@ include file="/WEB-INF/views/includes/head.jspf" %>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 text-gray-800">
<%@ include file="/WEB-INF/views/includes/navbar.jsp" %>

<div class="container mx-auto py-16 px-4 max-w-4xl">
    <div class="bg-white shadow-lg rounded-2xl p-8">
        <h2 class="text-3xl font-bold mb-6 text-center text-blue-600">Détails de la Location</h2>

        <div class="mb-6">
            <p><span class="font-semibold">Locataire:</span> ${location.locataire.nom} ${location.locataire.prenom}</p>
            <p><span class="font-semibold">Appartement:</span> ${location.appartement.numero} - ${location.appartement.immeuble.nom}</p>
            <p><span class="font-semibold">Montant:</span> ${location.montant} FCFA</p>
            <p><span class="font-semibold">Statut:</span> ${location.statut}</p>
            <p><span class="font-semibold">Date début:</span> ${location.dateDebut}</p>
            <p><span class="font-semibold">Date fin:</span> ${location.dateFin}</p>
        </div>

        <h3 class="text-2xl font-bold mb-4 text-blue-600">Paiements</h3>
        <c:if test="${not empty paiements}">
            <table class="w-full table-auto border border-gray-300 rounded-lg">
                <thead class="bg-gray-200">
                <tr>
                    <th class="px-4 py-2">Date</th>
                    <th class="px-4 py-2">Montant</th>
                    <th class="px-4 py-2">Mode de paiement</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="p" items="${paiements}">
                    <tr class="text-center border-t border-gray-300">
                        <td class="px-4 py-2">${p.datePaiement}</td>
                        <td class="px-4 py-2">${p.montant} FCFA</td>
                        <td class="px-4 py-2">${p.modePaiement}</td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </c:if>
        <c:if test="${empty paiements}">
            <p>Aucun paiement enregistré.</p>
        </c:if>

        <div class="mt-6">
            <a href="${pageContext.request.contextPath}/admin/locations" class="bg-gray-300 text-gray-700 px-6 py-2 rounded-lg font-semibold hover:bg-gray-400 transition">Retour</a>
        </div>
    </div>
</div>
</body>
</html>
