<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Formulaire Location</title>
    <%@ include file="/WEB-INF/views/includes/head.jspf" %>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 text-gray-800">
<%@ include file="/WEB-INF/views/includes/navbar.jsp" %>

<div class="container mx-auto py-16 px-4 md:px-0 max-w-3xl">
    <div class="bg-white shadow-lg rounded-2xl p-8">
        <h2 class="text-3xl font-bold mb-6 text-center text-blue-600">
            <c:choose>
                <c:when test="${not empty location}">Modifier Location</c:when>
                <c:otherwise>Ajouter Location</c:otherwise>
            </c:choose>
        </h2>

        <form method="post" action="${pageContext.request.contextPath}/admin/locations" class="space-y-6">
            <c:if test="${not empty location}">
                <input type="hidden" name="id" value="${location.id}"/>
            </c:if>

            <div>
                <label class="block text-gray-700 font-semibold mb-2">Locataire :</label>
                <select name="locataireId" required class="w-full border border-gray-300 rounded-lg px-4 py-2 focus:ring-2 focus:ring-blue-400 focus:outline-none">
                    <c:forEach var="user" items="${locataires}">
                        <option value="${user.id}" <c:if test="${location != null && location.locataire.id == user.id}">selected</c:if>>
                                ${user.nom} ${user.prenom}
                        </option>
                    </c:forEach>
                </select>
            </div>

            <div>
                <label class="block text-gray-700 font-semibold mb-2">Appartement :</label>
                <select name="appartementId" required class="w-full border border-gray-300 rounded-lg px-4 py-2 focus:ring-2 focus:ring-blue-400 focus:outline-none">
                    <c:forEach var="app" items="${appartements}">
                        <option value="${app.id}" <c:if test="${location != null && location.appartement.id == app.id}">selected</c:if>>
                                ${app.numero} - ${app.immeuble.nom} (${app.statut})
                        </option>
                    </c:forEach>
                </select>
            </div>

            <div>
                <label class="block text-gray-700 font-semibold mb-2">Date début :</label>
                <input type="date" name="dateDebut" value="${location.dateDebut}" required class="w-full border border-gray-300 rounded-lg px-4 py-2 focus:ring-2 focus:ring-blue-400 focus:outline-none">
            </div>

            <div>
                <label class="block text-gray-700 font-semibold mb-2">Date fin :</label>
                <input type="date" name="dateFin" value="${location.dateFin}" required class="w-full border border-gray-300 rounded-lg px-4 py-2 focus:ring-2 focus:ring-blue-400 focus:outline-none">
            </div>

            <div>
                <label class="block text-gray-700 font-semibold mb-2">Montant :</label>
                <input type="number" step="0.01" name="montant" value="${location.montant}" required class="w-full border border-gray-300 rounded-lg px-4 py-2 focus:ring-2 focus:ring-blue-400 focus:outline-none">
            </div>

            <div>
                <label class="block text-gray-700 font-semibold mb-2">Statut :</label>
                <select name="statut" required class="w-full border border-gray-300 rounded-lg px-4 py-2 focus:ring-2 focus:ring-blue-400 focus:outline-none">
                    <option value="EN_COURS" <c:if test="${location != null && location.statut == 'EN_COURS'}">selected</c:if>>En cours</option>
                    <option value="TERMINE" <c:if test="${location != null && location.statut == 'TERMINE'}">selected</c:if>>Terminé</option>
                    <option value="ANNULE" <c:if test="${location != null && location.statut == 'ANNULE'}">selected</c:if>>Annulé</option>
                </select>
            </div>

            <div class="flex justify-between items-center mt-6">
                <button type="submit" class="bg-blue-600 text-white px-6 py-2 rounded-lg font-semibold hover:bg-blue-700 transition">Enregistrer</button>
                <a href="${pageContext.request.contextPath}/admin/locations" class="bg-gray-300 text-gray-700 px-6 py-2 rounded-lg font-semibold hover:bg-gray-400 transition">Annuler</a>
            </div>
        </form>
    </div>
</div>
</body>
</html>
