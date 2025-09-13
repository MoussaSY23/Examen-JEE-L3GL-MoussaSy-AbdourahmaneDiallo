<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="fr">
<head>
  <meta charset="UTF-8">
  <title>Mes paiements - M LO Makhmadane</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>
</head>
<body class="bg-gray-100 font-sans">

<%@ include file="/WEB-INF/views/includes/navbar.jsp" %>

<section class="max-w-6xl mx-auto mt-12 px-4">
  <h1 class="text-3xl font-bold mb-6 text-gray-800">Mes paiements</h1>

  <c:choose>
    <c:when test="${empty locations}">
      <p class="text-center text-gray-600 py-10">Vous n’avez aucun contrat actif pour le moment.</p>
    </c:when>
    <c:otherwise>
      <div class="grid sm:grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
        <c:forEach var="loc" items="${locations}">
          <div class="bg-white rounded-xl shadow-md p-4 hover:shadow-xl transition flex flex-col">
            <!-- Image appartement -->
            <c:choose>
              <c:when test="${not empty loc.appartement.image}">
                <c:set var="imgVal" value="${loc.appartement.image}"/>
                <c:choose>
                  <c:when test="${fn:startsWith(imgVal,'http://') or fn:startsWith(imgVal,'https://')}">
                    <img src="${imgVal}" alt="Appartement" class="w-full h-32 object-cover rounded mb-2">
                  </c:when>
                  <c:when test="${fn:startsWith(imgVal,'/uploads/')}">
                    <img src="${pageContext.request.contextPath}${imgVal}" alt="Appartement" class="w-full h-32 object-cover rounded mb-2">
                  </c:when>
                  <c:when test="${fn:startsWith(imgVal,'uploads/')}">
                    <img src="${pageContext.request.contextPath}/${imgVal}" alt="Appartement" class="w-full h-32 object-cover rounded mb-2">
                  </c:when>
                  <c:when test="${fn:startsWith(imgVal,'/')}">
                    <img src="${pageContext.request.contextPath}${imgVal}" alt="Appartement" class="w-full h-32 object-cover rounded mb-2">
                  </c:when>
                  <c:otherwise>
                    <img src="${pageContext.request.contextPath}/uploads/appartements/${imgVal}" alt="Appartement" class="w-full h-32 object-cover rounded mb-2">
                  </c:otherwise>
                </c:choose>
              </c:when>
              <c:otherwise>
                <img src="https://via.placeholder.com/640x128?text=Appartement" alt="Appartement" class="w-full h-32 object-cover rounded mb-2">
              </c:otherwise>
            </c:choose>

            <!-- Titre & adresse -->
            <h3 class="text-xl font-semibold mb-1">Appartement ${loc.appartement.numero}</h3>
            <p class="text-gray-500 text-sm mb-1"><i class="fa-solid fa-building"></i> ${loc.appartement.immeuble.nom}</p>
            <p class="text-gray-500 text-sm mb-2"><i class="fa-solid fa-location-dot"></i> ${loc.appartement.immeuble.adresse}</p>
            <p class="text-gray-400 text-sm mb-2"><i class="fa-solid fa-calendar-days"></i> Du ${loc.dateDebut} au ${loc.dateFin}</p>

            <!-- Statut -->
            <span class="px-2 py-1 rounded-full font-semibold mb-2
                  ${loc.statut eq 'EN_COURS' ? 'bg-yellow-100 text-yellow-700' : (loc.statut eq 'TERMINEE' ? 'bg-green-100 text-green-700' : 'bg-red-100 text-red-700')}">
                ${loc.statut eq 'EN_COURS' ? 'En cours' : (loc.statut eq 'TERMINEE' ? 'Terminée' : 'Annulée')}
            </span>

            <!-- Montant & solde -->
            <div class="flex justify-between mb-2">
              <span>Montant total :</span>
              <span class="font-semibold text-green-600">${loc.montantTotal} FCFA</span>
            </div>
            <div class="flex justify-between mb-2">
              <span>Solde restant :</span>
              <span class="font-semibold text-red-600">${loc.soldeRestant} FCFA</span>
            </div>

            <!-- Barre de progression -->
            <div class="w-full bg-gray-200 h-2 rounded-full mb-4">
              <div class="bg-green-500 h-2 rounded-full"
                   style="width:${(loc.montantTotal - loc.soldeRestant) / loc.montantTotal * 100}%"></div>
            </div>

            <!-- Bouton Payer maintenant -->
            <c:if test="${loc.soldeRestant > 0}">
              <a href="${pageContext.request.contextPath}/locataire/payer?locationId=${loc.id}"
                 class="w-full text-center bg-blue-600 text-white px-4 py-2 rounded-lg hover:bg-blue-700 transition font-semibold mb-4">
                Payer maintenant
              </a>
            </c:if>

            <!-- Historique des paiements collapsible -->
            <details class="bg-gray-50 rounded p-3">
              <summary class="cursor-pointer font-medium text-gray-700">Historique des paiements (${loc.paiements.size()})</summary>
              <ul class="mt-2 text-gray-700 text-sm">
                <c:forEach var="paiement" items="${loc.paiements}">
                  <li class="flex justify-between py-1 border-b border-gray-200">
                    <span>${paiement.datePaiement}</span>
                    <span class="text-green-600 font-semibold">${paiement.montant} FCFA</span>
                    <span>
                      <c:choose>
                        <c:when test="${paiement.modePaiement == 'ESPECES'}">💵 Espèces</c:when>
                        <c:when test="${paiement.modePaiement == 'VIREMENT'}">🏦 Virement</c:when>
                        <c:otherwise>💳 Carte</c:otherwise>
                      </c:choose>
                    </span>
                  </li>
                </c:forEach>
              </ul>
            </details>
          </div>
        </c:forEach>
      </div>
    </c:otherwise>
  </c:choose>
</section>

</body>
</html>
