<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Liste des Immeubles</title>
    <%@ include file="/WEB-INF/views/includes/head.jspf" %>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/dashboard.css">
    <script src="https://cdn.tailwindcss.com"></script>

    <style>
        /* Responsive behavior for the sidebar included fragment:
           - Hide by default on small screens (translateX(-100%))
           - Show on md+ screens (translateX(0))
           - Toggle via .sidebar-open class on body */
        .sidebar {
            transition: transform 0.28s ease, visibility 0.28s;
            transform: translateX(-100%);
            visibility: hidden;
        }
        @media (min-width: 768px) {
            .sidebar {
                transform: translateX(0);
                visibility: visible;
            }
            /* reserve space for sidebar on wide screens */
            .main-with-sidebar {
                margin-left: 16rem; /* 64 * 0.25rem = 16rem */
            }
        }
        body.sidebar-open .sidebar {
            transform: translateX(0);
            visibility: visible;
        }
        /* overlay shown only when sidebar is open on small screens */
        #overlay {
            display: none;
            position: fixed;
            inset: 0;
            background: rgba(0,0,0,0.45);
            z-index: 40;
        }
        body.sidebar-open #overlay {
            display: block;
        }

        /* small visual tweaks */
        .card-image { height: 14rem; object-fit: cover; width: 100%; }
        .hero-container { max-width: 1200px; margin: 0 auto; padding: 0 1rem; }
        .container-responsive { max-width: 1200px; margin: 0 auto; padding: 0 1rem; }
    </style>
</head>

<body class="bg-gray-50 text-gray-800">

<c:choose>
<c:when test="${sessionScope.user.role == 'GERANT'}">
<%@ include file="/WEB-INF/views/includes/sidebar.jsp" %>
<div id="overlay" class="md:hidden" aria-hidden="true"></div>
<div id="mainContent" class="min-h-screen transition-all main-with-sidebar">
    <!-- bouton hamburger visible seulement sur mobile/tablette -->
    <button id="menuBtn" class="md:hidden fixed top-4 left-4 z-50 p-3 bg-indigo-600 text-white rounded-lg shadow-lg"
            aria-label="Ouvrir le menu">
        ☰
    </button>
    </c:when>

    <c:otherwise>
    <div id="mainContent" class="min-h-screen">
        <%@ include file="/WEB-INF/views/includes/navbar.jsp" %>
        </c:otherwise>
        </c:choose>

        <!-- HERO -->
        <section class="bg-gradient-to-r from-blue-500 to-indigo-600 text-white py-20">
            <div class="hero-container text-center">
                <h2 class="text-4xl md:text-5xl font-extrabold mb-4">Découvrez nos immeubles modernes</h2>
                <p class="text-lg md:text-xl mb-6">Des appartements spacieux, élégants et bien situés pour répondre à vos besoins.</p>
                <a href="#immeubles" class="inline-block bg-white text-blue-600 px-6 py-3 rounded-lg font-semibold hover:bg-gray-100 transition">Voir les Immeubles</a>
            </div>
        </section>

        <!-- LISTE IMMEUBLES -->
        <section id="immeubles" class="py-16 container-responsive">
            <div class="flex flex-col md:flex-row items-center justify-between gap-4 mb-8">
                <h3 class="text-3xl font-bold">Nos Immeubles</h3>
                <div class="flex items-center gap-3 w-full md:w-auto">
                    <input id="searchImmeubles" type="text" placeholder="Rechercher un immeuble..."
                           class="border border-gray-300 rounded-lg px-3 py-2 flex-1 md:w-64" />
                    <a href="${pageContext.request.contextPath}/admin/immeubles?action=new"
                       class="ml-0 md:ml-3 inline-block bg-blue-600 text-white px-4 py-2 rounded-lg hover:bg-blue-700 transition">+ Ajouter</a>
                </div>
            </div>

            <div class="grid sm:grid-cols-2 md:grid-cols-3 gap-8">
                <c:forEach var="immeuble" items="${immeubles}">
                    <div class="bg-white shadow-lg rounded-2xl overflow-hidden transition transform hover:scale-105">
                        <c:choose>
                            <c:when test="${not empty immeuble.image}">
                                <c:choose>
                                    <c:when test="${fn:contains(immeuble.image, '/')}">
                                        <img src="${pageContext.request.contextPath}/${immeuble.image}" alt="${immeuble.nom}" class="card-image">
                                    </c:when>
                                    <c:otherwise>
                                        <img src="${pageContext.request.contextPath}/uploads/immeubles/${immeuble.image}" alt="${immeuble.nom}" class="card-image">
                                    </c:otherwise>
                                </c:choose>
                            </c:when>
                            <c:otherwise>
                                <img src="${pageContext.request.contextPath}/images/placeholder-building.svg" alt="${immeuble.nom}" class="card-image">
                            </c:otherwise>
                        </c:choose>

                        <div class="p-5">
                            <h4 class="text-xl font-semibold mb-2">${immeuble.nom}</h4>
                            <p class="text-gray-600 text-sm mb-3">${immeuble.adresse}</p>
                            <p class="text-gray-700 mb-4 line-clamp-3">${immeuble.description}</p>
                            <div class="flex items-center justify-between space-x-3">
                                <div>
                                    <c:if test="${sessionScope.user.role == 'GERANT'}">
                                        <a href="${pageContext.request.contextPath}/gerant/immeuble-details?id=${immeuble.id}" class="text-indigo-600 hover:underline">Détails</a>
                                    </c:if>
                                    <c:if test="${sessionScope.user.role != 'GERANT'}">
                                        <a href="${pageContext.request.contextPath}/admin/immeubles?action=details&id=${immeuble.id}" class="bg-blue-600 text-white px-4 py-2 rounded-lg hover:bg-blue-700 transition">Détails</a>
                                    </c:if>
                                </div>
                                <a href="${pageContext.request.contextPath}/admin/immeubles?action=edit&id=${immeuble.id}" class="text-blue-500 hover:underline">Modifier</a>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </section>

        <!-- PROMO -->
        <section class="bg-indigo-600 text-white py-16 mt-16 text-center">
            <div class="container-responsive">
                <h3 class="text-3xl font-bold mb-4">Une opportunité unique</h3>
                <p class="mb-6">Profitez de nos offres spéciales sur certains appartements haut de gamme.</p>
                <a href="#" class="bg-white text-indigo-600 px-6 py-3 rounded-lg font-semibold hover:bg-gray-200 transition">Voir les Offres</a>
            </div>
        </section>

        <!-- TESTIMONIALS -->
        <section class="container-responsive py-16">
            <h3 class="text-3xl font-bold mb-10 text-center">Ils nous font confiance</h3>
            <div class="grid md:grid-cols-3 gap-8">
                <div class="bg-white shadow-md rounded-xl p-6 text-center">
                    <p class="italic mb-4">"Appartement moderne, spacieux et bien situé. Je recommande vivement !"</p>
                    <h4 class="font-semibold">Fatou Diop</h4>
                </div>
                <div class="bg-white shadow-md rounded-xl p-6 text-center">
                    <p class="italic mb-4">"Une équipe professionnelle, tout a été parfait du début à la fin."</p>
                    <h4 class="font-semibold">Mamadou Ndiaye</h4>
                </div>
                <div class="bg-white shadow-md rounded-xl p-6 text-center">
                    <p class="italic mb-4">"Excellente expérience, je suis très satisfait de mon nouvel appartement."</p>
                    <h4 class="font-semibold">Awa Ba</h4>
                </div>
            </div>
        </section>


    </div> <!-- fermeture du mainContent -->

    <script>
        document.addEventListener('DOMContentLoaded', function () {
            const menuBtn = document.getElementById('menuBtn');
            const overlay = document.getElementById('overlay');

            function openSidebar() {
                document.body.classList.add('sidebar-open');
            }
            function closeSidebar() {
                document.body.classList.remove('sidebar-open');
            }

            if (menuBtn) {
                menuBtn.addEventListener('click', () => {
                    // toggle
                    document.body.classList.toggle('sidebar-open');
                });
            }

            if (overlay) {
                overlay.addEventListener('click', () => {
                    closeSidebar();
                });
            }

            // Recherche client-side
            const input = document.getElementById('searchImmeubles');
            if (input) {
                input.addEventListener('input', function () {
                    const q = this.value.toLowerCase();
                    document.querySelectorAll('#immeubles .grid > div').forEach(card => {
                        const text = card.textContent.toLowerCase();
                        card.style.display = text.includes(q) ? '' : 'none';
                    });
                });
            }
        });
    </script>

    <%@ include file="/WEB-INF/views/includes/footer.jsp" %>

</body>
</html>
