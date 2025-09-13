<%@ page session="true" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion des utilisateurs - Admin</title>

    <%@ include file="/WEB-INF/views/includes/head.jspf" %>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>

    <script>
        tailwind.config = {
            theme: {
                extend: {
                    colors: {
                        primary: '#4361ee',
                        secondary: '#3f37c9',
                        success: '#4cc9f0',
                        info: '#4895ef',
                        warning: '#f72585',
                        danger: '#e63946',
                        dark: '#212529',
                    }
                }
            }
        }
    </script>

    <style>
        body {
            font-family: 'Inter', sans-serif;
            background-color: #f8fafc;
        }

        .role-badge {
            padding: 0.35rem 0.65rem;
            border-radius: 9999px;
            font-size: 0.75rem;
            font-weight: 500;
            display: inline-flex;
            align-items: center;
        }
        .role-admin { background-color: rgba(247,37,133,0.1); color: #f72585; }
        .role-proprietaire { background-color: rgba(67,97,238,0.1); color: #4361ee; }
        .role-locataire { background-color: rgba(76,201,240,0.1); color: #4cc9f0; }
        .role-gestionnaire { background-color: rgba(58,12,163,0.1); color: #3a0ca3; }

        .user-avatar {
            width: 2.5rem; height: 2.5rem;
            border-radius: 9999px;
            display: flex; align-items: center; justify-content: center;
            font-weight: 500; color: white;
        }

        .btn-hover-animation { transition: all 0.2s ease-in-out; }
        .btn-hover-animation:hover {
            transform: translateY(-1px);
            box-shadow: 0 4px 6px -1px rgba(0,0,0,0.1), 0 2px 4px -1px rgba(0,0,0,0.06);
        }

        .table-row-hover:hover { background-color: #f9fafb; }

        @keyframes fadeIn { from { opacity:0; transform:translateY(10px);} to { opacity:1; transform:translateY(0);} }
        .table-row { animation: fadeIn 0.3s ease-out; }
    </style>
</head>
<body class="bg-gray-50">

<!-- NAVBAR -->
<%@ include file="/WEB-INF/views/includes/navbar.jsp" %>

<div class="container mx-auto px-4 py-6 max-w-7xl">
    <!-- Header Section -->
    <div class="flex flex-col md:flex-row md:items-center md:justify-between mb-6 p-6 bg-white rounded-lg shadow">
        <div>
            <h1 class="text-2xl font-bold text-gray-800">Gestion des utilisateurs</h1>
            <p class="text-gray-600 mt-1">Administrez et gérez tous les utilisateurs du système</p>
        </div>
        <a href="${pageContext.request.contextPath}/admin/utilisateurs?action=new"
           class="mt-4 md:mt-0 inline-flex items-center px-4 py-2 bg-primary hover:bg-secondary rounded-md font-semibold text-white transition btn-hover-animation">
            <i class="fas fa-plus mr-2"></i> Ajouter un utilisateur
        </a>
    </div>

    <!-- Stats -->
    <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4 mb-6">
        <div class="bg-white p-4 rounded-lg shadow border-l-4 border-primary flex items-center">
            <div class="p-3 rounded-full bg-blue-50 text-primary mr-4"><i class="fas fa-users text-lg"></i></div>
            <div>
                <p class="text-sm text-gray-500">Total utilisateurs</p>
                <h3 class="text-2xl font-bold text-gray-800">${fn:length(utilisateurs)}</h3>
            </div>
        </div>
        <div class="bg-white p-4 rounded-lg shadow border-l-4 border-info flex items-center">
            <div class="p-3 rounded-full bg-blue-50 text-info mr-4"><i class="fas fa-user-shield text-lg"></i></div>
            <div>
                <p class="text-sm text-gray-500">Administrateurs</p>
                <h3 class="text-2xl font-bold text-gray-800">
                    <c:set var="adminCount" value="0"/>
                    <c:forEach var="u" items="${utilisateurs}">
                        <c:if test="${u.role == 'ADMIN'}"><c:set var="adminCount" value="${adminCount + 1}"/></c:if>
                    </c:forEach>
                    ${adminCount}
                </h3>
            </div>
        </div>
        <div class="bg-white p-4 rounded-lg shadow border-l-4 border-success flex items-center">
            <div class="p-3 rounded-full bg-green-50 text-success mr-4"><i class="fas fa-building text-lg"></i></div>
            <div>
                <p class="text-sm text-gray-500">Propriétaires</p>
                <h3 class="text-2xl font-bold text-gray-800">
                    <c:set var="proprietaireCount" value="0"/>
                    <c:forEach var="u" items="${utilisateurs}">
                        <c:if test="${u.role == 'PROPRIETAIRE'}"><c:set var="proprietaireCount" value="${proprietaireCount + 1}"/></c:if>
                    </c:forEach>
                    ${proprietaireCount}
                </h3>
            </div>
        </div>
        <div class="bg-white p-4 rounded-lg shadow border-l-4 border-warning flex items-center">
            <div class="p-3 rounded-full bg-pink-50 text-warning mr-4"><i class="fas fa-home text-lg"></i></div>
            <div>
                <p class="text-sm text-gray-500">Locataires</p>
                <h3 class="text-2xl font-bold text-gray-800">
                    <c:set var="locataireCount" value="0"/>
                    <c:forEach var="u" items="${utilisateurs}">
                        <c:if test="${u.role == 'LOCATAIRE'}"><c:set var="locataireCount" value="${locataireCount + 1}"/></c:if>
                    </c:forEach>
                    ${locataireCount}
                </h3>
            </div>
        </div>
    </div>

    <!-- Table -->
    <div class="bg-white rounded-lg shadow overflow-hidden">
        <div class="px-6 py-4 border-b border-gray-100 flex flex-col md:flex-row md:items-center md:justify-between">
            <div class="flex items-center text-gray-500 mb-4 md:mb-0">
                <i class="fas fa-info-circle mr-2"></i>
                <span>${fn:length(utilisateurs)} utilisateurs trouvés</span>
            </div>
            <div class="relative">
                <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                    <i class="fas fa-search text-gray-400"></i>
                </div>
                <input type="text" id="searchInput" placeholder="Rechercher un utilisateur..."
                       class="pl-10 pr-4 py-2 border rounded-lg focus:ring-2 focus:ring-primary focus:border-primary outline-none transition">
            </div>
        </div>

        <div class="overflow-x-auto">
            <table class="min-w-full divide-y divide-gray-200">
                <thead class="bg-gray-50">
                <tr>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase"># ID</th>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Utilisateur</th>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Rôle</th>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Actions</th>
                </tr>
                </thead>
                <tbody class="bg-white divide-y divide-gray-200">
                <c:forEach var="u" items="${utilisateurs}">
                    <tr class="table-row-hover table-row">
                        <td class="px-6 py-4 text-sm font-medium text-gray-900">${u.id}</td>
                        <td class="px-6 py-4">
                            <div class="flex items-center">
                                <div class="user-avatar bg-primary flex-shrink-0">
                                    <c:choose>
                                        <c:when test="${not empty u.nom and not empty u.prenom}">
                                            ${fn:substring(u.nom, 0, 1)}${fn:substring(u.prenom, 0, 1)}
                                        </c:when>
                                        <c:otherwise><i class="fas fa-user"></i></c:otherwise>
                                    </c:choose>
                                </div>
                                <div class="ml-4">
                                    <div class="text-sm font-medium text-gray-900">${u.nom} ${u.prenom}</div>
                                    <div class="text-sm text-gray-500">${u.email}</div>
                                </div>
                            </div>
                        </td>
                        <td class="px-6 py-4">
                            <span class="role-badge role-${fn:toLowerCase(u.role)}">${u.role}</span>
                        </td>
                        <td class="px-6 py-4 text-sm">
                            <div class="flex space-x-2">
                                <a href="${pageContext.request.contextPath}/admin/utilisateurs?action=edit&id=${u.id}"
                                   class="px-3 py-1 bg-blue-50 text-blue-600 rounded-md hover:bg-blue-100 transition btn-hover-animation">
                                    <i class="fas fa-edit mr-1"></i> Modifier
                                </a>
                                <a href="${pageContext.request.contextPath}/admin/utilisateurs?action=delete&id=${u.id}"
                                   class="px-3 py-1 bg-red-50 text-red-600 rounded-md hover:bg-red-100 transition btn-hover-animation delete-btn"
                                   data-name="${u.nom} ${u.prenom}">
                                    <i class="fas fa-trash mr-1"></i> Supprimer
                                </a>
                            </div>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>

            <!-- Empty State -->
            <c:if test="${empty utilisateurs}">
                <div class="text-center py-12 px-6">
                    <div class="inline-flex items-center justify-center w-16 h-16 rounded-full bg-gray-100 mb-4">
                        <i class="fas fa-users text-gray-400 text-2xl"></i>
                    </div>
                    <h3 class="text-lg font-medium text-gray-900 mb-2">Aucun utilisateur trouvé</h3>
                    <p class="text-gray-500 mb-4">Commencez par ajouter votre premier utilisateur</p>
                    <a href="${pageContext.request.contextPath}/admin/utilisateurs?action=new"
                       class="inline-flex items-center px-4 py-2 bg-primary hover:bg-secondary rounded-md font-semibold text-white transition btn-hover-animation">
                        <i class="fas fa-plus mr-2"></i> Ajouter un utilisateur
                    </a>
                </div>
            </c:if>
        </div>
    </div>
</div>

<script>
    // Recherche
    document.getElementById('searchInput').addEventListener('keyup', function() {
        const filter = this.value.toLowerCase();
        document.querySelectorAll('tbody tr').forEach(row => {
            row.style.display = row.textContent.toLowerCase().includes(filter) ? '' : 'none';
        });
    });

    // Confirmation de suppression
    document.querySelectorAll('.delete-btn').forEach(btn => {
        btn.addEventListener('click', function(e) {
            e.preventDefault();
            const userName = this.dataset.name;
            if (confirm(`Voulez-vous vraiment supprimer l'utilisateur "${userName}" ?`)) {
                window.location.href = this.href;
            }
        });
    });
</script>

<%@ include file="/WEB-INF/views/includes/footer.jsp" %>

</body>
</html>
