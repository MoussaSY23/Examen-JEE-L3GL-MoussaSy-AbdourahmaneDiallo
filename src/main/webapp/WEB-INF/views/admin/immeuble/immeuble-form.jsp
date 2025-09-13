<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Formulaire Immeuble</title>
    <%@ include file="/WEB-INF/views/includes/head.jspf" %>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 text-gray-800">

<!-- Navbar -->
<%@ include file="/WEB-INF/views/includes/navbar.jsp" %>

<div class="container mx-auto py-16 px-4 md:px-0 max-w-4xl">
    <div class="bg-white shadow-lg rounded-2xl p-8">
        <h2 class="text-3xl font-bold mb-6 text-center text-blue-600">
            <c:choose>
                <c:when test="${not empty immeuble}">Modifier Immeuble</c:when>
                <c:otherwise>Ajouter un Immeuble</c:otherwise>
            </c:choose>
        </h2>

        <c:if test="${not empty error}">
            <div class="bg-red-100 text-red-700 px-4 py-2 rounded mb-4">
                ${error}
            </div>
        </c:if>

        <form method="post" action="${pageContext.request.contextPath}/admin/immeubles" enctype="multipart/form-data" class="space-y-6">
            <c:if test="${not empty immeuble}">
                <input type="hidden" name="id" value="${immeuble.id}"/>
            </c:if>

            <div>
                <label class="block text-gray-700 font-semibold mb-2">Nom :</label>
                <input type="text" name="nom" value="${immeuble.nom}" required
                       class="w-full border border-gray-300 rounded-lg px-4 py-2 focus:ring-2 focus:ring-blue-400 focus:outline-none">
            </div>

            <div>
                <label class="block text-gray-700 font-semibold mb-2">Adresse :</label>
                <textarea name="adresse" required
                          class="w-full border border-gray-300 rounded-lg px-4 py-2 focus:ring-2 focus:ring-blue-400 focus:outline-none">${immeuble.adresse}</textarea>
            </div>

            <div>
                <label class="block text-gray-700 font-semibold mb-2">Description :</label>
                <textarea name="description"
                          class="w-full border border-gray-300 rounded-lg px-4 py-2 focus:ring-2 focus:ring-blue-400 focus:outline-none">${immeuble.description}</textarea>
            </div>

            <div>
                <label class="block text-gray-700 font-semibold mb-2">Gérant :</label>
                <select name="gerantId"
                        class="w-full border border-gray-300 rounded-lg px-4 py-2 focus:ring-2 focus:ring-blue-400 focus:outline-none">
                    <option value="">-- Aucun gérant --</option>
                    <c:forEach var="g" items="${gerants}">
                        <option value="${g.id}"
                            <c:if test="${not empty immeuble && not empty immeuble.gerant && immeuble.gerant.id == g.id}">selected</c:if>
                        >
                            ${g.nom} ${g.prenom} - ${g.email}
                        </option>
                    </c:forEach>
                </select>
                <p class="text-sm text-gray-500 mt-1">Sélectionnez un utilisateur ayant le rôle GERANT.</p>
            </div>

            <div>
                <label class="block text-gray-700 font-semibold mb-2">Image (jpg, png, gif, webp) :</label>
                <input type="file" name="image" accept="image/*"
                       class="w-full border border-gray-300 rounded-lg px-4 py-2 focus:ring-2 focus:ring-blue-400 focus:outline-none">
            </div>

            <c:if test="${not empty immeuble.image}">
                <div class="mt-4">
                    <p class="text-gray-600 font-semibold mb-2">Aperçu image actuelle :</p>
                    <img src="${pageContext.request.contextPath}/uploads/immeubles/${immeuble.image}"
                         alt="Aperçu" class="w-64 h-auto rounded-lg shadow-md border border-gray-200">
                </div>
            </c:if>

            <div class="flex justify-between items-center mt-6">
                <button type="submit"
                        class="bg-blue-600 text-white px-6 py-2 rounded-lg font-semibold hover:bg-blue-700 transition">
                    Enregistrer
                </button>
                <a href="${pageContext.request.contextPath}/admin/immeubles"
                   class="bg-gray-300 text-gray-700 px-6 py-2 rounded-lg font-semibold hover:bg-gray-400 transition">
                    Annuler
                </a>
            </div>
        </form>
    </div>
</div>

</body>
</html>
