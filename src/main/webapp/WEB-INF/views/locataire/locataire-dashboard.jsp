<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page session="true" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tableau de bord Locataire</title>
    <%@ include file="/WEB-INF/views/includes/head.jspf" %>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://unpkg.com/swiper/swiper-bundle.min.css" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .swiper-container {
            width: 100%;
            padding: 30px 0 50px 0;
        }

        .swiper-slide {
            background-position: center;
            background-size: cover;
            width: 300px;
            height: 400px;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 15px 30px rgba(0, 0, 0, 0.2);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .swiper-slide:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.3);
        }

        .swiper-pagination-bullet {
            background: #fff;
            opacity: 0.6;
            width: 12px;
            height: 12px;
        }

        .swiper-pagination-bullet-active {
            background: #3b82f6;
            opacity: 1;
        }

        .swiper-button-next,
        .swiper-button-prev {
            color: #3b82f6;
            background: rgba(255, 255, 255, 0.8);
            width: 50px;
            height: 50px;
            border-radius: 50%;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.15);
        }

        .swiper-button-next:after,
        .swiper-button-prev:after {
            font-size: 20px;
            font-weight: bold;
        }

        .appartement-card {
            background: linear-gradient(to top, rgba(0,0,0,0.8) 0%, rgba(0,0,0,0.4) 50%, rgba(0,0,0,0.1) 100%);
        }

        .animate-float {
            animation: float 6s ease-in-out infinite;
        }

        @keyframes float {
            0% { transform: translateY(0px); }
            50% { transform: translateY(-20px); }
            100% { transform: translateY(0px); }
        }
    </style>
</head>
<body class="bg-gray-50 text-gray-800 font-sans">
<%@ include file="/WEB-INF/views/includes/navbar.jsp" %>

<!-- Hero Banner -->
<section class="relative bg-blue-900 text-white h-screen flex items-center justify-center">
    <img src="${pageContext.request.contextPath}/images/FUSION-ARCHITECTES-AMANJENA-DAKAR-01.jpg" alt="Bannière" class="absolute inset-0 w-full h-full object-cover opacity-40">
    <div class="relative z-10 text-center px-4 md:px-0">
        <h1 class="text-4xl md:text-6xl font-bold mb-4 animate-fade-in">Trouvez votre logement idéal</h1>
        <p class="text-lg md:text-2xl mb-6 animate-fade-in delay-200">Consultez les offres, envoyez vos demandes et suivez vos contrats facilement.</p>
        <a href="${pageContext.request.contextPath}/offres" class="bg-blue-600 hover:bg-blue-500 text-white font-semibold px-6 py-3 rounded-lg shadow-lg transition transform hover:-translate-y-1 duration-300 animate-fade-in delay-400">
            Consulter les offres
        </a>
    </div>
</section>

<!-- Comment ça marche -->
<section class="py-16 bg-gray-100">
    <div class="container mx-auto px-4">
        <h2 class="text-3xl font-bold text-center mb-12">Comment ça marche</h2>
        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-8">
            <div class="bg-white p-6 rounded-xl shadow-lg hover:shadow-xl transform hover:-translate-y-2 transition duration-300 text-center">
                <i class="fas fa-search text-blue-600 text-4xl mb-4"></i>
                <h3 class="font-semibold text-xl mb-2">Chercher un logement</h3>
                <p class="text-gray-600">Filtrez les offres selon vos besoins et votre budget.</p>
            </div>
            <div class="bg-white p-6 rounded-xl shadow-lg hover:shadow-xl transform hover:-translate-y-2 transition duration-300 text-center">
                <i class="fas fa-envelope-open-text text-blue-600 text-4xl mb-4"></i>
                <h3 class="font-semibold text-xl mb-2">Envoyer une demande</h3>
                <p class="text-gray-600">Soumettez une demande pour l'unité qui vous intéresse.</p>
            </div>
            <div class="bg-white p-6 rounded-xl shadow-lg hover:shadow-xl transform hover:-translate-y-2 transition duration-300 text-center">
                <i class="fas fa-file-contract text-blue-600 text-4xl mb-4"></i>
                <h3 class="font-semibold text-xl mb-2">Signer le contrat</h3>
                <p class="text-gray-600">Finalisez votre location en toute sécurité avec le propriétaire.</p>
            </div>
            <div class="bg-white p-6 rounded-xl shadow-lg hover:shadow-xl transform hover:-translate-y-2 transition duration-300 text-center">
                <i class="fas fa-credit-card text-blue-600 text-4xl mb-4"></i>
                <h3 class="font-semibold text-xl mb-2">Suivre vos paiements</h3>
                <p class="text-gray-600">Vérifiez l'état de vos paiements et téléchargez vos reçus.</p>
            </div>
        </div>
    </div>
</section>

<!-- Carousel des Appartements -->
<section class="py-16 bg-gradient-to-br from-blue-50 to-indigo-100">
    <div class="container mx-auto px-4">
        <h2 class="text-3xl font-bold text-center mb-4">Découvrez nos appartements</h2>
        <p class="text-lg text-gray-600 text-center mb-12">Parcourez notre sélection d'appartements disponibles</p>

        <div class="swiper-container">
            <div class="swiper-wrapper">
                <c:forEach var="appartement" items="${appartements}">
                    <div class="swiper-slide">
                        <div class="relative w-full h-full">
                            <img src="${ctx}/uploads/appartements/${appartement.image}"
                                 alt="Appartement ${appartement.numero}"
                                 class="w-full h-full object-cover absolute inset-0">
                            <div class="appartement-card absolute inset-0 flex flex-col justify-end p-6 text-white">
                                <h3 class="text-2xl font-bold mb-2">Appartement ${appartement.numero}</h3>
                                <div class="flex items-center mb-2">
                                    <i class="fas fa-building mr-2"></i>
                                    <span>${appartement.immeuble.nom}</span>
                                </div>
                                <div class="flex items-center mb-2">
                                    <i class="fas fa-ruler-combined mr-2"></i>
                                    <span>${appartement.superficie} m²</span>
                                </div>
                                <div class="flex items-center mb-2">
                                    <i class="fas fa-bed mr-2"></i>
                                    <span>${appartement.nbChambres} chambre(s)</span>
                                </div>
                                <div class="flex items-center mb-4">
                                    <i class="fas fa-tag mr-2"></i>
                                    <span class="text-xl font-bold">${appartement.loyer} FCFA / mois</span>
                                </div>
                                <div class="mb-4">
                                        <span class="inline-block bg-blue-500 text-xs font-semibold px-3 py-1 rounded-full">
                                                ${appartement.statut}
                                        </span>
                                </div>
                                <a href="${ctx}/offres?appartement=${appartement.id}"
                                   class="inline-block w-full bg-blue-600 hover:bg-blue-500 text-white text-center font-semibold px-4 py-2 rounded-lg transition duration-300 transform hover:scale-105">
                                    Voir détails
                                </a>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>

            <!-- Navigation buttons -->
            <div class="swiper-button-next"></div>
            <div class="swiper-button-prev"></div>

            <!-- Pagination -->
            <div class="swiper-pagination"></div>
        </div>
    </div>
</section>

<!-- Offres récentes -->
<section class="py-16">
    <div class="container mx-auto px-4">
        <h2 class="text-3xl font-bold text-center mb-12">Offres récentes</h2>
        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8">
            <!-- Exemple de carte d'offre -->
            <c:forEach var="unite" items="${offresRecentes}">
                <div class="bg-white rounded-xl shadow-lg overflow-hidden transform hover:scale-105 transition duration-300">
                    <img src="${ctx}/uploads/unites/${unite.image}" alt="${unite.nom}" class="w-full h-48 object-cover">
                    <div class="p-6">
                        <h3 class="font-semibold text-xl mb-2">${unite.nom}</h3>
                        <p class="text-gray-600 mb-2"><i class="fas fa-map-marker-alt"></i> ${unite.adresse}</p>
                        <p class="text-gray-600 mb-4"><i class="fas fa-door-open"></i> ${unite.pieces} pièces ? ${unite.superficie} m²</p>
                        <p class="font-bold text-blue-600 mb-4">${unite.loyer} FCFA / mois</p>
                        <a href="${ctx}/locataire/demande/${unite.id}" class="bg-blue-600 hover:bg-blue-500 text-white font-semibold px-4 py-2 rounded-lg shadow transition transform hover:-translate-y-1 duration-300">
                            Envoyer une demande
                        </a>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
</section>

<!-- Call-to-action final -->
<section class="py-16 bg-blue-600 text-white text-center">
    <h2 class="text-3xl md:text-4xl font-bold mb-6">Prêt à trouver votre logement idéal ?</h2>
    <a href="${ctx}/register" class="bg-yellow-400 hover:bg-yellow-300 text-blue-900 font-bold px-8 py-4 rounded-lg shadow-lg transition transform hover:-translate-y-1 duration-300">
        Créez votre compte
    </a>
</section>

<!-- Scripts -->
<script src="https://unpkg.com/swiper/swiper-bundle.min.js"></script>
<script>
    document.addEventListener('DOMContentLoaded', function() {
        // Initialize Swiper
        const swiper = new Swiper('.swiper-container', {
            loop: true,
            autoplay: {
                delay: 5000,
                disableOnInteraction: false,
            },
            navigation: {
                nextEl: '.swiper-button-next',
                prevEl: '.swiper-button-prev',
            },
            pagination: {
                el: '.swiper-pagination',
                clickable: true,
            },
            breakpoints: {
                320: {
                    slidesPerView: 1,
                    spaceBetween: 20
                },
                640: {
                    slidesPerView: 2,
                    spaceBetween: 30
                },
                1024: {
                    slidesPerView: 3,
                    spaceBetween: 40
                },
                1280: {
                    slidesPerView: 4,
                    spaceBetween: 50
                }
            }
        });

        // Animation for elements
        const observerOptions = {
            root: null,
            rootMargin: '0px',
            threshold: 0.1
        };

        const observer = new IntersectionObserver((entries) => {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    entry.target.classList.add('animate-float');
                }
            });
        }, observerOptions);

        // Observe all swiper slides
        document.querySelectorAll('.swiper-slide').forEach(slide => {
            observer.observe(slide);
        });
    });
</script>

<%@ include file="/WEB-INF/views/includes/footer.jsp" %>
</body>
</html>