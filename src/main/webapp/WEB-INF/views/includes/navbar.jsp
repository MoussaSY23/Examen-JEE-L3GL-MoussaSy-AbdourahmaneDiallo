<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="uri" value="${pageContext.request.requestURI}" />
<c:set var="ctx" value="${pageContext.request.contextPath}" />

<header class="bg-white shadow-md sticky top-0 z-50">
    <script src="https://cdn.tailwindcss.com"></script>

    <div class="container mx-auto px-4 md:px-6 lg:px-8 flex justify-between items-center h-16">
        <!-- Brand -->
        <div class="flex items-center space-x-2">
            <c:if test="${not empty requestScope.brandLogo}">
                <img src="${ctx}${requestScope.brandLogo}" alt="Logo" class="h-10 w-10 object-cover rounded-full"/>
            </c:if>
            <a href="${ctx}/" class="text-xl font-bold text-blue-600 flex items-center space-x-1">
                <i class="fas fa-home"></i>
                <span>Location immobilière</span>
            </a>
        </div>

        <!-- Desktop Menu -->
        <ul class="hidden md:flex space-x-4 items-center text-gray-700 font-medium">
            <c:if test="${sessionScope.user.role == 'LOCATAIRE'}">
                <li>
                    <a href="${ctx}/locataire/locataire-dashboard" class="flex items-center space-x-1 px-3 py-2 rounded hover:bg-blue-100 ${fn:contains(uri,'/locataires') ? 'bg-blue-100 text-blue-600' : ''}">
                        <i class="fas fa-tags"></i><span>Accueil</span>
                    </a>
                </li>
                <li>
                    <a href="${ctx}/offres" class="flex items-center space-x-1 px-3 py-2 rounded hover:bg-blue-100 ${fn:contains(uri,'/offres') ? 'bg-blue-100 text-blue-600' : ''}">
                        <i class="fas fa-tags"></i><span>Offres</span>
                    </a>
                </li>
                <li>
                    <a href="${ctx}/locataire/demande-location" class="flex items-center space-x-1 px-3 py-2 rounded hover:bg-blue-100 ${fn:contains(uri,'/mesDemandes') ? 'bg-blue-100 text-blue-600' : ''}">
                        <i class="fas fa-key"></i><span>Mes Demandes</span>
                    </a>
                </li>
                <li>
                    <a href="${ctx}/locataire/mes-contrats" class="flex items-center space-x-1 px-3 py-2 rounded hover:bg-blue-100 ${fn:contains(uri,'/mesContrats') ? 'bg-blue-100 text-blue-600' : ''}">
                        <i class="fas fa-file-contract"></i><span>Mes Contrats</span>
                    </a>
                </li>
                <li>
                    <a href="${ctx}/locataire/paiements" class="flex items-center space-x-1 px-3 py-2 rounded hover:bg-blue-100 ${fn:contains(uri,'/paiements') ? 'bg-blue-100 text-blue-600' : ''}">
                        <i class="fas fa-credit-card"></i><span>Paiements</span>
                    </a>
                </li>

            </c:if>
        </ul>

        <!-- Admin -->
        <ul class="hidden md:flex space-x-4 items-center text-gray-700 font-medium">
            <c:if test="${sessionScope.user.role == 'ADMIN'}">
                <li>
                    <a href="${ctx}/admin/admin-dashboard" class="flex items-center space-x-1 px-3 py-2 rounded hover:bg-blue-100 ${fn:contains(uri,'/admin') ? 'bg-blue-100 text-blue-600' : ''}">
                        <i class="fas fa-tags"></i><span>dashboard</span>
                    </a>
                </li>
                <li>
                    <a href="${ctx}/admin/appartements" class="flex items-center space-x-1 px-3 py-2 rounded hover:bg-blue-100 ${fn:contains(uri,'/offres') ? 'bg-blue-100 text-blue-600' : ''}">
                        <i class="fas fa-tags"></i><span>appartement</span>
                    </a>
                </li>
                <li>
                    <a href="${ctx}/admin/immeubles" class="flex items-center space-x-1 px-3 py-2 rounded hover:bg-blue-100 ${fn:contains(uri,'/mesDemandes') ? 'bg-blue-100 text-blue-600' : ''}">
                        <i class="fas fa-key"></i><span>immeuble</span>
                    </a>
                </li>
                <li>
                    <a href="${ctx}/admin/locations" class="flex items-center space-x-1 px-3 py-2 rounded hover:bg-blue-100 ${fn:contains(uri,'/mesContrats') ? 'bg-blue-100 text-blue-600' : ''}">
                        <i class="fas fa-file-contract"></i><span>location</span>
                    </a>
                </li>
                <li>
                    <a href="${ctx}/admin/utilisateurs" class="flex items-center space-x-1 px-3 py-2 rounded hover:bg-blue-100 ${fn:contains(uri,'/paiements') ? 'bg-blue-100 text-blue-600' : ''}">
                        <i class="fas fa-credit-card"></i><span>utilisateur</span>
                    </a>
                </li>

            </c:if>
        </ul>

        <!-- Profile / Auth -->
        <div class="relative ml-4">
            <c:choose>
                <c:when test="${not empty sessionScope.user}">
                    <button id="profileDropdownBtn" class="flex items-center space-x-2 focus:outline-none bg-gray-100 px-3 py-1 rounded hover:bg-gray-200">
                        <span class="hidden md:inline">Bonjour, ${sessionScope.user.prenom}</span>
                        <div class="w-8 h-8 rounded-full bg-blue-500 text-white flex items-center justify-center font-bold text-sm">
                            <c:choose>
                                <c:when test="${not empty sessionScope.user.imageProfil}">
                                    <img src="${ctx}/uploads/profiles/${sessionScope.user.imageProfil}" class="w-8 h-8 rounded-full object-cover"/>
                                </c:when>
                                <c:otherwise>
                                    ${fn:toUpperCase(fn:substring(sessionScope.user.prenom,0,1))}${fn:toUpperCase(fn:substring(sessionScope.user.nom,0,1))}
                                </c:otherwise>
                            </c:choose>
                        </div>
                        <i class="fas fa-chevron-down hidden md:inline"></i>
                    </button>

                    <div id="profileDropdown" class="absolute right-0 mt-2 w-48 bg-white rounded shadow-lg hidden z-50">
                        <a href="${ctx}/profil" class="block px-4 py-2 hover:bg-gray-100"><i class="fas fa-user"></i> Mon Profil</a>
                        <a href="${ctx}/logout" class="block px-4 py-2 hover:bg-gray-100"><i class="fas fa-sign-out-alt"></i> Logout</a>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="flex space-x-2">
                        <a href="${ctx}/login" class="px-3 py-1 rounded bg-blue-600 text-white hover:bg-blue-700">Se connecter</a>
                        <a href="${ctx}/register" class="px-3 py-1 rounded bg-gray-200 hover:bg-gray-300">S'inscrire</a>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>

        <!-- Mobile Menu Button -->
        <button id="mobileMenuBtn" class="md:hidden ml-2 focus:outline-none">
            <i class="fas fa-bars text-2xl"></i>
        </button>
    </div>

    <!-- Mobile Menu -->
    <div id="mobileMenu" class="hidden md:hidden bg-white shadow-md">
        <ul class="flex flex-col p-2 space-y-1">
            <c:if test="${sessionScope.user.role == 'LOCATAIRE'}">
                <li><a href="${ctx}/admin/locataire/locataire-dashboard" class="block px-3 py-2 rounded hover:bg-blue-100">Accueil</a></li>
                <li><a href="${ctx}/offres" class="block px-3 py-2 rounded hover:bg-blue-100">Offres</a></li>
                <li><a href="${ctx}/mesDemandes" class="block px-3 py-2 rounded hover:bg-blue-100">Mes Demandes</a></li>
                <li><a href="${ctx}/mesContrats" class="block px-3 py-2 rounded hover:bg-blue-100">Mes Contrats</a></li>
                <li><a href="${ctx}/paiements" class="block px-3 py-2 rounded hover:bg-blue-100">Paiements</a></li></c:if>
        </ul>
    </div>
</header>

<script>
    // Toggle mobile menu
    const mobileBtn = document.getElementById('mobileMenuBtn');
    const mobileMenu = document.getElementById('mobileMenu');
    mobileBtn.addEventListener('click', () => {
        mobileMenu.classList.toggle('hidden');
    });

    // Toggle profile dropdown
    const profileBtn = document.getElementById('profileDropdownBtn');
    const profileDropdown = document.getElementById('profileDropdown');
    if(profileBtn){
        profileBtn.addEventListener('click', () => {
            profileDropdown.classList.toggle('hidden');
        });
        document.addEventListener('click', (e)=>{
            if(!profileBtn.contains(e.target) && !profileDropdown.contains(e.target)){
                profileDropdown.classList.add('hidden');
            }
        });
    }
</script>
