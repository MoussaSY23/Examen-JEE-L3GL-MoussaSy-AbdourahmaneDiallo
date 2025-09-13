<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Mes contrats - M LO Makhmadane</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>
</head>
<body class="bg-gray-100 text-gray-800 font-sans">

<%@ include file="/WEB-INF/views/includes/navbar.jsp" %>

<!-- Header -->
<section class="bg-blue-600 text-white py-12">
    <div class="max-w-5xl mx-auto px-4 text-center">
        <h1 class="text-3xl font-bold">Mes contrats</h1>
        <p class="mt-2 text-lg">Suivez vos logements et paiements en cours.</p>
    </div>
</section>

<div class="max-w-6xl mx-auto mt-8 px-4 space-y-6">

    <c:choose>
        <c:when test="${empty locations}">
            <p class="text-center text-gray-600 py-10">Vous n’avez aucun contrat pour le moment.</p>
        </c:when>
        <c:otherwise>
            <div class="grid sm:grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
                <c:forEach var="loc" items="${locations}">
                    <div class="bg-white rounded-xl shadow-md p-4 hover:shadow-xl transition flex flex-col justify-between">

                        <!-- Infos appartement -->
                        <div>
                            <h3 class="text-xl font-semibold mb-1">Appartement ${loc.appartement.numero}</h3>
                            <p class="text-gray-500 mb-1"><i class="fas fa-building"></i> ${loc.appartement.immeuble.nom}</p>
                            <p class="text-gray-400 text-sm mb-2"><i class="fas fa-calendar-alt"></i> Du ${loc.dateDebut} au ${loc.dateFin}</p>

                            <!-- Statut location -->
                            <span class="px-3 py-1 rounded-full font-semibold
                                <c:choose>
                                    <c:when test="${loc.statut eq 'EN_COURS'}">bg-yellow-100 text-yellow-700</c:when>
                                    <c:when test="${loc.statut eq 'TERMINEE'}">bg-green-100 text-green-700</c:when>
                                    <c:otherwise>bg-red-100 text-red-700</c:otherwise>
                                </c:choose>">
                                    ${loc.statut eq 'EN_COURS' ? 'En cours' : (loc.statut eq 'TERMINEE' ? 'Terminée' : 'Annulée')}
                            </span>

                            <!-- Statut paiement -->
                            <c:choose>
                                <c:when test="${loc.soldeRestant == 0}">
                                    <span class="ml-2 px-3 py-1 rounded-full bg-green-100 text-green-700 font-semibold text-sm">Paiement complet</span>
                                </c:when>
                                <c:when test="${loc.soldeRestant > 0 && loc.montant > 0}">
                                    <span class="ml-2 px-3 py-1 rounded-full bg-yellow-100 text-yellow-700 font-semibold text-sm">Paiement partiel</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="ml-2 px-3 py-1 rounded-full bg-red-100 text-red-700 font-semibold text-sm">Non payé</span>
                                </c:otherwise>
                            </c:choose>

                            <!-- Montants -->
                            <div class="mt-2 text-gray-700 text-sm">
                                <p>Montant total : <span class="font-semibold">${loc.montantTotal} FCFA</span></p>
                                <p>Montant payé : <span class="font-semibold">${loc.montant} FCFA</span></p>
                                <p>Solde restant : <span class="font-semibold text-red-600">${loc.soldeRestant} FCFA</span></p>
                            </div>
                        </div>

                        <!-- Historique paiements -->
                        <c:if test="${not empty loc.paiements}">
                            <div class="mt-3">
                                <h4 class="font-semibold text-gray-600 mb-1">Historique des paiements :</h4>
                                <div class="overflow-x-auto">
                                    <table class="min-w-full text-sm border-collapse">
                                        <thead class="bg-gray-50">
                                        <tr>
                                            <th class="px-2 py-1 text-left">Date</th>
                                            <th class="px-2 py-1 text-left">Montant</th>
                                            <th class="px-2 py-1 text-left">Mode</th>
                                            <th class="px-2 py-1 text-left">Reçu</th>
                                        </tr>
                                        </thead>
                                        <tbody class="text-gray-700">
                                        <c:forEach var="paiement" items="${loc.paiements}">
                                            <tr class="border-b">
                                                <td class="px-2 py-1">${paiement.datePaiement}</td>
                                                <td class="px-2 py-1 text-green-600 font-semibold">${paiement.montant} FCFA</td>
                                                <td class="px-2 py-1">${paiement.modePaiement}</td>
                                                <td class="px-2 py-1">
                                                    <a href="${pageContext.request.contextPath}/locataire/receipt?id=${paiement.id}"
                                                       class="text-indigo-600 hover:underline">📄 Reçu</a>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </c:if>

                        <!-- Bouton Payer -->
                        <c:if test="${loc.soldeRestant > 0 && loc.statut eq 'EN_COURS'}">
                            <a href="${pageContext.request.contextPath}/locataire/paiement?locationId=${loc.id}"
                               class="mt-3 bg-blue-600 text-white px-4 py-2 rounded hover:bg-blue-700 text-center block">
                                Payer maintenant
                            </a>
                        </c:if>

                    </div>
                </c:forEach>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<!-- Graphique progression paiements -->
<section class="max-w-6xl mx-auto mt-10 px-4 mb-12 bg-white p-6 rounded-xl shadow">
    <h2 class="text-xl font-bold mb-4">Progression de vos paiements</h2>
    <canvas id="paiementsChart" height="120"></canvas>
</section>

<script>
    (function(){
        const ctx = document.getElementById('paiementsChart').getContext('2d');
        const labels = ${moisLabels}; // ex: ["Jan", "Feb", "Mar"]
        const data = ${montantsParMois}; // ex: [100000, 50000, 80000]
        new Chart(ctx, {
            type: 'bar',
            data: {
                labels: labels,
                datasets: [{
                    label: 'Montant payé (FCFA)',
                    data: data,
                    backgroundColor: 'rgba(59, 130, 246, 0.7)',
                    borderRadius: 6
                }]
            },
            options: {
                responsive: true,
                plugins: {
                    legend: { display: false },
                    tooltip: { mode: 'index', intersect: false }
                },
                scales: {
                    y: { beginAtZero: true }
                }
            }
        });
    })();
</script>

</body>
</html>
