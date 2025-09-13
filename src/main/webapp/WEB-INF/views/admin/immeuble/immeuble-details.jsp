<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Détails Immeuble - ${immeuble.nom}</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <%@ include file="/WEB-INF/views/includes/head.jspf" %>
    <!-- Leaflet Map CSS -->
    <link rel="stylesheet" href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css" integrity="sha256-p4NxAoJBhIIN+hmNHrzRCf9tD/miZyoHS5obTRR9BMY=" crossorigin="" />
</head>
<body class="bg-gray-50 text-gray-800">

<c:if test="${sessionScope.user.role != 'GERANT'}">
    <%@ include file="/WEB-INF/views/includes/navbar.jsp" %>
</c:if>
<c:if test="${sessionScope.user.role == 'GERANT'}">
    <%@ include file="/WEB-INF/views/includes/sidebar.jsp" %>
</c:if>

<!-- Wrapper: ajoute un padding à gauche quand la sidebar (à gauche) est présente -->
<c:choose>
    <c:when test="${sessionScope.user.role == 'GERANT'}">
        <div class="min-h-screen pl-64">
    </c:when>
    <c:otherwise>
        <div class="min-h-screen">
    </c:otherwise>
</c:choose>

<!-- Hero Image + Infos -->
<section class="relative">
    <c:choose>
        <c:when test="${not empty immeuble.image}">
            <c:choose>
                <c:when test="${fn:contains(immeuble.image, '/')}">
                    <img src="${pageContext.request.contextPath}/${immeuble.image}" alt="${immeuble.nom}" class="w-full h-96 object-cover">
                </c:when>
                <c:otherwise>
                    <img src="${pageContext.request.contextPath}/uploads/immeubles/${immeuble.image}" alt="${immeuble.nom}" class="w-full h-96 object-cover">
                </c:otherwise>
            </c:choose>
        </c:when>
        <c:otherwise>
            <img src="${pageContext.request.contextPath}/images/placeholder-building.svg" alt="${immeuble.nom}" class="w-full h-96 object-cover">
        </c:otherwise>
    </c:choose>
    <div class="absolute inset-0 bg-black bg-opacity-30 flex flex-col justify-center items-center text-white">
        <h2 class="text-4xl font-extrabold mb-2">${immeuble.nom}</h2>
        <p class="text-lg">${immeuble.adresse}</p>
    </div>
</section>

<!-- Breadcrumb + Barre d'actions + Statistiques -->
<section class="container mx-auto px-4 py-6">
    <div class="flex flex-col md:flex-row md:items-center md:justify-between gap-4">
        <!-- Breadcrumb -->
        <nav class="text-sm text-gray-600">
            <ol class="list-reset flex flex-wrap items-center gap-2">
                <li><a href="${pageContext.request.contextPath}/admin" class="text-blue-600 hover:underline">Dashboard</a></li>
                <li>/</li>
                <li><a href="${pageContext.request.contextPath}/admin/immeubles" class="text-blue-600 hover:underline">Immeubles</a></li>
                <li>/</li>
                <li class="text-gray-800 font-semibold truncate" style="max-width: 40ch;">${immeuble.nom}</li>
            </ol>
        </nav>

        <!-- Actions -->
        <div class="flex flex-wrap gap-2">
            <a href="${pageContext.request.contextPath}/admin/immeubles?action=edit&id=${immeuble.id}"
               class="inline-flex items-center px-4 py-2 bg-blue-600 text-white rounded hover:bg-blue-700 transition"><i class="fa-solid fa-pen mr-2"></i>Éditer</a>
            <a href="${pageContext.request.contextPath}/admin/appartements?action=new&immeubleId=${immeuble.id}"
               class="inline-flex items-center px-4 py-2 bg-green-600 text-white rounded hover:bg-green-700 transition"><i class="fa-solid fa-plus mr-2"></i>Ajouter un appartement</a>
            <a href="${pageContext.request.contextPath}/admin/immeubles?action=delete&id=${immeuble.id}"
               onclick="return confirm('Confirmer la suppression de cet immeuble ?');"
               class="inline-flex items-center px-4 py-2 bg-red-600 text-white rounded hover:bg-red-700 transition"><i class="fa-solid fa-trash mr-2"></i>Supprimer</a>
        </div>
    </div>

    <!-- Chips de stats -->
    <c:set var="totalApps" value="${fn:length(immeuble.appartements)}"/>
    <c:set var="libres" value="0"/>
    <c:forEach var="a" items="${immeuble.appartements}">
        <c:if test="${a.statut == 'LIBRE'}">
            <c:set var="libres" value="${libres + 1}"/>
        </c:if>
    </c:forEach>
    <c:set var="loues" value="${totalApps - libres}"/>
    <div class="grid grid-cols-1 sm:grid-cols-3 gap-4 mt-4">
        <div class="bg-white rounded-xl shadow p-4">
            <p class="text-gray-500 text-sm">Appartements</p>
            <p class="text-2xl font-bold">${totalApps}</p>
        </div>
        <div class="bg-white rounded-xl shadow p-4">
            <p class="text-gray-500 text-sm">Libres</p>
            <p class="text-2xl font-bold text-green-600">${libres}</p>
        </div>
        <div class="bg-white rounded-xl shadow p-4">
            <p class="text-gray-500 text-sm">Loués</p>
            <p class="text-2xl font-bold text-red-600">${loues}</p>
        </div>
    </div>
</section>
<!-- Description et détails -->
<section class="container mx-auto py-16">
    <div class="grid md:grid-cols-2 gap-10">
        <div>
            <h3 class="text-3xl font-bold mb-4">Description</h3>
            <p class="text-gray-700 mb-6">${immeuble.description}</p>
            <a href="#" class="bg-blue-600 text-white px-6 py-3 rounded-lg hover:bg-blue-700 transition">Réserver un appartement</a>
        </div>
        <div>
            <c:choose>
                <c:when test="${not empty immeuble.image}">
                    <c:choose>
                        <c:when test="${fn:contains(immeuble.image, '/')}">
                            <img src="${pageContext.request.contextPath}/${immeuble.image}" alt="${immeuble.nom}" class="rounded-xl shadow-lg">
                        </c:when>
                        <c:otherwise>
                            <img src="${pageContext.request.contextPath}/uploads/immeubles/${immeuble.image}" alt="${immeuble.nom}" class="rounded-xl shadow-lg">
                        </c:otherwise>
                    </c:choose>
                </c:when>
                <c:otherwise>
                    <img src="${pageContext.request.contextPath}/images/placeholder-building.svg" alt="${immeuble.nom}" class="rounded-xl shadow-lg">
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</section>

<!-- Localisation sur carte -->
<section class="container mx-auto pb-16">
    <h3 class="text-2xl font-bold mb-4">Localisation</h3>
    <div id="map" style="height: 360px; border-radius: 12px; overflow: hidden; box-shadow: 0 6px 20px rgba(0,0,0,0.1);"></div>
    <p class="text-sm text-gray-500 mt-2">Adresse: <span id="immeubleAddress">${immeuble.adresse}</span></p>
    <p id="mapStatus" class="text-sm text-gray-500 mt-1"></p>
    <!-- Leaflet JS -->
    <script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js" integrity="sha256-20nQCchB9co0qIjJZRGuk2/Z9VM+kNiyxNV1lvTlZBo=" crossorigin=""></script>
    <script>
      document.addEventListener('DOMContentLoaded', async function(){
        const addr = document.getElementById('immeubleAddress')?.textContent?.trim();
        const mapStatus = document.getElementById('mapStatus');
        if(!addr){ mapStatus.textContent = "Adresse indisponible"; return; }
        try {
          // Geocode with Nominatim (OSM)
          const url = 'https://nominatim.openstreetmap.org/search?format=json&q=' + encodeURIComponent(addr);
          const resp = await fetch(url, { headers: { 'Accept': 'application/json' } });
          const data = await resp.json();
          if(!Array.isArray(data) || data.length === 0){
            mapStatus.textContent = "Localisation introuvable pour cette adresse.";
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
          mapStatus.textContent = "Localisation estimée via OpenStreetMap.";
        } catch (e){
          mapStatus.textContent = "Erreur lors du chargement de la carte.";
        }
      });
    </script>
</section>

<!-- Filtres & Galerie des appartements -->
<section class="container mx-auto py-16 bg-gray-100">
    <div class="max-w-6xl mx-auto px-4">
        <!-- Barre de filtres (UI) -->
        <form action="${pageContext.request.contextPath}/admin/immeubles" method="get" class="mb-6 bg-white rounded-xl shadow p-4">
            <input type="hidden" name="action" value="details"/>
            <input type="hidden" name="id" value="${immeuble.id}"/>
            <div class="grid md:grid-cols-5 gap-3">
                <div>
                    <label class="block text-sm text-gray-600 mb-1">Statut</label>
                    <select name="statut" class="w-full border rounded px-3 py-2">
                        <option value="">Tous</option>
                        <option value="LIBRE">Libre</option>
                        <option value="LOUE">Loué</option>
                    </select>
                </div>
                <div>
                    <label class="block text-sm text-gray-600 mb-1">Budget max (FCFA)</label>
                    <input type="number" name="maxLoyer" class="w-full border rounded px-3 py-2" placeholder="ex: 250000"/>
                </div>
                <div>
                    <label class="block text-sm text-gray-600 mb-1">Chambres min</label>
                    <input type="number" name="minChambres" class="w-full border rounded px-3 py-2" placeholder="ex: 2"/>
                </div>
                <div>
                    <label class="block text-sm text-gray-600 mb-1">Surface min (m²)</label>
                    <input type="number" name="minSurface" class="w-full border rounded px-3 py-2" placeholder="ex: 60"/>
                </div>
                <div>
                    <label class="block text-sm text-gray-600 mb-1">Trier par</label>
                    <select name="sort" class="w-full border rounded px-3 py-2">
                        <option value="recent">Récents</option>
                        <option value="prix_asc">Prix croissant</option>
                        <option value="prix_desc">Prix décroissant</option>
                        <option value="surface_desc">Surface</option>
                    </select>
                </div>
            </div>
            <div class="mt-3 flex gap-2">
                <button type="submit" class="px-4 py-2 bg-blue-600 text-white rounded hover:bg-blue-700">Filtrer</button>
                <a href="${pageContext.request.contextPath}/admin/immeubles?action=details&id=${immeuble.id}"
                   class="px-4 py-2 border rounded">Réinitialiser</a>
            </div>
        </form>
    </div>

    <h3 class="text-3xl font-bold mb-8 text-center">Appartements</h3>
    <c:if test="${not empty immeuble.appartements}">
    <div class="grid md:grid-cols-3 gap-8 max-w-6xl mx-auto px-4">
        <c:forEach var="appartement" items="${immeuble.appartements}">
            <div class="bg-white shadow rounded-2xl overflow-hidden hover:shadow-xl transition">
                <c:choose>
                    <c:when test="${not empty appartement.image}">
                        <c:choose>
                            <c:when test="${fn:contains(appartement.image, '/')}">
                                <img src="${pageContext.request.contextPath}/${appartement.image}"
                                     alt="${not empty appartement.numero ? 'Appartement N° ' : 'Appartement #'}${not empty appartement.numero ? appartement.numero : appartement.id}"
                                     class="h-48 w-full object-cover">
                            </c:when>
                            <c:otherwise>
                                <img src="${pageContext.request.contextPath}/uploads/appartements/${appartement.image}"
                                     alt="${not empty appartement.numero ? 'Appartement N° ' : 'Appartement #'}${not empty appartement.numero ? appartement.numero : appartement.id}"
                                     class="h-48 w-full object-cover">
                            </c:otherwise>
                        </c:choose>
                    </c:when>
                    <c:otherwise>
                        <img src="${pageContext.request.contextPath}/images/placeholder-building.svg"
                             alt="${not empty appartement.numero ? 'Appartement N° ' : 'Appartement #'}${not empty appartement.numero ? appartement.numero : appartement.id}"
                             class="h-48 w-full object-cover">
                    </c:otherwise>
                </c:choose>
                <div class="p-4">
                    <div class="flex items-center justify-between mb-2">
                        <h4 class="text-lg font-semibold">
                            Appartement
                            <c:choose>
                                <c:when test="${not empty appartement.numero}">N° ${appartement.numero}</c:when>
                                <c:otherwise>#${appartement.id}</c:otherwise>
                            </c:choose>
                        </h4>
                        <span class="text-xs px-2 py-1 rounded-full ${appartement.statut == 'LIBRE' ? 'bg-green-100 text-green-700' : 'bg-red-100 text-red-700'}">${appartement.statut}</span>
                    </div>
                    <div class="flex items-center gap-4 text-gray-600 text-sm mb-3">
                        <span><i class="fa-solid fa-bed mr-1"></i>${appartement.nbChambres} ch.</span>
                        <span><i class="fa-solid fa-ruler-combined mr-1"></i>${not empty appartement.superficie ? appartement.superficie : appartement.surface} m²</span>
                        <span><i class="fa-solid fa-money-bill-wave mr-1"></i>${appartement.loyer} FCFA</span>
                    </div>
                    <div class="flex flex-wrap gap-2">
                        <a href="${pageContext.request.contextPath}/admin/appartements?action=details&id=${appartement.id}"
                           class="px-3 py-2 bg-blue-600 text-white rounded hover:bg-blue-700 text-sm">Voir</a>
                        <a href="${pageContext.request.contextPath}/admin/appartements?action=edit&id=${appartement.id}"
                           class="px-3 py-2 border rounded hover:bg-gray-50 text-sm">Modifier</a>
                        <a href="${pageContext.request.contextPath}/admin/appartements?action=delete&id=${appartement.id}"
                           onclick="return confirm('Supprimer cet appartement ?');"
                           class="px-3 py-2 border border-red-300 text-red-700 rounded hover:bg-red-50 text-sm">Supprimer</a>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>
    </c:if>
    <c:if test="${empty immeuble.appartements}">
        <p class="text-center text-gray-600">Aucun appartement associé pour le moment.</p>
    </c:if>
</section>

<!-- Section CTA -->
<section class="bg-indigo-600 text-white py-16 text-center">
    <h3 class="text-3xl font-bold mb-4">Prêt à trouver votre appartement ?</h3>
    <p class="mb-6">Contactez-nous dès aujourd’hui et découvrez nos offres exclusives.</p>
    <a href="#" class="bg-white text-indigo-600 px-6 py-3 rounded-lg font-semibold hover:bg-gray-200 transition">Nous Contacter</a>
</section>

<!-- Footer -->
<footer class="bg-gray-900 text-gray-300 py-10 mt-16">
    <div class="container mx-auto grid md:grid-cols-3 gap-8">
        <div>
            <h5 class="text-xl font-bold mb-4">M LO Makhmadane</h5>
            <p>Gestion moderne des immeubles et appartements à Dakar.</p>
        </div>
        <div>
            <h5 class="text-xl font-bold mb-4">Liens utiles</h5>
            <ul class="space-y-2">
                <li><a href="#" class="hover:text-white transition">Accueil</a></li>
                <li><a href="#" class="hover:text-white transition">Immeubles</a></li>
                <li><a href="#" class="hover:text-white transition">Contact</a></li>
            </ul>
        </div>
        <div>
            <h5 class="text-xl font-bold mb-4">Contact</h5>
            <p>Email : contact@mlomakhmadane.sn</p>
            <p>Tél : +221 77 123 45 67</p>
        </div>
    </div>
    <div class="text-center mt-8 text-gray-500">
        © 2025 M LO Makhmadane - Tous droits réservés
    </div>
</footer>

<!-- Fermeture du wrapper -->
</div>

</body>
</html>
