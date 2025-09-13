<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page session="true" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Gestion des paiements</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        /* Pour que le contenu principal ne soit jamais caché par le sidebar */
        main {
            margin-left: 16rem; /* largeur du sidebar */
        }
        @media (max-width: 768px) {
            main {
                margin-left: 0;
            }
        }
    </style>
</head>
<body class="bg-gray-100 font-sans flex">

<!-- SIDEBAR -->
<%@ include file="/WEB-INF/views/includes/sidebar.jsp" %>

<!-- CONTENU PRINCIPAL -->
<main class="flex-1 min-h-screen p-6">

    <!-- KPIs Parc Immobilier (Gérant) -->
    <section class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-4 gap-6 mb-8">
        <div class="bg-white rounded-xl shadow p-6 text-center">
            <p class="text-gray-500">Immeubles</p>
            <p class="text-2xl font-bold text-blue-600"><c:out value="${nbImmeubles}"/></p>
        </div>
        <div class="bg-white rounded-xl shadow p-6 text-center">
            <p class="text-gray-500">Appartements</p>
            <p class="text-2xl font-bold text-indigo-600"><c:out value="${nbAppartements}"/></p>
        </div>
        <div class="bg-white rounded-xl shadow p-6 text-center">
            <p class="text-gray-500">Loués</p>
            <p class="text-2xl font-bold text-green-600"><c:out value="${nbLoues}"/></p>
        </div>
        <div class="bg-white rounded-xl shadow p-6 text-center">
            <p class="text-gray-500">Libres</p>
            <p class="text-2xl font-bold text-red-600"><c:out value="${nbLibres}"/></p>
        </div>
    </section>

    <!-- Résumé financier -->
    <section class="grid grid-cols-1 md:grid-cols-3 gap-6 mb-8">
        <div class="bg-white rounded-xl shadow p-6 text-center">
            <p class="text-gray-500">Total payé</p>
            <p class="text-2xl font-bold text-green-600"><c:out value="${totalPaye}" /> FCFA</p>
        </div>
        <div class="bg-white rounded-xl shadow p-6 text-center">
            <p class="text-gray-500">Loyer attendu</p>
            <p class="text-2xl font-bold text-indigo-600"><c:out value="${loyerAttendu}" /> FCFA</p>
        </div>
        <div class="bg-white rounded-xl shadow p-6 text-center">
            <p class="text-gray-500">Solde restant</p>
            <p class="text-2xl font-bold text-red-600"><c:out value="${soldeRestant}" /> FCFA</p>
        </div>
    </section>

    <!-- Top locataires -->
    <section class="bg-white rounded-xl shadow p-6 mb-8">
        <h2 class="text-xl font-bold mb-4">Top locataires</h2>
        <c:choose>
            <c:when test="${empty topLocataires}">
                <div class="text-gray-500">Aucun paiement enregistré.</div>
            </c:when>
            <c:otherwise>
                <ul class="divide-y">
                    <c:forEach var="entry" items="${topLocataires}">
                        <li class="py-2 flex justify-between items-center">
                            <span class="font-medium text-gray-700">${entry.key}</span>
                            <span class="text-green-600 font-semibold">${entry.value} FCFA</span>
                        </li>
                    </c:forEach>
                </ul>
            </c:otherwise>
        </c:choose>
    </section>

    <!-- Immeubles et Appartements -->
    <section class="bg-white rounded-xl shadow p-6 mb-8">
        <h2 class="text-xl font-bold mb-4">Mes immeubles et appartements</h2>
        <c:choose>
            <c:when test="${empty immeubles}">
                <div class="text-gray-500">Aucun immeuble enregistré.</div>
            </c:when>
            <c:otherwise>
                <div class="space-y-6">
                    <c:forEach var="im" items="${immeubles}">
                        <div class="border rounded-lg p-4">
                            <div class="flex justify-between items-center">
                                <div>
                                    <h3 class="text-lg font-semibold text-gray-800">${im.nom}</h3>
                                    <p class="text-sm text-gray-500">${im.adresse}</p>
                                </div>
                                <div class="text-sm text-gray-500">
                                    Appartements: ${im.appartements.size()}
                                </div>
                            </div>
                            <div class="mt-3 overflow-x-auto">
                                <table class="min-w-full text-sm">
                                    <thead class="bg-gray-50">
                                    <tr>
                                        <th class="px-3 py-2 text-left">Numéro</th>
                                        <th class="px-3 py-2 text-left">Superficie</th>
                                        <th class="px-3 py-2 text-left">Chambres</th>
                                        <th class="px-3 py-2 text-left">Loyer</th>
                                        <th class="px-3 py-2 text-left">Statut</th>
                                        <th class="px-3 py-2 text-left">Actions</th>
                                    </tr>
                                    </thead>
                                    <tbody>
                                    <c:forEach var="ap" items="${im.appartements}">
                                        <tr class="border-b">
                                            <td class="px-3 py-2">${ap.numero}</td>
                                            <td class="px-3 py-2">${ap.superficie} m²</td>
                                            <td class="px-3 py-2">${ap.nbChambres}</td>
                                            <td class="px-3 py-2">${ap.loyer} FCFA</td>
                                            <td class="px-3 py-2">
                                                <span class="px-2 py-1 rounded text-xs ${ap.statut == 'LIBRE' ? 'bg-green-100 text-green-700' : 'bg-red-100 text-red-700'}">${ap.statut}</span>
                                            </td>
                                            <td class="px-3 py-2">
                                                <c:if test="${ap.statut == 'LOUE' && ongoingLocByApp[ap.id] != null}">
                                                    <a href="${pageContext.request.contextPath}/gerant/paiements?locationId=${ongoingLocByApp[ap.id]}" class="text-indigo-600 hover:underline">Voir paiements</a>
                                                </c:if>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>
    </section>

    <!-- Historique paiements -->
    <section class="bg-white rounded-xl shadow p-6 mb-8">
        <h2 class="text-xl font-bold mb-4">Historique des paiements</h2>
        <div class="overflow-x-auto">
            <table class="w-full border-collapse">
                <thead class="bg-gray-50 text-gray-600 uppercase text-sm">
                <tr>
                    <th class="px-4 py-2 text-left">Date</th>
                    <th class="px-4 py-2 text-left">Montant</th>
                    <th class="px-4 py-2 text-left">Mode</th>
                    <th class="px-4 py-2 text-left">Actions</th>
                </tr>
                </thead>
                <tbody class="text-gray-700">
                <c:forEach var="p" items="${paiements}">
                    <tr class="border-b hover:bg-gray-50">
                        <td class="px-4 py-2"><c:out value="${p.datePaiement}" /></td>
                        <td class="px-4 py-2 font-semibold text-green-600"><c:out value="${p.montant}" /> FCFA</td>
                        <td class="px-4 py-2">
                                    <span class="px-2 py-1 rounded text-xs
                                        <c:choose>
                                            <c:when test="${p.modePaiement == 'ESPECES'}">bg-yellow-100 text-yellow-700</c:when>
                                            <c:when test="${p.modePaiement == 'VIREMENT'}">bg-blue-100 text-blue-700</c:when>
                                            <c:otherwise>bg-purple-100 text-purple-700</c:otherwise>
                                        </c:choose>">
                                        <c:out value="${p.modePaiement}" />
                                    </span>
                        </td>
                        <td class="px-4 py-2">
                            <a href="${pageContext.request.contextPath}/admin/paiements?action=receipt&id=${p.id}" class="text-indigo-600 hover:underline">? Télécharger reçu</a>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
    </section>

    <!-- Ajouter paiement -->
    <c:if test="${not empty location}">
        <section class="bg-white rounded-xl shadow p-6 mb-8">
            <h2 class="text-xl font-bold mb-4">Ajouter un paiement</h2>
            <form action="${pageContext.request.contextPath}/gerant/paiements" method="post" class="grid grid-cols-1 md:grid-cols-2 gap-6">
                <input type="hidden" name="locationId" value="${location.id}" />
                <div>
                    <label class="block text-gray-600 mb-1">Date</label>
                    <input type="date" name="datePaiement" class="w-full border rounded px-3 py-2" required />
                </div>
                <div>
                    <label class="block text-gray-600 mb-1">Montant</label>
                    <input type="number" name="montant" class="w-full border rounded px-3 py-2" required />
                </div>
                <div>
                    <label class="block text-gray-600 mb-1">Mode de paiement</label>
                    <select name="modePaiement" class="w-full border rounded px-3 py-2">
                        <option value="ESPECES">? Espèces</option>
                        <option value="VIREMENT">? Virement</option>
                        <option value="CARTE">? Carte</option>
                    </select>
                </div>
                <div class="flex items-end">
                    <button type="submit" class="bg-indigo-600 text-white px-6 py-2 rounded-lg shadow hover:bg-indigo-700 transition">Ajouter</button>
                </div>
            </form>
        </section>
    </c:if>

    <!-- Graphique paiements -->
    <section class="bg-white rounded-xl shadow p-6 mb-8">
        <h2 class="text-xl font-bold mb-4">Évolution des paiements</h2>
        <canvas id="paiementsChart" height="120"></canvas>
    </section>

</main>

<!-- Script Chart.js -->
<script>
    (function(){
        const ctx = document.getElementById('paiementsChart').getContext('2d');
        const labels = ${moisLabels};
        const data = ${montantsParMois};
        new Chart(ctx, {
            type: 'bar',
            data: {
                labels: labels,
                datasets: [{
                    label: 'Montant payé (FCFA)',
                    data: data,
                    backgroundColor: 'rgba(79, 70, 229, 0.6)',
                    borderRadius: 8
                }]
            },
            options: {
                responsive: true,
                plugins: {
                    legend: { display: false }
                }
            }
        });
    })();
</script>

</body>
</html>
