<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Mon Profil</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <%@ include file="/WEB-INF/views/includes/head.jspf" %>
    <script>
        function initPreview() {
            const input = document.getElementById('imageProfil');
            const preview = document.getElementById('avatarPreview');
            if (!input || !preview) return;
            input.addEventListener('change', function(){
                const f = this.files && this.files[0];
                if(!f){ return; }
                const url = URL.createObjectURL(f);
                preview.src = url;
            });
        }
        document.addEventListener('DOMContentLoaded', initPreview);
    </script>
</head>
<body class="bg-gray-50 text-gray-800 min-h-screen">

<%@ include file="/WEB-INF/views/includes/navbar.jsp" %>

<div class="container mx-auto py-16 px-4 max-w-4xl">

    <!-- Card Profil -->
    <div class="bg-white shadow-md rounded-2xl p-8">

        <h2 class="text-3xl font-bold mb-6 text-center text-blue-800">Mon Profil</h2>

        <!-- Section affichage infos -->
        <div class="flex flex-col md:flex-row gap-6 mb-6 items-center">

            <!-- Image -->
            <div class="flex-shrink-0">
                <c:choose>
                    <c:when test="${not empty user.imageProfil}">
                        <c:choose>
                            <c:when test="${fn:startsWith(user.imageProfil,'http://') or fn:startsWith(user.imageProfil,'https://')}">
                                <img id="avatarPreview" src="${user.imageProfil}"
                                     alt="Photo de profil"
                                     class="w-32 h-32 rounded-full border-2 border-blue-600 object-cover">
                            </c:when>
                            <c:when test="${fn:contains(user.imageProfil, '/')}">
                                <img id="avatarPreview" src="${pageContext.request.contextPath}/${user.imageProfil}"
                                     alt="Photo de profil"
                                     class="w-32 h-32 rounded-full border-2 border-blue-600 object-cover">
                            </c:when>
                            <c:otherwise>
                                <img id="avatarPreview" src="${pageContext.request.contextPath}/uploads/profiles/${user.imageProfil}"
                                     alt="Photo de profil"
                                     class="w-32 h-32 rounded-full border-2 border-blue-600 object-cover">
                            </c:otherwise>
                        </c:choose>
                    </c:when>
                    <c:otherwise>
                        <img id="avatarPreview" src="${pageContext.request.contextPath}/images/channels4_profile.jpg"
                             alt="Photo de profil"
                             class="w-32 h-32 rounded-full border-2 border-blue-600 object-cover">
                    </c:otherwise>
                </c:choose>
            </div>

            <!-- Infos utilisateur -->
            <div class="flex-1 grid grid-cols-1 md:grid-cols-2 gap-4">
                <div>
                    <span class="font-semibold text-gray-700">Prénom :</span>
                    <span class="text-gray-900">${user.prenom}</span>
                </div>
                <div>
                    <span class="font-semibold text-gray-700">Nom :</span>
                    <span class="text-gray-900">${user.nom}</span>
                </div>
                <div>
                    <span class="font-semibold text-gray-700">Email :</span>
                    <span class="text-gray-900">${user.email}</span>
                </div>
                <div>
                    <span class="font-semibold text-gray-700">Téléphone :</span>
                    <span class="text-gray-900">${user.telephone != null ? user.telephone : "-"}</span>
                </div>
                <div>
                    <span class="font-semibold text-gray-700">Rôle :</span>
                    <span class="text-gray-900">${user.role}</span>
                </div>
            </div>
        </div>

        <!-- Messages -->
        <c:if test="${not empty param.success}">
            <div class="mb-4 p-3 rounded bg-green-50 text-green-700 border border-green-200">Profil mis à jour avec succès.</div>
        </c:if>
        <c:if test="${not empty error}">
            <div class="mb-4 p-3 rounded bg-red-50 text-red-700 border border-red-200">${error}</div>
        </c:if>

        <!-- Formulaire modification (affiché en bas) -->
        <form id="profilForm" method="post" action="${pageContext.request.contextPath}/profil" enctype="multipart/form-data"
              class="space-y-6 border-t pt-6">

            <div>
                <label class="block text-gray-700 font-semibold mb-2">Changer la photo :</label>
                <input type="file" id="imageProfil" name="imageProfil" accept="image/*"
                       class="w-full border border-gray-300 rounded-lg px-4 py-2 focus:ring-2 focus:ring-green-400 focus:outline-none">
            </div>

            <div>
                <label class="block text-gray-700 font-semibold mb-2">Prénom :</label>
                <input type="text" name="prenom" value="${user.prenom}" required
                       class="w-full border border-gray-300 rounded-lg px-4 py-2 focus:ring-2 focus:ring-green-400 focus:outline-none">
            </div>

            <div>
                <label class="block text-gray-700 font-semibold mb-2">Nom :</label>
                <input type="text" name="nom" value="${user.nom}" required
                       class="w-full border border-gray-300 rounded-lg px-4 py-2 focus:ring-2 focus:ring-green-400 focus:outline-none">
            </div>

            <div>
                <label class="block text-gray-700 font-semibold mb-2">Email :</label>
                <input type="email" name="email" value="${user.email}" required
                       class="w-full border border-gray-300 rounded-lg px-4 py-2 focus:ring-2 focus:ring-green-400 focus:outline-none">
            </div>

            <div>
                <label class="block text-gray-700 font-semibold mb-2">Téléphone :</label>
                <input type="text" name="telephone" value="${user.telephone}"
                       class="w-full border border-gray-300 rounded-lg px-4 py-2 focus:ring-2 focus:ring-green-400 focus:outline-none">
            </div>

            <div class="flex flex-col md:flex-row justify-between items-center mt-6 gap-4">
                <button type="submit"
                        class="bg-green-600 text-white px-6 py-2 rounded-lg font-semibold hover:bg-green-700 transition w-full md:w-auto">
                    Mettre à jour
                </button>
                <a href="${pageContext.request.contextPath}/logout"
                   class="bg-red-600 text-white px-6 py-2 rounded-lg font-semibold hover:bg-red-700 transition w-full md:w-auto text-center">
                    Se déconnecter
                </a>
            </div>

        </form>

        <!-- Notifications -->
        <c:if test="${not empty user.notifications}">
            <div class="mt-8 p-4 bg-blue-50 border-l-4 border-blue-300 rounded">
                <h3 class="font-semibold mb-2 text-blue-800">Notifications récentes :</h3>
                <ul class="text-gray-700 text-sm space-y-1">
                    <c:forEach var="notif" items="${user.notifications}">
                        <li>${notif.dateEnvoi} - ${notif.message}</li>
                    </c:forEach>
                </ul>
            </div>
        </c:if>

    </div>
</div>

</body>
</html>
