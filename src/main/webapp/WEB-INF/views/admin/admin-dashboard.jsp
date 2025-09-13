<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ page session="true" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="/WEB-INF/views/includes/head.jspf" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tableau de bord - Admin</title>

    <script src="https://cdn.tailwindcss.com"></script>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>
</head>
<body class="bg-gray-100 text-gray-900">

<!-- NAVBAR COMMUN -->
<%@ include file="/WEB-INF/views/includes/navbar.jsp" %>

<!-- MAIN CONTENT -->
<div class="main-content container mx-auto px-4 md:px-6 lg:px-8 py-6">
    <div class="dashboard-content">
        <!-- Titre -->
        <div class="page-title mb-6">
            <h1 class="text-2xl font-bold text-gray-800">Tableau de bord Administrateur</h1>
            <p class="text-gray-600">
                Bienvenue, <strong>${sessionScope.user.nom} ${sessionScope.user.prenom}</strong> -
                <span id="current-date"></span>
            </p>
        </div>

        <!-- Statistiques principales -->
        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6 mb-8">
            <div class="stat-card bg-white rounded-lg p-5 shadow flex items-center">
                <div class="stat-icon bg-blue-100 text-blue-600 w-14 h-14 rounded flex items-center justify-center mr-4">
                    <i class="fas fa-users text-xl"></i>
                </div>
                <div>
                    <h3 class="text-sm text-gray-500">Utilisateurs</h3>
                    <p class="text-xl font-bold">${totalUsers}</p>
                </div>
            </div>

            <div class="stat-card bg-white rounded-lg p-5 shadow flex items-center">
                <div class="stat-icon bg-pink-100 text-pink-600 w-14 h-14 rounded flex items-center justify-center mr-4">
                    <i class="fas fa-building text-xl"></i>
                </div>
                <div>
                    <h3 class="text-sm text-gray-500">Immeubles</h3>
                    <p class="text-xl font-bold">${totalImmeubles}</p>
                </div>
            </div>

            <div class="stat-card bg-white rounded-lg p-5 shadow flex items-center">
                <div class="stat-icon bg-green-100 text-green-600 w-14 h-14 rounded flex items-center justify-center mr-4">
                    <i class="fas fa-home text-xl"></i>
                </div>
                <div>
                    <h3 class="text-sm text-gray-500">Appartements</h3>
                    <p class="text-xl font-bold">${totalAppartements}</p>
                </div>
            </div>
        </div>



        <!-- Dernières infos -->
        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-2 gap-6 mb-8">
            <div class="bg-white rounded-lg p-5 shadow">
                <div class="flex justify-between items-center mb-3">
                    <h3 class="text-lg font-semibold">Derniers utilisateurs</h3>
                    <a href="${pageContext.request.contextPath}/admin/utilisateurs" class="text-blue-600 text-sm">Voir tout</a>
                </div>
                <ul>
                    <c:forEach var="u" items="${lastUsers}">
                        <li class="flex items-center py-2 border-b last:border-b-0">
                            <div class="bg-blue-100 text-blue-600 w-10 h-10 flex items-center justify-center rounded-full mr-3">
                                <i class="fas fa-user"></i>
                            </div>
                            <div>
                                <span class="font-medium">${u.nom} ${u.prenom}</span>
                                <p class="text-xs text-gray-500">${u.email}</p>
                            </div>
                        </li>
                    </c:forEach>
                </ul>
            </div>

            <div class="bg-white rounded-lg p-5 shadow">
                <div class="flex justify-between items-center mb-3">
                    <h3 class="text-lg font-semibold">Derniers paiements</h3>
                    <a href="${pageContext.request.contextPath}/admin/paiements" class="text-blue-600 text-sm">Voir tout</a>
                </div>
                <ul>
                    <c:forEach var="p" items="${lastPaiements}">
                        <li class="flex items-center py-2 border-b last:border-b-0">
                            <div class="bg-green-100 text-green-600 w-10 h-10 flex items-center justify-center rounded mr-3">
                                <i class="fas fa-money-bill"></i>
                            </div>
                            <div>
                                <span class="font-medium">${p.montant} F CFA</span>
                                <p class="text-xs text-gray-500">${p.datePaiement}</p>
                            </div>
                        </li>
                    </c:forEach>
                </ul>
            </div>
        </div>

        <!-- Actions rapides -->
        <div class="mb-6">
            <h3 class="text-lg font-semibold mb-4">Actions rapides</h3>
            <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
                <a href="${pageContext.request.contextPath}/admin/utilisateurs" class="bg-white rounded-lg shadow p-5 flex flex-col items-center hover:shadow-lg transition">
                    <i class="fas fa-users text-blue-600 text-2xl mb-3"></i>
                    <h4 class="font-semibold">Gérer les utilisateurs</h4>
                </a>
                <a href="${pageContext.request.contextPath}/admin/immeubles" class="bg-white rounded-lg shadow p-5 flex flex-col items-center hover:shadow-lg transition">
                    <i class="fas fa-building text-pink-600 text-2xl mb-3"></i>
                    <h4 class="font-semibold">Gérer les immeubles</h4>
                </a>
                <a href="${pageContext.request.contextPath}/admin/appartements" class="bg-white rounded-lg shadow p-5 flex flex-col items-center hover:shadow-lg transition">
                    <i class="fas fa-home text-green-600 text-2xl mb-3"></i>
                    <h4 class="font-semibold">Gérer les appartements</h4>
                </a>
            </div>
        </div>
    </div>
</div>

<script>
    // Date actuelle
    const now = new Date();
    const options = { weekday: 'long', year: 'numeric', month: 'long', day: 'numeric' };
    document.getElementById('current-date').textContent = now.toLocaleDateString('fr-FR', options);

    // Charts
    document.addEventListener('DOMContentLoaded', function() {
        const rentalsCtx = document.getElementById('rentalsChart').getContext('2d');
        new Chart(rentalsCtx, {
            type: 'line',
            data: {
                labels: ['Jan', 'Fév', 'Mar', 'Avr', 'Mai', 'Juin'],
                datasets: [{
                    label: 'Nouvelles locations',
                    data: [12, 19, 8, 15, 17, 22],
                    backgroundColor: 'rgba(67, 97, 238, 0.1)',
                    borderColor: '#4361ee',
                    borderWidth: 2,
                    tension: 0.4,
                    fill: true
                }]
            },
            options: { responsive: true }
        });

        const paymentsCtx = document.getElementById('paymentsChart').getContext('2d');
        new Chart(paymentsCtx, {
            type: 'doughnut',
            data: {
                labels: ['Complets', 'Partiels', 'En retard', 'Non payés'],
                datasets: [{
                    data: [65, 15, 12, 8],
                    backgroundColor: ['#4361ee', '#4cc9f0', '#f72585', '#e63946'],
                }]
            },
            options: { responsive: true, cutout: '70%' }
        });
    });
</script>
<%@ include file="/WEB-INF/views/includes/footer.jsp" %>
</body>
</html>
