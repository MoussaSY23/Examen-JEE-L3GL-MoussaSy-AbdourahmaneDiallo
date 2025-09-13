<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Offres disponibles</title>
    <%@ include file="/WEB-INF/views/includes/head.jspf" %>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>
</head>
<body class="bg-gray-50 text-gray-800">

<%@ include file="/WEB-INF/views/includes/navbar.jsp" %>

<main class="container mx-auto py-10 px-4">

    <!-- 🔎 Barre de recherche -->
    <div class="flex flex-col md:flex-row md:items-center md:justify-between gap-4 mb-8">
        <h1 class="text-3xl font-bold">Offres disponibles</h1>
        <form method="get" action="${pageContext.request.contextPath}/offres" class="flex items-center gap-2">
            <input name="q" value="${q}" placeholder="Rechercher (adresse, numéro, surface)"
                   class="border border-gray-300 rounded-lg px-3 py-2 w-72"/>
            <button class="bg-blue-600 text-white px-4 py-2 rounded-lg hover:bg-blue-700 transition">
                Rechercher
            </button>
        </form>
    </div>

    <div class="flex flex-col lg:flex-row gap-8">
        <!-- 🎛️ Sidebar filtres -->
        <aside class="lg:w-1/4 bg-white p-5 rounded-lg shadow h-fit">
            <h3 class="text-lg font-bold mb-3">Filtrer les offres</h3>
            <form method="get" action="${pageContext.request.contextPath}/offres" class="space-y-3">
                <input type="number" name="minLoyer" placeholder="Loyer min (FCFA)"
                       class="border rounded px-3 py-2 w-full">
                <input type="number" name="maxLoyer" placeholder="Loyer max (FCFA)"
                       class="border rounded px-3 py-2 w-full">
                <input type="number" name="minSurface" placeholder="Surface min (m²)"
                       class="border rounded px-3 py-2 w-full">
                <select name="ville" class="border rounded px-3 py-2 w-full">
                    <option value="">Toutes les villes</option>
                    <option value="Dakar">Dakar</option>
                    <option value="Thies">Thiès</option>
                    <option value="Saint-Louis">Saint-Louis</option>
                </select>
                <button class="bg-green-600 text-white w-full py-2 rounded hover:bg-green-700">Appliquer</button>
            </form>
        </aside>

        <!-- 📋 Liste des offres -->
        <section class="flex-1">
            <c:if test="${empty offres}">
                <p class="text-gray-600">Aucune offre disponible pour le moment.</p>
            </c:if>

            <div class="grid sm:grid-cols-2 lg:grid-cols-3 gap-6">
                <c:forEach var="a" items="${offres}">
                    <div class="bg-white rounded-xl shadow hover:shadow-lg overflow-hidden">
                        <c:choose>
                            <c:when test="${not empty a.image}">
                                <c:set var="imgVal" value="${a.image}"/>
                                <c:choose>
                                    <c:when test="${fn:startsWith(imgVal,'http://') or fn:startsWith(imgVal,'https://')}">
                                        <img src="${imgVal}"
                                             alt="Appartement ${a.numero}" class="w-full h-48 object-cover" onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/images/placeholder-building.svg';"/>
                                    </c:when>
                                    <c:when test="${fn:startsWith(imgVal,'/uploads/')}">
                                        <img src="${pageContext.request.contextPath}${imgVal}"
                                             alt="Appartement ${a.numero}" class="w-full h-48 object-cover" onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/images/placeholder-building.svg';"/>
                                    </c:when>
                                    <c:when test="${fn:startsWith(imgVal,'uploads/')}">
                                        <img src="${pageContext.request.contextPath}/${imgVal}"
                                             alt="Appartement ${a.numero}" class="w-full h-48 object-cover" onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/images/placeholder-building.svg';"/>
                                    </c:when>
                                    <c:when test="${fn:startsWith(imgVal,'/')}">
                                        <img src="${pageContext.request.contextPath}${imgVal}"
                                             alt="Appartement ${a.numero}" class="w-full h-48 object-cover"/>
                                    </c:when>
                                    <c:otherwise>
                                        <img src="${pageContext.request.contextPath}/uploads/appartements/${imgVal}"
                                             alt="Appartement ${a.numero}" class="w-full h-48 object-cover" onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/images/placeholder-building.svg';"/>
                                    </c:otherwise>
                                </c:choose>
                            </c:when>
                            <c:otherwise>
                                <img src="${pageContext.request.contextPath}/images/placeholder-building.svg"
                                     alt="Appartement ${a.numero}" class="w-full h-48 object-cover"/>
                            </c:otherwise>
                        </c:choose>
                        <div class="p-5">
                            <h2 class="text-xl font-semibold mb-2">
                                Appartement <c:out value="${empty a.numero ? a.id : a.numero}"/>
                            </h2>
                            <p class="text-gray-600 mb-1">
                                <i class="fas fa-building"></i>
                                <c:out value="${a.immeuble != null ? a.immeuble.nom : 'Immeuble'}"/>
                            </p>
                            <p class="text-gray-600 mb-1">
                                <i class="fas fa-map-marker-alt"></i>
                                <c:out value="${a.immeuble != null ? a.immeuble.adresse : ''}"/>
                            </p>
                            <p class="text-gray-600 mb-4">
                                <i class="fas fa-ruler-combined"></i>
                                <c:out value="${a.superficie}"/> m² —
                                <i class="fas fa-money-bill-wave"></i>
                                <c:out value="${a.loyer}"/> FCFA
                            </p>
                            <div class="flex justify-between items-center">
                                <a href="${pageContext.request.contextPath}/appartements/details?id=${a.id}" class="bg-blue-600 text-white px-4 py-2 rounded-lg hover:bg-blue-700 transition">Voir détails</a>
                                <span class="text-sm ${a.statut == 'LIBRE' ? 'text-green-600' : 'text-red-600'} font-semibold">
                                    <c:out value="${a.statut}"/>
                                </span>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>

            <!-- 📑 Pagination -->
            <div class="flex justify-center mt-10">
                <nav class="inline-flex">
                    <a href="?page=1" class="px-3 py-2 bg-white border">1</a>
                    <a href="?page=2" class="px-3 py-2 bg-white border">2</a>
                    <a href="?page=3" class="px-3 py-2 bg-white border">3</a>
                </nav>
            </div>
        </section>
    </div>

    <!-- 🌟 Offres en vedette -->
    <section class="mt-16">
        <h2 class="text-2xl font-bold mb-6">Offres en vedette</h2>
        <div class="grid sm:grid-cols-2 lg:grid-cols-3 gap-6">
            <div class="bg-white rounded-xl shadow p-5">
                <span class="bg-yellow-400 text-white px-2 py-1 text-xs rounded">Populaire</span>
                <h3 class="mt-3 font-semibold">Appartement F3 à Dakar Plateau</h3>
                <p class="text-gray-600">150 000 FCFA / mois</p>
            </div>
            <div class="bg-white rounded-xl shadow p-5">
                <span class="bg-blue-500 text-white px-2 py-1 text-xs rounded">Nouveau</span>
                <h3 class="mt-3 font-semibold">Studio à Thiès</h3>
                <p class="text-gray-600">70 000 FCFA / mois</p>
            </div>
            <div class="bg-white rounded-xl shadow p-5">
                <span class="bg-green-500 text-white px-2 py-1 text-xs rounded">Recommandé</span>
                <h3 class="mt-3 font-semibold">Appartement luxe à Almadies</h3>
                <p class="text-gray-600">400 000 FCFA / mois</p>
            </div>
        </div>
    </section>

    <!-- 💬 Témoignages -->
    <section class="mt-16 bg-gray-100 py-10 px-6 rounded-lg">
        <h2 class="text-2xl font-bold mb-6 text-center">Avis des locataires</h2>
        <div class="grid md:grid-cols-3 gap-6">
            <div class="bg-white p-5 shadow rounded">
                <p class="text-gray-600">“Appartement très propre et bien situé !”</p>
                <div class="mt-3 flex items-center gap-2">
                    <span class="text-yellow-500">★★★★★</span>
                    <span class="text-sm text-gray-500">— Fatou D.</span>
                </div>
            </div>
            <div class="bg-white p-5 shadow rounded">
                <p class="text-gray-600">“Propriétaire très réactif et quartier calme.”</p>
                <div class="mt-3 flex items-center gap-2">
                    <span class="text-yellow-500">★★★★☆</span>
                    <span class="text-sm text-gray-500">— Mamadou S.</span>
                </div>
            </div>
            <div class="bg-white p-5 shadow rounded">
                <p class="text-gray-600">“Excellent rapport qualité prix, je recommande.”</p>
                <div class="mt-3 flex items-center gap-2">
                    <span class="text-yellow-500">★★★★★</span>
                    <span class="text-sm text-gray-500">— Awa K.</span>
                </div>
            </div>
        </div>
    </section>

    <!-- 🎯 Pourquoi nous choisir -->
    <section class="mt-16 py-12 bg-blue-600 text-white text-center rounded-lg">
        <h2 class="text-3xl font-bold mb-6">Pourquoi louer avec location immobiliere ?</h2>
        <div class="grid md:grid-cols-3 gap-6 max-w-5xl mx-auto">
            <div>
                <i class="fas fa-check-circle text-4xl mb-3"></i>
                <h3 class="text-xl font-semibold">Transparence</h3>
                <p>Pas de frais cachés, tout est clair dès le départ.</p>
            </div>
            <div>
                <i class="fas fa-home text-4xl mb-3"></i>
                <h3 class="text-xl font-semibold">Large choix</h3>
                <p>Des centaines d’appartements disponibles dans tout le pays.</p>
            </div>
            <div>
                <i class="fas fa-headset text-4xl mb-3"></i>
                <h3 class="text-xl font-semibold">Support 24/7</h3>
                <p>Une équipe disponible à tout moment pour vous aider.</p>
            </div>
        </div>
    </section>

</main>


<%@ include file="/WEB-INF/views/includes/footer.jsp" %>
</body>
</html>
