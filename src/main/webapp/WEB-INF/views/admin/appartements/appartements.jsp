<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Nos Appartements</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 text-gray-800 font-sans">

<c:choose>
<c:when test="${sessionScope.user.role == 'GERANT'}">
<%@ include file="/WEB-INF/views/includes/sidebar.jsp" %>
<div class="flex-1 ml-64 min-h-screen">
    </c:when>
    <c:otherwise>
        <%@ include file="/WEB-INF/views/includes/navbar.jsp" %>
    <div class="flex-1 min-h-screen">
        </c:otherwise>
        </c:choose>

        <!-- Conteneur principal -->
        <div class="max-w-7xl mx-auto px-4 md:px-6 py-10">

            <!-- Header -->
            <div class="text-center mb-12">
                <h1 class="text-4xl font-bold text-blue-600 mb-3">Découvrez nos Appartements</h1>
                <p class="text-gray-700 text-lg">Les meilleurs appartements à louer dans nos immeubles, confortables et modernes.</p>
            </div>

            <!-- KPIs (GERANT seulement) -->
            <c:if test="${sessionScope.user.role == 'GERANT'}">
                <div class="grid grid-cols-1 md:grid-cols-4 gap-6 mb-10">
                    <div class="bg-white p-5 rounded-xl shadow text-center">
                        <p class="text-gray-500 font-semibold">Total gérés</p>
                        <p class="text-3xl font-bold text-blue-600">
                            <c:choose>
                                <c:when test="${not empty nbAppartementsGerant}">${nbAppartementsGerant}</c:when>
                                <c:otherwise>N/A</c:otherwise>
                            </c:choose>
                        </p>
                    </div>
                    <div class="bg-white p-5 rounded-xl shadow text-center">
                        <p class="text-gray-500 font-semibold">Taux d'occupation</p>
                        <p class="text-3xl font-bold text-green-600">
                            <c:choose>
                                <c:when test="${not empty tauxOccupation}">${tauxOccupation}%</c:when>
                                <c:otherwise>N/A</c:otherwise>
                            </c:choose>
                        </p>
                    </div>
                    <div class="bg-white p-5 rounded-xl shadow text-center">
                        <p class="text-gray-500 font-semibold">Vacants</p>
                        <p class="text-3xl font-bold text-amber-600">
                            <c:choose>
                                <c:when test="${not empty nbVacants}">${nbVacants}</c:when>
                                <c:otherwise>N/A</c:otherwise>
                            </c:choose>
                        </p>
                    </div>
                    <div class="bg-white p-5 rounded-xl shadow text-center">
                        <p class="text-gray-500 font-semibold">Revenu estimé</p>
                        <p class="text-3xl font-bold text-purple-600">
                            <c:choose>
                                <c:when test="${not empty revenuEstime}">${revenuEstime} FCFA</c:when>
                                <c:otherwise>N/A</c:otherwise>
                            </c:choose>
                        </p>
                    </div>
                </div>
            </c:if>

            <!-- Recherche et filtres -->
            <div class="flex flex-col md:flex-row justify-between items-center mb-8 space-y-4 md:space-y-0">
                <div class="flex flex-grow items-center gap-3 w-full">
                    <input type="text" placeholder="Rechercher par numéro, immeuble, statut..."
                           class="flex-grow border border-gray-300 rounded-lg px-4 py-2 focus:ring-2 focus:ring-blue-400 focus:outline-none">
                    <c:if test="${sessionScope.user.role == 'GERANT'}">
                        <select class="border border-gray-300 rounded-lg px-3 py-2">
                            <option value="">Mes immeubles</option>
                            <c:forEach var="im" items="${mesImmeubles}">
                                <option value="${im.id}">${im.nom}</option>
                            </c:forEach>
                        </select>
                        <select class="border border-gray-300 rounded-lg px-3 py-2">
                            <option value="">Statut</option>
                            <option>LIBRE</option>
                            <option>LOUE</option>
                        </select>
                    </c:if>
                </div>
                <c:choose>
                    <c:when test="${sessionScope.user.role == 'GERANT'}">
                        <a href="${pageContext.request.contextPath}/gerant/appartements?action=new"
                           class="bg-blue-600 text-white px-6 py-2 rounded-lg hover:bg-blue-700 transition font-semibold">
                            Ajouter un Appartement
                        </a>
                    </c:when>
                    <c:otherwise>
                        <a href="${pageContext.request.contextPath}/admin/appartements?action=new"
                           class="bg-blue-600 text-white px-6 py-2 rounded-lg hover:bg-blue-700 transition font-semibold">
                            Ajouter un Appartement
                        </a>
                    </c:otherwise>
                </c:choose>
            </div>

            <!-- Liste Appartements -->
            <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-6 mb-12">
                <c:forEach var="appartement" items="${appartements}">
                    <div class="bg-white rounded-xl shadow-lg overflow-hidden hover:shadow-2xl transition flex flex-col">
                        <!-- Image Appartement -->
                        <c:choose>
                            <c:when test="${not empty appartement.image}">
                                <c:set var="imgVal" value="${appartement.image}" />
                                <c:choose>
                                    <c:when test="${fn:startsWith(imgVal,'http://') or fn:startsWith(imgVal,'https://')}">
                                        <img src="${imgVal}" alt="Appartement" class="w-full h-48 object-cover">
                                    </c:when>
                                    <c:otherwise>
                                        <img src="${pageContext.request.contextPath}/uploads/appartements/${imgVal}" alt="Appartement"
                                             class="w-full h-48 object-cover">
                                    </c:otherwise>
                                </c:choose>
                            </c:when>
                            <c:otherwise>
                                <img src="${pageContext.request.contextPath}/images/placeholder-building.svg" alt="Appartement"
                                     class="w-full h-48 object-cover">
                            </c:otherwise>
                        </c:choose>

                        <!-- Infos Appartement -->
                        <div class="p-4 flex flex-col flex-grow">
                            <h3 class="text-xl font-semibold mb-1 text-blue-600">${appartement.numero}</h3>
                            <p class="text-gray-600 mb-1">Immeuble: ${appartement.immeuble.nom}</p>
                            <p class="text-gray-600 mb-1">Superficie: ${appartement.superficie} m²</p>
                            <p class="text-gray-600 mb-2">Chambres: ${appartement.nbChambres}</p>
                            <p class="text-lg font-bold text-green-600 mb-2">${appartement.loyer} FCFA</p>
                            <span class="inline-block px-3 py-1 rounded-full text-sm font-semibold
                                 ${appartement.statut == 'LIBRE' ? 'bg-green-200 text-green-800' : 'bg-red-200 text-red-800'}">
                                    ${appartement.statut}
                            </span>
                            <div class="mt-auto flex justify-between items-center pt-3">
                                <a href="${pageContext.request.contextPath}/admin/appartements?action=details&id=${appartement.id}"
                                   class="text-blue-600 font-semibold hover:underline">Détails</a>
                                <a href="${pageContext.request.contextPath}/admin/appartements?action=edit&id=${appartement.id}"
                                   class="text-yellow-600 font-semibold hover:underline">Modifier</a>
                                <c:if test="${sessionScope.user.role == 'LOCATAIRE'}">
                                    <div class="flex gap-2">
                                        <a href="${pageContext.request.contextPath}/gerant/demandes?appartementId=${appartement.id}"
                                           class="text-indigo-600 hover:underline">Demandes</a>
                                        <a href="${pageContext.request.contextPath}/gerant/paiements?appartementId=${appartement.id}"
                                           class="text-green-600 hover:underline">Paiement</a>
                                    </div>
                                </c:if>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>

            <!-- Sections textes et images -->
            <div class="grid md:grid-cols-2 gap-8 items-center mb-12">
                <div>
                    <h2 class="text-3xl font-bold mb-4 text-blue-600">Confort et modernité</h2>
                    <p class="text-gray-700 mb-4">Nos appartements sont équipés pour vous offrir un confort optimal et un cadre moderne. Chaque logement est pensé pour votre bien-être.</p>
                    <a href="#" class="bg-blue-600 text-white px-6 py-2 rounded-lg hover:bg-blue-700 transition font-semibold">En savoir plus</a>
                </div>
                <div>
                    <img src="${pageContext.request.contextPath}/images/1654784579490.jpeg" alt="Confort" class="rounded-xl shadow-lg">
                </div>
            </div>

            <div class="grid md:grid-cols-2 gap-8 items-center mb-12">
                <div class="order-last md:order-first">
                    <img src="${pageContext.request.contextPath}/images/facade-vue-mer.jpg" alt="Services" class="rounded-xl shadow-lg">
                </div>
                <div>
                    <h2 class="text-3xl font-bold mb-4 text-blue-600">Nos services</h2>
                    <p class="text-gray-700 mb-4">Service client disponible, suivi des locations, assistance et conseils personnalisés pour chaque appartement. Votre satisfaction est notre priorité.</p>
                    <a href="#" class="bg-blue-600 text-white px-6 py-2 rounded-lg hover:bg-blue-700 transition font-semibold">Découvrir nos services</a>
                </div>
            </div>

            <!-- Suggestions -->
            <div class="mb-12">
                <h2 class="text-3xl font-bold mb-6 text-center text-blue-600">Suggestions pour vous</h2>
                <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-6">
                    <c:forEach var="app" items="${suggestions}">
                        <div class="bg-white rounded-xl shadow-lg overflow-hidden hover:shadow-2xl transition flex flex-col">
                            <c:choose>
                                <c:when test="${not empty app.image}">
                                    <c:set var="suggImg" value="${app.image}" />
                                    <img src="${pageContext.request.contextPath}/uploads/appartements/${suggImg}" alt="Appartement"
                                         class="w-full h-48 object-cover">
                                </c:when>
                                <c:otherwise>
                                    <img src="${pageContext.request.contextPath}/images/placeholder-building.svg" alt="Appartement"
                                         class="w-full h-48 object-cover">
                                </c:otherwise>
                            </c:choose>
                            <div class="p-4 flex flex-col flex-grow">
                                <h3 class="text-xl font-semibold mb-1 text-blue-600">${app.numero}</h3>
                                <p class="text-gray-600 mb-1">Immeuble: ${app.immeuble.nom}</p>
                                <p class="text-gray-600 mb-1">Superficie: ${app.superficie} m²</p>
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

        </div>

    </div>
</body>
</html>
