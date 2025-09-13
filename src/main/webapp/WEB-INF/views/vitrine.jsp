<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Accueil - Location Immobilière</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>
    <script src="https://unpkg.com/scrollreveal"></script>

    <style>
        /* Hero avec parallax */
        .parallax {
            background-image: linear-gradient(rgba(0,0,0,0.4), rgba(0,0,0,0.4)), url('${pageContext.request.contextPath}/images/rok-1920x1080 (1).jpg');
            background-attachment: fixed;
            background-size: cover;
            background-position: center;
        }
        /* Pulsation CTA */
        .pulse-button:hover {
            animation: pulse 1s infinite;
        }
        @keyframes pulse {
            0%, 100% { transform: scale(1); }
            50% { transform: scale(1.05); }
        }
        /* Hover scale sur cartes */
        .group-hover-scale:hover {
            transform: scale(1.05);
            transition: transform 0.3s ease;
        }
        /* Badge "nouveau" */
        .badge {
            position: absolute;
            top: 0.5rem;
            left: 0.5rem;
            background-color: #dc2626;
            color: white;
            padding: 0.25rem 0.5rem;
            font-size: 0.75rem;
            font-weight: bold;
            border-radius: 0.25rem;
        }
        /* Animations supplémentaires */
        .animate-fade-in {
            animation: fadeIn 1.5s ease-out;
        }
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
        /* Amélioration du responsive */
        @media (max-width: 768px) {
            .parallax {
                background-attachment: scroll !important;
            }
        }
        /* Styles pour les cartes de propriétés */
        .property-card {
            transition: all 0.3s ease;
        }
        .property-card:hover {
            box-shadow: 0 10px 25px -5px rgba(0, 0, 0, 0.1), 0 10px 10px -5px rgba(0, 0, 0, 0.04);
        }
    </style>
</head>
<body class="bg-gray-50 font-sans">

<%@ include file="/WEB-INF/views/includes/navbar.jsp" %>

<!-- Notification bar -->
<div class="bg-gradient-to-r from-blue-600 to-purple-600 text-white text-center py-2 text-sm">
    🎉 Profitez de nos offres spéciales - Réduction de 10% sur votre premier mois!
</div>

<!-- Préparer une image hero dynamique -->
<c:set var="heroImg" value=""/>
<c:set var="heroFallback" value="${pageContext.request.contextPath}/images/facade-vue-mer.jpg"/>
<c:forEach var="appartement" items="${appartements}">
    <c:if test="${empty heroImg && not empty appartement.image}">
        <c:set var="imgVal" value="${appartement.image}"/>
        <c:choose>
            <c:when test="${fn:startsWith(imgVal,'http://') or fn:startsWith(imgVal,'https://')}">
                <c:set var="heroImg" value="${imgVal}"/>
            </c:when>
            <c:when test="${fn:startsWith(imgVal,'/uploads/')}">
                <c:set var="heroImg" value="${pageContext.request.contextPath}${imgVal}"/>
            </c:when>
            <c:when test="${fn:startsWith(imgVal,'uploads/')}">
                <c:set var="heroImg" value="${pageContext.request.contextPath}/${imgVal}"/>
            </c:when>
            <c:when test="${fn:startsWith(imgVal,'/')}">
                <c:set var="heroImg" value="${pageContext.request.contextPath}${imgVal}"/>
            </c:when>
            <c:otherwise>
                <c:set var="heroImg" value="${pageContext.request.contextPath}/uploads/appartements/${imgVal}"/>
            </c:otherwise>
        </c:choose>
    </c:if>
</c:forEach>

<!-- Hero Section -->
<section class="parallax relative text-white h-screen flex items-center min-h-[600px]"
         style="background-image: linear-gradient(rgba(0,0,0,0.4), rgba(0,0,0,0.4)), url('${empty heroImg ? heroFallback : heroImg}');">
    <div class="bg-black/50 absolute inset-0"></div>
    <div class="relative max-w-6xl mx-auto px-6 text-center">
        <h1 class="text-4xl md:text-6xl font-bold mb-4 drop-shadow-lg animate-fade-in">
            Trouvez votre <span class="text-blue-400">appartement idéal</span> à Dakar
        </h1>
        <p class="text-lg md:text-xl mb-8 drop-shadow-md max-w-2xl mx-auto">
            Des locations sécurisées, simples et rapides. Commencez votre recherche dès maintenant parmi nos
            <strong><c:out value="${nbAppartements}"/></strong>+ appartements.
        </p>
        <form action="${pageContext.request.contextPath}/offres" method="get" class="flex flex-col md:flex-row gap-3 justify-center items-center bg-white/10 backdrop-blur-sm p-6 rounded-xl">
            <div class="flex flex-col md:flex-row gap-3 w-full">
                <input type="text" name="ville" placeholder="Ville, quartier..." class="px-4 py-3 rounded border-0 w-full md:w-1/3 text-gray-800"/>
                <input type="number" name="minSurface" placeholder="Surface min (m²)" class="px-4 py-3 rounded border-0 w-full md:w-1/4 text-gray-800"/>
                <input type="number" name="maxLoyer" placeholder="Budget max (FCFA)" class="px-4 py-3 rounded border-0 w-full md:w-1/4 text-gray-800"/>
                <button type="submit" class="px-6 py-3 bg-blue-600 text-white font-semibold rounded hover:bg-blue-500 transition pulse-button w-full md:w-auto">
                    <i class="fa-solid fa-magnifying-glass mr-2"></i> Rechercher
                </button>
            </div>
        </form>
        <div class="mt-10 animate-bounce">
            <a href="#appartements" class="text-white text-lg flex flex-col items-center">
                <span>Découvrir</span>
                <i class="fa-solid fa-chevron-down mt-2"></i>
            </a>
        </div>
    </div>
</section>

<!-- Statistiques (dynamiques) -->
<section class="bg-gray-100 py-12 stats-section">
    <div class="max-w-6xl mx-auto px-6">
        <div class="grid grid-cols-2 md:grid-cols-4 gap-6 text-center">
            <div class="bg-white p-6 rounded-xl shadow" data-sr>
                <div class="text-4xl font-bold text-blue-600 mb-2 stats-counter"><c:out value="${nbAppartements}"/></div>
                <p class="text-gray-600">Appartements</p>
            </div>
            <div class="bg-white p-6 rounded-xl shadow" data-sr>
                <div class="text-4xl font-bold text-green-600 mb-2 stats-counter"><c:out value="${nbUtilisateurs}"/></div>
                <p class="text-gray-600">Clients inscrits</p>
            </div>
            <div class="bg-white p-6 rounded-xl shadow" data-sr>
                <div class="text-4xl font-bold text-red-600 mb-2 stats-counter"><c:out value="${nbLocations}"/></div>
                <p class="text-gray-600">Locations</p>
            </div>
            <div class="bg-white p-6 rounded-xl shadow" data-sr>
                <div class="text-4xl font-bold text-purple-600 mb-2 stats-counter"><c:out value="${nbQuartiers}"/></div>
                <p class="text-gray-600">Quartiers couverts</p>
            </div>
        </div>
    </div>
</section>

<!-- Appartements vedette -->
<section id="appartements" class="max-w-6xl mx-auto px-6 py-16">
    <div class="text-center mb-12">
        <h2 class="text-3xl font-bold text-blue-600" data-sr>Appartements en vedette</h2>
        <p class="text-gray-600 mt-2">Découvrez nos appartements les plus populaires</p>
    </div>
    <div class="relative overflow-hidden rounded-xl shadow-lg">
        <div class="flex transition-transform duration-700 ease-in-out" id="carouselTrack">
            <c:forEach var="appartement" items="${appartements}">
                <div class="min-w-full relative group group-hover-scale">
                    <c:choose>
                        <c:when test="${not empty appartement.image}">
                            <c:set var="imgVal" value="${appartement.image}"/>
                            <c:choose>
                                <c:when test="${fn:startsWith(imgVal,'http://') or fn:startsWith(imgVal,'https://')}">
                                    <img src="${imgVal}" alt="Appartement" class="w-full h-80 object-cover brightness-90 group-hover:brightness-110 transition" onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/images/placeholder-building.svg';"/>
                                </c:when>
                                <c:when test="${fn:startsWith(imgVal,'/uploads/')}">
                                    <img src="${pageContext.request.contextPath}${imgVal}" alt="Appartement" class="w-full h-80 object-cover brightness-90 group-hover:brightness-110 transition" onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/images/placeholder-building.svg';"/>
                                </c:when>
                                <c:when test="${fn:startsWith(imgVal,'uploads/')}">
                                    <img src="${pageContext.request.contextPath}/${imgVal}" alt="Appartement" class="w-full h-80 object-cover brightness-90 group-hover:brightness-110 transition" onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/images/placeholder-building.svg';"/>
                                </c:when>
                                <c:when test="${fn:startsWith(imgVal,'/')}">
                                    <img src="${pageContext.request.contextPath}${imgVal}" alt="Appartement" class="w-full h-80 object-cover brightness-90 group-hover:brightness-110 transition" onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/images/placeholder-building.svg';"/>
                                </c:when>
                                <c:otherwise>
                                    <img src="${pageContext.request.contextPath}/uploads/appartements/${imgVal}" alt="Appartement" class="w-full h-80 object-cover brightness-90 group-hover:brightness-110 transition" onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/images/placeholder-building.svg';"/>
                                </c:otherwise>
                            </c:choose>
                        </c:when>
                        <c:otherwise>
                            <img src="https://via.placeholder.com/1280x320?text=Appartement" alt="Appartement" class="w-full h-80 object-cover brightness-90 group-hover:brightness-110 transition"/>
                        </c:otherwise>
                    </c:choose>
                    <c:if test="${appartement.nouveau}">
                        <div class="badge">Nouveau</div>
                    </c:if>
                    <div class="absolute bottom-0 left-0 right-0 bg-gradient-to-t from-black/70 to-transparent p-6 text-white">
                        <h3 class="text-2xl font-bold">${appartement.immeuble.nom} - ${appartement.numero}</h3>
                        <p class="text-sm"><i class="fa-solid fa-location-dot"></i> ${appartement.immeuble.adresse}</p>
                        <div class="flex justify-between items-center mt-2">
                            <p class="font-semibold text-green-400">${appartement.loyer} FCFA / mois</p>
                            <a href="${pageContext.request.contextPath}/appartements/details?id=${appartement.id}" class="px-4 py-2 bg-blue-600 hover:bg-blue-700 rounded shadow transition">Voir détails</a>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
        <button id="prevBtn" class="absolute top-1/2 left-2 -translate-y-1/2 bg-white/70 rounded-full p-3 hover:bg-white transition"><i class="fa-solid fa-chevron-left"></i></button>
        <button id="nextBtn" class="absolute top-1/2 right-2 -translate-y-1/2 bg-white/70 rounded-full p-3 hover:bg-white transition"><i class="fa-solid fa-chevron-right"></i></button>
    </div>
    <div class="text-center mt-8">
        <a href="${pageContext.request.contextPath}/offres" class="inline-block px-6 py-3 bg-blue-600 text-white rounded-lg hover:bg-blue-500 transition">
            Voir tous les appartements
        </a>
    </div>
</section>

<!-- Quartiers populaires -->
<section class="py-16 bg-white">
    <div class="max-w-6xl mx-auto px-6">
        <h2 class="text-3xl font-bold mb-8 text-blue-600 text-center" data-sr>Quartiers populaires à Dakar</h2>
        <div class="grid md:grid-cols-3 gap-6">
            <c:forEach var="q" items="${topQuartiers}">
                <div class="relative group overflow-hidden rounded-xl h-64" data-sr>
                    <c:choose>
                        <c:when test="${not empty q.imageImmeuble}">
                            <c:choose>
                                <c:when test="${fn:contains(q.imageImmeuble, '/')}">
                                    <img src="${pageContext.request.contextPath}/${q.imageImmeuble}" alt="${q.nom}" class="w-full h-full object-cover group-hover:scale-110 transition duration-700">
                                </c:when>
                                <c:otherwise>
                                    <img src="${pageContext.request.contextPath}/uploads/immeubles/${q.imageImmeuble}" alt="${q.nom}" class="w-full h-full object-cover group-hover:scale-110 transition duration-700">
                                </c:otherwise>
                            </c:choose>
                        </c:when>
                        <c:otherwise>
                            <img src="${pageContext.request.contextPath}/images/placeholder-building.svg" alt="${q.nom}" class="w-full h-full object-cover group-hover:scale-110 transition duration-700">
                        </c:otherwise>
                    </c:choose>
                    <a href="${q.link}" class="absolute inset-0 bg-black/40 flex items-end">
                        <div class="p-6 text-white w-full">
                            <h3 class="text-xl font-bold text-white capitalize">${q.nom}</h3>
                            <p class="text-sm">${q.countAppartements} appartements disponibles</p>
                        </div>
                    </a>
                </div>
            </c:forEach>
        </div>
        <div class="text-center mt-8">
            <a href="${pageContext.request.contextPath}/quartiers" class="inline-block px-6 py-3 bg-blue-600 text-white rounded-lg hover:bg-blue-500 transition">
                Voir tous les quartiers
            </a>
        </div>
    </div>
</section>

<!-- Avantages -->
<section class="bg-blue-50 py-16">
    <div class="max-w-6xl mx-auto px-6">
        <h2 class="text-3xl font-bold mb-8 text-center text-blue-600" data-sr>Pourquoi choisir Location Immobilière ?</h2>
        <div class="grid md:grid-cols-3 gap-8">
            <div class="bg-white rounded-xl shadow p-6 flex flex-col items-center text-center" data-sr>
                <div class="bg-blue-100 p-4 rounded-full mb-4">
                    <i class="fa-solid fa-building fa-2x text-blue-600"></i>
                </div>
                <h3 class="text-xl font-semibold mb-2">+100 appartements</h3>
                <p class="text-gray-600">Des appartements modernes et bien situés pour tous les budgets.</p>
            </div>
            <div class="bg-white rounded-xl shadow p-6 flex flex-col items-center text-center" data-sr>
                <div class="bg-green-100 p-4 rounded-full mb-4">
                    <i class="fa-solid fa-lock fa-2x text-green-600"></i>
                </div>
                <h3 class="text-xl font-semibold mb-2">Paiement sécurisé</h3>
                <p class="text-gray-600">Vos transactions sont protégées et sécurisées à 100%.</p>
            </div>
            <div class="bg-white rounded-xl shadow p-6 flex flex-col items-center text-center" data-sr>
                <div class="bg-red-100 p-4 rounded-full mb-4">
                    <i class="fa-solid fa-bolt fa-2x text-red-600"></i>
                </div>
                <h3 class="text-xl font-semibold mb-2">Réservation rapide</h3>
                <p class="text-gray-600">Réservez votre appartement en quelques clics, sans tracas.</p>
            </div>
        </div>
    </div>
</section>

<!-- Comment ça marche -->
<section class="bg-white py-16">
    <div class="max-w-6xl mx-auto px-6 text-center">
        <h2 class="text-3xl font-bold mb-8 text-blue-600" data-sr>Comment ça marche ?</h2>
        <div class="grid md:grid-cols-3 gap-8">
            <div class="flex flex-col items-center" data-sr>
                <div class="bg-blue-600 text-white rounded-full w-16 h-16 flex items-center justify-center mb-4 text-2xl font-bold">1</div>
                <h3 class="text-xl font-semibold mb-2">Créer un compte</h3>
                <p class="text-gray-600">Inscrivez-vous pour accéder aux appartements disponibles.</p>
            </div>
            <div class="flex flex-col items-center" data-sr>
                <div class="bg-green-600 text-white rounded-full w-16 h-16 flex items-center justify-center mb-4 text-2xl font-bold">2</div>
                <h3 class="text-xl font-semibold mb-2">Choisir un appartement</h3>
                <p class="text-gray-600">Filtrez selon vos besoins et sélectionnez l'appartement qui vous convient.</p>
            </div>
            <div class="flex flex-col items-center" data-sr>
                <div class="bg-red-600 text-white rounded-full w-16 h-16 flex items-center justify-center mb-4 text-2xl font-bold">3</div>
                <h3 class="text-xl font-semibold mb-2">Payer et recevoir le contrat</h3>
                <p class="text-gray-600">Payez en ligne ou par virement et recevez votre contrat instantanément.</p>
            </div>
        </div>
    </div>
</section>

<!-- Témoignages -->
<section class="bg-green-50 py-16">
    <div class="max-w-6xl mx-auto px-6">
        <h2 class="text-3xl font-bold mb-8 text-center text-green-600" data-sr>Ce que disent nos clients</h2>
        <div class="grid md:grid-cols-3 gap-8">
            <div class="bg-white p-6 rounded-xl shadow" data-sr>
                <div class="flex items-center mb-4">
                    <div class="w-12 h-12 bg-blue-100 rounded-full flex items-center justify-center text-blue-600 mr-3">
                        <i class="fa-solid fa-user"></i>
                    </div>
                    <div>
                        <h4 class="font-bold">Aminata S.</h4>
                        <div class="flex text-yellow-400">
                            <i class="fa-solid fa-star"></i>
                            <i class="fa-solid fa-star"></i>
                            <i class="fa-solid fa-star"></i>
                            <i class="fa-solid fa-star"></i>
                            <i class="fa-solid fa-star"></i>
                        </div>
                    </div>
                </div>
                <p class="text-gray-600">"Appartement très propre et gérant réactif. Je recommande !"</p>
            </div>
            <div class="bg-white p-6 rounded-xl shadow" data-sr>
                <div class="flex items-center mb-4">
                    <div class="w-12 h-12 bg-green-100 rounded-full flex items-center justify-center text-green-600 mr-3">
                        <i class="fa-solid fa-user"></i>
                    </div>
                    <div>
                        <h4 class="font-bold">Moussa D.</h4>
                        <div class="flex text-yellow-400">
                            <i class="fa-solid fa-star"></i>
                            <i class="fa-solid fa-star"></i>
                            <i class="fa-solid fa-star"></i>
                            <i class="fa-solid fa-star"></i>
                            <i class="fa-solid fa-star"></i>
                        </div>
                    </div>
                </div>
                <p class="text-gray-600">"Paiement sécurisé et rapide, tout s'est fait en ligne."</p>
            </div>
            <div class="bg-white p-6 rounded-xl shadow" data-sr>
                <div class="flex items-center mb-4">
                    <div class="w-12 h-12 bg-purple-100 rounded-full flex items-center justify-center text-purple-600 mr-3">
                        <i class="fa-solid fa-user"></i>
                    </div>
                    <div>
                        <h4 class="font-bold">Fatou B.</h4>
                        <div class="flex text-yellow-400">
                            <i class="fa-solid fa-star"></i>
                            <i class="fa-solid fa-star"></i>
                            <i class="fa-solid fa-star"></i>
                            <i class="fa-solid fa-star"></i>
                            <i class="fa-solid fa-star-half-alt"></i>
                        </div>
                    </div>
                </div>
                <p class="text-gray-600">"Appartement très bien situé, calme et pratique."</p>
            </div>
        </div>
    </div>
</section>

<!-- FAQ -->
<section class="py-16 bg-gray-50">
    <div class="max-w-4xl mx-auto px-6">
        <h2 class="text-3xl font-bold mb-8 text-blue-600 text-center" data-sr>Questions fréquentes</h2>
        <div class="space-y-4">
            <div class="bg-white rounded-xl shadow p-6" data-sr>
                <h3 class="text-xl font-semibold mb-2 flex justify-between items-center cursor-pointer" onclick="toggleFAQ(1)">
                    Comment réserver un appartement ?
                    <i class="fa-solid fa-chevron-down text-blue-600"></i>
                </h3>
                <p class="text-gray-600 mt-2 hidden" id="faq-1">
                    La réservation se fait en 3 étapes simples : création de compte, sélection de l'appartement et paiement sécurisé. Vous recevrez ensuite votre contrat par email.
                </p>
            </div>
            <div class="bg-white rounded-xl shadow p-6" data-sr>
                <h3 class="text-xl font-semibold mb-2 flex justify-between items-center cursor-pointer" onclick="toggleFAQ(2)">
                    Quels sont les modes de paiement acceptés ?
                    <i class="fa-solid fa-chevron-down text-blue-600"></i>
                </h3>
                <p class="text-gray-600 mt-2 hidden" id="faq-2">
                    Nous acceptons les cartes bancaires (Visa, Mastercard), les virements bancaires et les paiements mobiles (Orange Money, Free Money).
                </p>
            </div>
            <div class="bg-white rounded-xl shadow p-6" data-sr>
                <h3 class="text-xl font-semibold mb-2 flex justify-between items-center cursor-pointer" onclick="toggleFAQ(3)">
                    Puis-je visiter l'appartement avant de réserver ?
                    <i class="fa-solid fa-chevron-down text-blue-600"></i>
                </h3>
                <p class="text-gray-600 mt-2 hidden" id="faq-3">
                    Oui, nous proposons des visites virtuelles pour tous nos appartements. Sur demande, une visite physique peut être organisée.
                </p>
            </div>
            <div class="bg-white rounded-xl shadow p-6" data-sr>
                <h3 class="text-xl font-semibold mb-2 flex justify-between items-center cursor-pointer" onclick="toggleFAQ(4)">
                    Y a-t-il des frais supplémentaires ?
                    <i class="fa-solid fa-chevron-down text-blue-600"></i>
                </h3>
                <p class="text-gray-600 mt-2 hidden" id="faq-4">
                    Non, le prix affiché est le prix final. Aucun frais supplémentaire n'est appliqué.
                </p>
            </div>
        </div>
    </div>
</section>

<!-- Newsletter -->
<section class="py-16 bg-blue-600 text-white">
    <div class="max-w-4xl mx-auto px-6 text-center">
        <h2 class="text-3xl font-bold mb-4" data-sr>Restez informé</h2>
        <p class="mb-6 text-blue-100" data-sr>Inscrivez-vous à notre newsletter pour recevoir nos nouvelles offres en exclusivité.</p>
        <form class="flex flex-col md:flex-row gap-3 justify-center" data-sr>
            <input type="email" placeholder="Votre email" class="px-4 py-3 rounded border-0 text-gray-800 w-full md:w-1/2">
            <button type="submit" class="px-6 py-3 bg-white text-blue-600 font-semibold rounded hover:bg-gray-100 transition">
                S'inscrire
            </button>
        </form>
    </div>
</section>

<!-- CTA final -->
<section class="py-16 bg-gradient-to-r from-blue-500 to-purple-600 text-white">
    <div class="max-w-4xl mx-auto px-6 text-center">
        <h2 class="text-3xl font-bold mb-4" data-sr>Prêt à trouver votre appartement idéal ?</h2>
        <p class="mb-8 text-lg">Rejoignez des milliers de clients satisfaits et trouvez votre nouveau chez-vous aujourd'hui.</p>
        <div class="flex flex-col md:flex-row gap-4 justify-center">
            <a href="${pageContext.request.contextPath}/offres" class="px-6 py-3 bg-white text-blue-600 font-semibold rounded hover:bg-gray-100 transition">
                Voir les appartements
            </a>
            <a href="${pageContext.request.contextPath}/contact" class="px-6 py-3 border-2 border-white text-white font-semibold rounded hover:bg-white/10 transition">
                Nous contacter
            </a>
        </div>
    </div>
</section>

<!-- Footer -->
<footer class="bg-gray-900 text-white py-12">
    <div class="max-w-6xl mx-auto px-6">
        <div class="grid md:grid-cols-4 gap-8">
            <div>
                <h3 class="text-xl font-bold mb-4 text-blue-400">M LO Makhmadane</h3>
                <p class="text-gray-400">Gestion simple et sécurisée de vos locations à Dakar.</p>
                <div class="flex gap-4 mt-4">
                    <a href="#" class="hover:text-blue-400"><i class="fab fa-facebook fa-lg"></i></a>
                    <a href="#" class="hover:text-green-400"><i class="fab fa-twitter fa-lg"></i></a>
                    <a href="#" class="hover:text-red-400"><i class="fab fa-instagram fa-lg"></i></a>
                </div>
            </div>
            <div>
                <h4 class="text-lg font-semibold mb-4">Liens rapides</h4>
                <ul class="space-y-2">
                    <li><a href="${pageContext.request.contextPath}/" class="text-gray-400 hover:text-white">Accueil</a></li>
                    <li><a href="${pageContext.request.contextPath}/immeubles" class="text-gray-400 hover:text-white">Appartements</a></li>
                    <li><a href="${pageContext.request.contextPath}/quartiers" class="text-gray-400 hover:text-white">Quartiers</a></li>
                    <li><a href="${pageContext.request.contextPath}/about" class="text-gray-400 hover:text-white">À propos</a></li>
                </ul>
            </div>
            <div>
                <h4 class="text-lg font-semibold mb-4">Support</h4>
                <ul class="space-y-2">
                    <li><a href="${pageContext.request.contextPath}/faq" class="text-gray-400 hover:text-white">FAQ</a></li>
                    <li><a href="${pageContext.request.contextPath}/contact" class="text-gray-400 hover:text-white">Contact</a></li>
                    <li><a href="${pageContext.request.contextPath}/conditions" class="text-gray-400 hover:text-white">Conditions</a></li>
                    <li><a href="${pageContext.request.contextPath}/privacy" class="text-gray-400 hover:text-white">Confidentialité</a></li>
                </ul>
            </div>
            <div>
                <h4 class="text-lg font-semibold mb-4">Contact</h4>
                <ul class="space-y-2 text-gray-400">
                    <li><i class="fa-solid fa-location-dot mr-2"></i> Dakar, Sénégal</li>
                    <li><i class="fa-solid fa-phone mr-2"></i> +221 33 123 45 67</li>
                    <li><i class="fa-solid fa-envelope mr-2"></i> contact@mlomakhmadane.sn</li>
                </ul>
            </div>
        </div>
        <div class="border-t border-gray-800 mt-8 pt-8 text-center text-gray-400 text-sm">
            &copy; 2025 location immobiliere. Tous droits réservés.
        </div>
    </div>
</footer>

<!-- CTA flottant -->
<a href="${pageContext.request.contextPath}/inscription"
   class="fixed bottom-5 right-5 bg-green-600 text-white px-5 py-3 rounded-full shadow-lg hover:bg-green-500 transition pulse-button z-50">
    <i class="fa-solid fa-calendar-check mr-2"></i> Réservez maintenant
</a>

<!-- Scripts -->
<script>
    // Carrousel
    const track = document.getElementById('carouselTrack');
    const prevBtn = document.getElementById('prevBtn');
    const nextBtn = document.getElementById('nextBtn');
    let index = 0;
    const total = track.children.length;
    function showSlide(i){
        index = (i + total) % total;
        track.style.transform = `translateX(-${index * 100}%)`;
    }
    prevBtn.addEventListener('click', () => showSlide(index - 1));
    nextBtn.addEventListener('click', () => showSlide(index + 1));

    // Animations scroll
    ScrollReveal().reveal('[data-sr]', { distance: '50px', duration: 1000, easing: 'ease-out', origin: 'bottom', interval: 150 });

    // Fonction pour la FAQ
    function toggleFAQ(id) {
        const answer = document.getElementById('faq-' + id);
        const icon = document.querySelector(`[onclick="toggleFAQ(${id})"] i`);

        if (answer.classList.contains('hidden')) {
            answer.classList.remove('hidden');
            icon.classList.remove('fa-chevron-down');
            icon.classList.add('fa-chevron-up');
        } else {
            answer.classList.add('hidden');
            icon.classList.remove('fa-chevron-up');
            icon.classList.add('fa-chevron-down');
        }
    }

    // Animation de compteur pour les statistiques
    function animateCounter() {
        const counters = document.querySelectorAll('.stats-counter');
        const speed = 200;

        counters.forEach(counter => {
            const target = +counter.innerText;
            const count = +counter.innerText;
            const increment = Math.ceil(target / speed);

            let current = 0;
            const updateCount = () => {
                if (current < target) {
                    current += increment;
                    counter.innerText = current;
                    setTimeout(updateCount, 1);
                } else {
                    counter.innerText = target;
                }
            };
            updateCount();
        });
    }

    // Détecter quand la section statistiques est visible
    const observer = new IntersectionObserver((entries) => {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                animateCounter();
                observer.unobserve(entry.target);
            }
        });
    }, { threshold: 0.5 });

    // Observer la section statistiques
    const statsSection = document.querySelector('.stats-section');
    if (statsSection) {
        observer.observe(statsSection);
    }

    // Navigation fluide
    document.querySelectorAll('a[href^="#"]').forEach(anchor => {
        anchor.addEventListener('click', function (e) {
            e.preventDefault();
            const target = document.querySelector(this.getAttribute('href'));
            if (target) {
                target.scrollIntoView({
                    behavior: 'smooth',
                    block: 'start'
                });
            }
        });
    });
</script>

</body>
</html>