<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Formulaire Appartement</title>
    <%@ include file="/WEB-INF/views/includes/head.jspf" %>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 text-gray-800">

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

        <div class="container mx-auto py-12 px-4 md:px-0 max-w-3xl">
            <div class="bg-white shadow-lg rounded-2xl p-6 md:p-8">
                <h2 class="text-2xl md:text-3xl font-bold mb-6 text-center text-blue-600">
                    <c:choose>
                        <c:when test="${not empty appartement}">Modifier Appartement</c:when>
                        <c:otherwise>Ajouter Appartement</c:otherwise>
                    </c:choose>
                </h2>

                <form method="post" action="${pageContext.request.contextPath}/admin/appartements"
                      enctype="multipart/form-data" class="space-y-6">

                    <c:if test="${not empty appartement}">
                        <input type="hidden" name="id" value="${appartement.id}"/>
                    </c:if>

                    <div>
                        <label class="block text-gray-700 font-semibold mb-2">Numéro :</label>
                        <input type="text" name="numero" value="${appartement.numero}" required
                               class="w-full border border-gray-300 rounded-lg px-4 py-2 focus:ring-2 focus:ring-blue-400 focus:outline-none">
                    </div>

                    <div>
                        <label class="block text-gray-700 font-semibold mb-2">Superficie (m²) :</label>
                        <input type="number" step="0.1" name="superficie" value="${appartement.superficie}" required
                               class="w-full border border-gray-300 rounded-lg px-4 py-2 focus:ring-2 focus:ring-blue-400 focus:outline-none">
                    </div>

                    <div>
                        <label class="block text-gray-700 font-semibold mb-2">Nombre de chambres :</label>
                        <input type="number" name="nbChambres" value="${appartement.nbChambres}" required
                               class="w-full border border-gray-300 rounded-lg px-4 py-2 focus:ring-2 focus:ring-blue-400 focus:outline-none">
                    </div>

                    <div>
                        <label class="block text-gray-700 font-semibold mb-2">Loyer (€) :</label>
                        <input type="number" step="0.01" name="loyer" value="${appartement.loyer}" required
                               class="w-full border border-gray-300 rounded-lg px-4 py-2 focus:ring-2 focus:ring-blue-400 focus:outline-none">
                    </div>

                    <div>
                        <label class="block text-gray-700 font-semibold mb-2">Statut :</label>
                        <select name="statut" class="w-full border border-gray-300 rounded-lg px-4 py-2 focus:ring-2 focus:ring-blue-400 focus:outline-none">
                            <option value="LIBRE" <c:if test="${appartement.statut=='LIBRE'}">selected</c:if>>Libre</option>
                            <option value="LOUE" <c:if test="${appartement.statut=='LOUE'}">selected</c:if>>Loué</option>
                        </select>
                    </div>

                    <div>
                        <label class="block text-gray-700 font-semibold mb-2">Immeuble :</label>
                        <select name="immeubleId" required
                                class="w-full border border-gray-300 rounded-lg px-4 py-2 focus:ring-2 focus:ring-blue-400 focus:outline-none">
                            <c:forEach var="i" items="${immeubles}">
                                <option value="${i.id}" <c:if test="${not empty appartement && appartement.immeuble.id == i.id}">selected</c:if>>
                                        ${i.nom}
                                </option>
                            </c:forEach>
                        </select>
                    </div>

                    <div>
                        <label class="block text-gray-700 font-semibold mb-2">Image :</label>
                        <input type="file" name="image" accept="image/*"
                               class="w-full border border-gray-300 rounded-lg px-4 py-2 focus:ring-2 focus:ring-blue-400 focus:outline-none">
                        <c:if test="${not empty appartement.image}">
                            <p class="mt-2 text-gray-600">Aperçu actuel :</p>
                            <img src="${pageContext.request.contextPath}/uploads/appartements/${appartement.image}"
                                 alt="Aperçu" class="w-64 h-auto rounded-lg shadow-md border border-gray-200 mt-2">
                        </c:if>
                    </div>

                    <div class="flex flex-col sm:flex-row justify-between items-center mt-6 gap-4">
                        <c:choose>
                            <c:when test="${sessionScope.user.role == 'GERANT'}">
                                <button type="submit"
                                        class="bg-blue-600 text-white px-6 py-2 rounded-lg font-semibold hover:bg-blue-700 transition w-full sm:w-auto">
                                    Enregistrer
                                </button>
                                <a href="${pageContext.request.contextPath}/gerant/appartements"
                                   class="bg-gray-300 text-gray-700 px-6 py-2 rounded-lg font-semibold hover:bg-gray-400 transition w-full sm:w-auto text-center">
                                    Annuler
                                </a>
                            </c:when>
                            <c:otherwise>
                                <button type="submit"
                                        class="bg-blue-600 text-white px-6 py-2 rounded-lg font-semibold hover:bg-blue-700 transition w-full sm:w-auto">
                                    Enregistrer
                                </button>
                                <a href="${pageContext.request.contextPath}/admin/appartements"
                                   class="bg-gray-300 text-gray-700 px-6 py-2 rounded-lg font-semibold hover:bg-gray-400 transition w-full sm:w-auto text-center">
                                    Annuler
                                </a>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </form>
            </div>
        </div>

    </div>
</body>
</html>
