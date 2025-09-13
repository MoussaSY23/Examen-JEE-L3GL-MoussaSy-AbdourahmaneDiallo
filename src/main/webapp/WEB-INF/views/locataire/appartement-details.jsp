<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Détails appartement</title>
    <%@ include file="/WEB-INF/views/includes/head.jspf" %>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css"/>
</head>
<body class="bg-gray-50 text-gray-800">

<%@ include file="/WEB-INF/views/includes/navbar.jsp" %>

<section class="container mx-auto py-10 px-4">
    <div class="grid md:grid-cols-2 gap-8">
        <div>
            <c:choose>
                <c:when test="${not empty appartement.image}">
                    <c:choose>
                        <c:when test="${fn:contains(appartement.image, '/')}">
                            <img src="${pageContext.request.contextPath}/${appartement.image}" alt="Appartement" class="w-full rounded-xl shadow"/>
                        </c:when>
                        <c:otherwise>
                            <img src="${pageContext.request.contextPath}/uploads/appartements/${appartement.image}" alt="Appartement" class="w-full rounded-xl shadow"/>
                        </c:otherwise>
                    </c:choose>
                </c:when>
                <c:otherwise>
                    <img src="${pageContext.request.contextPath}/images/placeholder-building.svg" alt="Appartement" class="w-full rounded-xl shadow"/>
                </c:otherwise>
            </c:choose>
        </div>
        <div>
            <h1 class="text-3xl font-bold mb-2">Appartement <c:out value="${empty appartement.numero ? appartement.id : appartement.numero}"/></h1>
            <p class="text-gray-600 mb-2">Immeuble: <c:out value="${appartement.immeuble != null ? appartement.immeuble.nom : ''}"/></p>
            <p class="text-gray-600 mb-2"><i class="fas fa-ruler-combined"></i> <c:out value="${appartement.superficie}"/> m²</p>
            <p class="text-gray-600 mb-4"><i class="fas fa-money-bill-wave"></i> <c:out value="${appartement.loyer}"/> FCFA / mois</p>
            <p class="mb-4">Statut: <span class="${appartement.statut == 'LIBRE' ? 'text-green-600 font-semibold' : 'text-red-600 font-semibold'}"><c:out value="${appartement.statut}"/></span></p>
            <form method="post" action="${pageContext.request.contextPath}/locataire/demande-location">
                <input type="hidden" name="appartementId" value="${appartement.id}" />
                <button type="submit"
                        class="bg-blue-600 text-white px-5 py-2 rounded-lg hover:bg-blue-700 transition">
                    Envoyer une demande
                </button>
            </form>
        </div>
    </div>
</section>

<section class="container mx-auto pb-12 px-4">
    <h2 class="text-2xl font-bold mb-3">Localisation</h2>
    <div id="map" style="height: 360px; border-radius: 12px; overflow: hidden;" class="shadow"></div>
    <p class="text-sm text-gray-500 mt-2">Adresse: <span id="addr">${appartement.immeuble != null ? appartement.immeuble.adresse : ''}</span></p>
</section>

<script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js"></script>
<script>
  document.addEventListener('DOMContentLoaded', async function(){
    const addrEl = document.getElementById('addr');
    const addr = (addrEl?.textContent || '').trim();
    if(!addr) return;
    try {
      const url = 'https://nominatim.openstreetmap.org/search?format=json&q=' + encodeURIComponent(addr);
      const resp = await fetch(url);
      const data = await resp.json();
      if(!Array.isArray(data) || data.length === 0) return;
      const { lat, lon } = data[0];
      const map = L.map('map').setView([parseFloat(lat), parseFloat(lon)], 14);
      L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', { maxZoom: 19 }).addTo(map);
      L.marker([parseFloat(lat), parseFloat(lon)]).addTo(map);
    } catch(e) { /* noop */ }
  });
</script>

<%@ include file="/WEB-INF/views/includes/footer.jsp" %>
</body>
</html>
