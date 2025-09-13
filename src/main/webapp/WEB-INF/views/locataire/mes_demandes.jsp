<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Mes demandes - M LO Makhmadane</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>
</head>
<body class="bg-gray-100 text-gray-800">

<%@ include file="/WEB-INF/views/includes/navbar.jsp" %>

<!-- Bannière attrayante -->
<section class="bg-blue-600 text-white py-16">
    <div class="max-w-5xl mx-auto px-4 text-center">
        <h1 class="text-4xl font-bold mb-4">Vos demandes de location</h1>
        <p class="text-lg">Suivez l'état de vos demandes et découvrez d'autres appartements qui pourraient vous intéresser.</p>
    </div>
</section>

<!-- Container principal avec marge entre bannière et cartes -->
<div class="max-w-5xl mx-auto mt-12 px-4">

    <!-- Barre de recherche et filtre -->
    <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-3 mb-6">
        <input type="text" placeholder="Rechercher un appartement..." class="border rounded px-3 py-2 w-full sm:w-72"/>
        <select class="border rounded px-3 py-2 w-full sm:w-48">
            <option value="">Toutes les demandes</option>
            <option value="EN_ATTENTE">En attente</option>
            <option value="ACCEPTEE">Acceptée</option>
            <option value="REFUSEE">Refusée</option>
        </select>
        <button class="bg-blue-600 text-white px-4 py-2 rounded hover:bg-blue-700 transition">Filtrer</button>
    </div>

    <!-- Vérifier si aucune demande -->
    <c:choose>
        <c:when test="${empty demandes}">
            <p class="text-gray-600 text-center py-10">Vous n'avez fait aucune demande pour le moment.</p>
        </c:when>
        <c:otherwise>
            <!-- Grille de cartes -->
            <div class="grid sm:grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8">
                <c:forEach var="d" items="${demandes}">
                    <div class="bg-white rounded-xl shadow-md p-4 hover:shadow-xl transform hover:-translate-y-1 transition">
                        <!-- Image appartement -->
                        <c:choose>
                            <c:when test="${not empty d.appartement.image}">
                                <c:set var="imgVal" value="${d.appartement.image}"/>
                                <c:choose>
                                    <c:when test="${fn:startsWith(imgVal,'http://') or fn:startsWith(imgVal,'https://')}">
                                        <img src="${imgVal}" alt="Appartement" class="w-full h-48 object-cover rounded-lg mb-3"/>
                                    </c:when>
                                    <c:when test="${fn:startsWith(imgVal,'/uploads/')}">
                                        <img src="${pageContext.request.contextPath}${imgVal}" alt="Appartement" class="w-full h-48 object-cover rounded-lg mb-3"/>
                                    </c:when>
                                    <c:when test="${fn:startsWith(imgVal,'uploads/')}">
                                        <img src="${pageContext.request.contextPath}/${imgVal}" alt="Appartement" class="w-full h-48 object-cover rounded-lg mb-3"/>
                                    </c:when>
                                    <c:when test="${fn:startsWith(imgVal,'/')}">
                                        <img src="${pageContext.request.contextPath}${imgVal}" alt="Appartement" class="w-full h-48 object-cover rounded-lg mb-3"/>
                                    </c:when>
                                    <c:otherwise>
                                        <img src="${pageContext.request.contextPath}/uploads/appartements/${imgVal}" alt="Appartement" class="w-full h-48 object-cover rounded-lg mb-3"/>
                                    </c:otherwise>
                                </c:choose>
                            </c:when>
                            <c:otherwise>
                                <img src="${pageContext.request.contextPath}/images/placeholder-building.svg" alt="Appartement" class="w-full h-48 object-cover rounded-lg mb-3"/>
                            </c:otherwise>
                        </c:choose>

                        <!-- Infos appartement -->
                        <h3 class="text-xl font-semibold mb-1">Appartement ${d.appartement.numero}</h3>
                        <p class="text-gray-500 mb-1"><i class="fas fa-building"></i> ${d.appartement.immeuble.nom}</p>
                        <p class="text-gray-400 text-sm mb-2"><i class="fas fa-calendar-alt"></i> Demandée le: ${d.dateDemande}</p>

                        <!-- Statut -->
                        <span class="px-3 py-1 rounded-full font-semibold
                            <c:choose>
                                <c:when test="${d.statut eq 'EN_ATTENTE'}">bg-yellow-100 text-yellow-700</c:when>
                                <c:when test="${d.statut eq 'ACCEPTEE'}">bg-green-100 text-green-700</c:when>
                                <c:otherwise>bg-red-100 text-red-700</c:otherwise>
                            </c:choose>
                        ">
                            <c:choose>
                                <c:when test="${d.statut eq 'EN_ATTENTE'}">En attente</c:when>
                                <c:when test="${d.statut eq 'ACCEPTEE'}">Acceptée</c:when>
                                <c:otherwise>Refusée</c:otherwise>
                            </c:choose>
                        </span>

                        <!-- Boutons -->
                        <div class="mt-3 flex gap-2">
                            <a href="${pageContext.request.contextPath}/appartements/details?id=${d.appartement.id}" class="bg-blue-600 text-white px-3 py-1 rounded hover:bg-blue-700 transition">Voir détails</a>
                            <c:if test="${d.statut eq 'EN_ATTENTE'}">
                                <form method="post" action="${pageContext.request.contextPath}/locataire/annuler-demande" class="inline">
                                    <input type="hidden" name="demandeId" value="${d.id}" />
                                    <button type="submit" class="bg-red-500 text-white px-3 py-1 rounded hover:bg-red-600 transition">Annuler</button>
                                </form>
                            </c:if>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:otherwise>
    </c:choose>

</div>

<!-- Section procédure / Comment ça marche -->
<section class="bg-blue-50 py-12 mt-12">
    <div class="max-w-5xl mx-auto px-4 grid md:grid-cols-2 gap-8 items-center">
        <div>
            <h2 class="text-2xl font-bold mb-3">Comment ça marche ?</h2>
            <ul class="list-disc list-inside space-y-2 text-gray-700">
                <li>Parcourez les appartements disponibles et envoyez une demande.</li>
                <li>Le gérant valide votre demande sous 48h.</li>
                <li>Vous recevrez une notification par email lorsque la demande est acceptée ou refusée.</li>
                <li>Vous pouvez annuler une demande en attente à tout moment.</li>
            </ul>
        </div>
        <div>
            <img src="${pageContext.request.contextPath}/images/1662507304421.jpeg" alt="Procédure" class="rounded-lg shadow-lg"/>
        </div>
    </div>
</section>

<!-- Section suggestions -->
<section class="max-w-5xl mx-auto px-4 mt-12 mb-12">
    <h2 class="text-2xl font-bold mb-4">Vous pourriez aussi aimer</h2>
    <div class="grid sm:grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
        <!-- Exemple statique, peut être remplacé par données dynamiques -->
        <c:forEach var="s" items="${suggestions}">
            <div class="bg-white rounded-xl shadow-md p-4 hover:shadow-xl transition">
                <c:choose>
                    <c:when test="${not empty s.image}">
                        <c:set var="sImg" value="${s.image}"/>
                        <c:choose>
                            <c:when test="${fn:startsWith(sImg,'http://') or fn:startsWith(sImg,'https://')}">
                                <img src="${sImg}" alt="Appartement" class="w-full h-48 object-cover rounded-lg mb-3"/>
                            </c:when>
                            <c:when test="${fn:startsWith(sImg,'/uploads/')}">
                                <img src="${pageContext.request.contextPath}${sImg}" alt="Appartement" class="w-full h-48 object-cover rounded-lg mb-3"/>
                            </c:when>
                            <c:when test="${fn:startsWith(sImg,'uploads/')}">
                                <img src="${pageContext.request.contextPath}/${sImg}" alt="Appartement" class="w-full h-48 object-cover rounded-lg mb-3"/>
                            </c:when>
                            <c:when test="${fn:startsWith(sImg,'/')}">
                                <img src="${pageContext.request.contextPath}${sImg}" alt="Appartement" class="w-full h-48 object-cover rounded-lg mb-3"/>
                            </c:when>
                            <c:otherwise>
                                <img src="${pageContext.request.contextPath}/uploads/appartements/${sImg}" alt="Appartement" class="w-full h-48 object-cover rounded-lg mb-3"/>
                            </c:otherwise>
                        </c:choose>
                    </c:when>
                    <c:otherwise>
                        <img src="${pageContext.request.contextPath}/images/placeholder-building.svg" alt="Appartement" class="w-full h-48 object-cover rounded-lg mb-3"/>
                    </c:otherwise>
                </c:choose>
                <h3 class="text-xl font-semibold mb-1">Appartement ${s.numero}</h3>
                <p class="text-gray-500 mb-2"><i class="fas fa-building"></i> ${s.immeuble.nom}</p>
                <a href="${pageContext.request.contextPath}/appartements/details?id=${s.id}" class="bg-blue-600 text-white px-3 py-1 rounded hover:bg-blue-700 transition">Voir détails</a>
            </div>
        </c:forEach>
    </div>
</section>


<%@ include file="/WEB-INF/views/includes/footer.jsp" %>
</body>
</html>
