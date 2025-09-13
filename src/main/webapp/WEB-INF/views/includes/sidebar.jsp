<!-- Sidebar (dark mode amélioré) -->
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<div class="sidebar fixed top-0 left-0 w-64 h-screen bg-gradient-to-b from-gray-900 via-gray-800 to-black text-gray-200 shadow-xl z-40">
    <!-- User / Brand section -->
    <div class="px-6 pt-6 pb-4 border-b border-gray-700">
        <div class="flex items-center gap-3">
            <div class="w-10 h-10 rounded-full bg-gray-700 flex items-center justify-center text-lg font-bold text-white">
                <c:choose>
                    <c:when test="${not empty sessionScope.user && not empty sessionScope.user.prenom}">
                        ${fn:substring(sessionScope.user.prenom,0,1)}${fn:substring(sessionScope.user.nom,0,1)}
                    </c:when>
                    <c:otherwise>G</c:otherwise>
                </c:choose>
            </div>
            <div>
                <div class="font-semibold leading-tight text-white">Gérant</div>
                <div class="text-sm text-gray-400 truncate max-w-[9rem]">
                    <c:out value="${sessionScope.user.email}"/>
                </div>
            </div>
        </div>
        <h1 class="text-lg font-bold mt-4 text-white">Tableau de Bord</h1>
    </div>

    <!-- Navigation -->
    <nav class="flex flex-col gap-1 px-3 py-4">
        <a href="${pageContext.request.contextPath}/gerant/gerant-dashboard"
           class="px-3 py-2 rounded-lg font-medium hover:bg-gray-700/50 transition flex items-center gap-3">
            <i class="fas fa-home"></i>
            <span>Dashboard</span>
        </a>
        <a href="${pageContext.request.contextPath}/gerant/immeubles"
           class="px-3 py-2 rounded-lg font-medium hover:bg-gray-700/50 transition flex items-center gap-3">
            <i class="fas fa-building"></i>
            <span>Mes Immeubles</span>
        </a>
        <a href="${pageContext.request.contextPath}/gerant/appartements"
           class="px-3 py-2 rounded-lg font-medium hover:bg-gray-700/50 transition flex items-center gap-3">
            <i class="fas fa-city"></i>
            <span>Mes Appartements</span>
        </a>
        <a href="${pageContext.request.contextPath}/gerant/locations"
           class="px-3 py-2 rounded-lg font-medium hover:bg-gray-700/50 transition flex items-center gap-3">
            <i class="fas fa-file-invoice"></i>
            <span>Mes Locations</span>
        </a>
        <a href="${pageContext.request.contextPath}/gerant/paiements"
           class="px-3 py-2 rounded-lg font-medium hover:bg-gray-700/50 transition flex items-center gap-3">
            <i class="fas fa-credit-card"></i>
            <span>Paiements</span>
        </a>
    </nav>

    <!-- Footer / Logout -->
    <div class="mt-auto px-3 pb-6">
        <a href="${pageContext.request.contextPath}/logout"
           class="w-full inline-flex items-center justify-center gap-2 bg-red-600 hover:bg-red-500 text-white px-4 py-2 rounded-lg font-semibold transition">
            <i class="fas fa-sign-out-alt"></i>
            <span>Se déconnecter</span>
        </a>
    </div>
</div>
