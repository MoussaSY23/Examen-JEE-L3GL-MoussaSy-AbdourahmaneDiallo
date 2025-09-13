<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Détails Immeuble - ${immeuble.nom}</title>
    <%@ include file="/WEB-INF/views/includes/head.jspf" %>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css" integrity="sha256-p4NxAoJBhIIN+hmNHrzRCf9tD/miZyoHS5obTRR9BMY=" crossorigin="" />
</head>
<body class="bg-gray-50 text-gray-800">

<%@ include file="/WEB-INF/views/includes/navbar.jsp" %>

<!-- Breadcrumb -->
<nav class="container mx-auto px-4 py-4 text-sm text-gray-600">
    <ol class="list-reset flex">
        <li><a href="${pageContext.request.contextPath}/" class="text-blue-600 hover:underline">Accueil</a></li>
        <li><span class="mx-2">/</span></li>
        <li><a href="${pageContext.request.contextPath}/offres" class="text-blue-600 hover:underline">Immeubles</a></li>
        <li><span class="mx-2">/</span></li>
        <li class="text-gray-800 font-semibold truncate" style="max-width: 50ch;">${immeuble.nom}</li>
    </ol>
    </nav>

<!-- En-tête avec image de l'immeuble -->
<section class="relative">
    <c:choose>
        <c:when test="${not empty immeuble.image}">
            <c:choose>
                <c:when test="${fn:contains(immeuble.image, '/')}">
                    <img src="${pageContext.request.contextPath}/${immeuble.image}" alt="${immeuble.nom}" class="w-full h-80 object-cover">
                </c:when>
                <c:otherwise>
                    <img src="${pageContext.request.contextPath}/uploads/immeubles/${immeuble.image}" alt="${immeuble.nom}" class="w-full h-80 object-cover">
                </c:otherwise>
            </c:choose>
        </c:when>
        <c:otherwise>
            <img src="${pageContext.request.contextPath}/images/placeholder-building.svg" alt="${immeuble.nom}" class="w-full h-80 object-cover bg-gray-50">
        </c:otherwise>
    </c:choose>
    <div class="absolute inset-0 bg-black/30 flex flex-col justify-center items-center text-white">
        <h1 class="text-4xl font-extrabold mb-1">${immeuble.nom}</h1>
        <p class="text-sm opacity-90">${immeuble.adresse}</p>
    </div>
</section>

<!-- Section principale type "e-commerce" (galerie + résumé sticky) -->
<section class="container mx-auto py-10 px-4">
    <div class="grid lg:grid-cols-3 gap-8">
        <!-- Galerie -->
        <div class="lg:col-span-2">
            <div class="rounded-xl overflow-hidden shadow bg-white">
                <div class="relative">
                    <c:choose>
                        <c:when test="${not empty immeuble.image}">
                            <c:choose>
                                <c:when test="${fn:contains(immeuble.image, '/')}">
                                    <img id="mainGalleryImage" src="${pageContext.request.contextPath}/${immeuble.image}" alt="${immeuble.nom}" class="w-full h-96 object-cover">
                                </c:when>
                                <c:otherwise>
                                    <img id="mainGalleryImage" src="${pageContext.request.contextPath}/uploads/immeubles/${immeuble.image}" alt="${immeuble.nom}" class="w-full h-96 object-cover">
                                </c:otherwise>
                            </c:choose>
                        </c:when>
                        <c:otherwise>
                            <img id="mainGalleryImage" src="${pageContext.request.contextPath}/images/placeholder-building.svg" alt="${immeuble.nom}" class="w-full h-96 object-cover bg-gray-50">
                        </c:otherwise>
                    </c:choose>
                </div>
                <!-- Thumbnails (réutilise la même image en attendant la galerie multi-photos) -->
                <div class="grid grid-cols-4 gap-2 p-3">
                    <c:forEach var="i" begin="1" end="4">
                        <button type="button" class="thumb border rounded overflow-hidden focus:outline-none focus:ring-2 focus:ring-blue-500">
                            <c:choose>
                                <c:when test="${not empty immeuble.image}">
                                    <c:choose>
                                        <c:when test="${fn:contains(immeuble.image, '/')}">
                                            <img src="${pageContext.request.contextPath}/${immeuble.image}" alt="vignette" class="h-20 w-full object-cover">
                                        </c:when>
                                        <c:otherwise>
                                            <img src="${pageContext.request.contextPath}/uploads/immeubles/${immeuble.image}" alt="vignette" class="h-20 w-full object-cover">
                                        </c:otherwise>
                                    </c:choose>
                                </c:when>
                                <c:otherwise>
                                    <img src="${pageContext.request.contextPath}/images/placeholder-building.svg" alt="vignette" class="h-20 w-full object-cover bg-gray-50">
                                </c:otherwise>
                            </c:choose>
                        </button>
                    </c:forEach>
                </div>
            </div>

            <!-- Description détaillée -->
            <div class="mt-6 bg-white rounded-xl shadow p-6">
                <h2 class="text-2xl font-bold mb-3">À propos de l'immeuble</h2>
                <p class="text-gray-700 leading-relaxed">${immeuble.description}</p>
            </div>
        </div>

        <!-- Résumé sticky (CTA) -->
        <aside class="lg:col-span-1">
            <div class="lg:sticky lg:top-6 space-y-4">
                <div class="bg-white rounded-xl shadow p-6">
                    <h3 class="text-xl font-bold mb-1">${immeuble.nom}</h3>
                    <p class="text-gray-600 mb-4"><i class="fa-solid fa-location-dot mr-2"></i>${immeuble.adresse}</p>
                    <div class="flex items-center gap-2 mb-4">
                        <span class="inline-flex items-center px-2 py-1 text-xs font-medium bg-blue-100 text-blue-700 rounded-full">Quartier</span>
                        <span class="inline-flex items-center px-2 py-1 text-xs font-medium bg-green-100 text-green-700 rounded-full">Sécurisé</span>
                    </div>
                    <p class="text-sm text-gray-500 mb-4">${fn:length(immeuble.appartements)} appartements référencés</p>
                    <a href="#liste-appartements" class="block w-full text-center bg-blue-600 text-white py-3 rounded-lg hover:bg-blue-700 transition">Voir les offres</a>
                </div>
                <div class="bg-white rounded-xl shadow p-6">
                    <h4 class="font-semibold mb-2">Besoin d'aide ?</h4>
                    <div class="flex flex-col gap-2">
                        <a href="${pageContext.request.contextPath}/contact" class="text-blue-600 hover:underline"><i class="fa-solid fa-envelope mr-2"></i>Nous contacter</a>
                        <a href="tel:+221771234567" class="text-blue-600 hover:underline"><i class="fa-solid fa-phone mr-2"></i>+221 77 123 45 67</a>
                    </div>
                </div>
            </div>
        </aside>
    </div>
</section>

<!-- Localisation sur carte -->
<section class="container mx-auto pb-10 px-4">
    <h2 class="text-2xl font-bold mb-3">Localisation</h2>
    <div id="map" style="height: 360px; border-radius: 12px; overflow: hidden; box-shadow: 0 6px 20px rgba(0,0,0,0.1);"></div>
    <p class="text-sm text-gray-500 mt-2">Adresse: <span id="immeubleAddress">${immeuble.adresse}</span></p>
    <p id="mapStatus" class="text-sm text-gray-500 mt-1"></p>
</section>

<!-- Liste des appartements (sous la carte) -->
<section id="liste-appartements" class="container mx-auto pb-16 px-4">
    <h2 class="text-2xl font-bold mb-6">Appartements de cet immeuble</h2>

    <c:if test="${not empty immeuble.appartements}">
        <div class="grid sm:grid-cols-2 lg:grid-cols-3 gap-6">
            <c:forEach var="appartement" items="${immeuble.appartements}">
                <div class="bg-white shadow rounded-xl overflow-hidden hover:shadow-xl transition group">
                    <c:choose>
                        <c:when test="${not empty appartement.image}">
                            <c:choose>
                                <c:when test="${fn:contains(appartement.image, '/')}">
                                    <img src="${pageContext.request.contextPath}/${appartement.image}"
                                         alt="Appartement ${empty appartement.numero ? appartement.id : appartement.numero}"
                                         class="h-48 w-full object-cover group-hover:scale-[1.02] duration-300">
                                </c:when>
                                <c:otherwise>
                                    <img src="${pageContext.request.contextPath}/uploads/appartements/${appartement.image}"
                                         alt="Appartement ${empty appartement.numero ? appartement.id : appartement.numero}"
                                         class="h-48 w-full object-cover group-hover:scale-[1.02] duration-300">
                                </c:otherwise>
                            </c:choose>
                        </c:when>
                        <c:otherwise>
                            <img src="${pageContext.request.contextPath}/images/placeholder-building.svg"
                                 alt="Appartement ${empty appartement.numero ? appartement.id : appartement.numero}"
                                 class="h-48 w-full object-cover">
                        </c:otherwise>
                    </c:choose>
                    <div class="p-4">
                        <div class="flex items-center justify-between mb-2">
                            <h3 class="text-lg font-semibold">Appartement <c:out value="${empty appartement.numero ? appartement.id : appartement.numero}"/></h3>
                            <span class="text-xs px-2 py-1 rounded-full ${appartement.statut == 'LIBRE' ? 'bg-green-100 text-green-700' : 'bg-red-100 text-red-700'}">${appartement.statut}</span>
                        </div>
                        <div class="flex items-center gap-4 text-gray-600 text-sm mb-3">
                            <span><i class="fa-solid fa-bed mr-1"></i><c:out value="${appartement.nbChambres}"/> ch.</span>
                            <span><i class="fa-solid fa-ruler-combined mr-1"></i><c:out value="${appartement.superficie}"/> m²</span>
                        </div>
                        <p class="text-gray-800 font-semibold mb-3"><i class="fa-solid fa-money-bill-wave mr-1"></i>${appartement.loyer} FCFA / mois</p>
                        <div class="flex items-center justify-between">
                            <a href="${pageContext.request.contextPath}/appartements/details?id=${appartement.id}"
                               class="inline-flex items-center bg-blue-600 text-white px-4 py-2 rounded hover:bg-blue-700 transition">
                                Voir détails
                            </a>
                            <form method="post" action="${pageContext.request.contextPath}/locataire/demande-location">
                                <input type="hidden" name="appartementId" value="${appartement.id}" />
                                <button type="submit" class="inline-flex items-center bg-green-600 text-white px-4 py-2 rounded hover:bg-green-700 transition">
                                    Demander
                                </button>
                            </form>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </c:if>
    <c:if test="${empty immeuble.appartements}">
        <p class="text-gray-600">Aucun appartement n'est encore associé à cet immeuble.</p>
    </c:if>
</section>

<!-- Footer -->
<%@ include file="/WEB-INF/views/includes/footer.jsp" %>

<script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js" integrity="sha256-20nQCchB9co0qIjJZRGuk2/Z9VM+kNiyxNV1lvTlZBo=" crossorigin=""></script>
<script>
  document.addEventListener('DOMContentLoaded', async function(){
    const addr = document.getElementById('immeubleAddress')?.textContent?.trim();
    const mapStatus = document.getElementById('mapStatus');
    if(!addr){ if(mapStatus) mapStatus.textContent = 'Adresse indisponible'; return; }
    try {
      const url = 'https://nominatim.openstreetmap.org/search?format=json&q=' + encodeURIComponent(addr);
      const resp = await fetch(url, { headers: { 'Accept': 'application/json' } });
      const data = await resp.json();
      if(!Array.isArray(data) || data.length === 0){
        if(mapStatus) mapStatus.textContent = 'Localisation introuvable pour cette adresse.';
        return;
      }
      const { lat, lon, display_name } = data[0];
      const map = L.map('map').setView([parseFloat(lat), parseFloat(lon)], 14);
      L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
        maxZoom: 19,
        attribution: '&copy; OpenStreetMap contributors'
      }).addTo(map);
      L.marker([parseFloat(lat), parseFloat(lon)]).addTo(map)
        .bindPopup(`<strong>${display_name}</strong>`)
        .openPopup();
      if(mapStatus) mapStatus.textContent = 'Localisation estimée via OpenStreetMap.';
    } catch (e){
      if(mapStatus) mapStatus.textContent = 'Erreur lors du chargement de la carte.';
    }
  });
</script>

</body>
</html>
