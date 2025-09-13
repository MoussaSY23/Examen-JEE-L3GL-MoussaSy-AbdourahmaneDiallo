<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Inscription - Location Immobilière</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>
    <style>
        .gradient-bg {
            background: linear-gradient(135deg, #1e40af 0%, #3b82f6 50%, #60a5fa 100%);
        }

        .glass-effect {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.2);
        }

        .floating-animation {
            animation: float 6s ease-in-out infinite;
        }

        @keyframes float {
            0%, 100% { transform: translateY(0px); }
            50% { transform: translateY(-20px); }
        }

        .input-group {
            position: relative;
        }

        .input-group input:focus + .input-icon {
            color: #3b82f6;
        }

        .input-icon {
            position: absolute;
            left: 12px;
            top: 50%;
            transform: translateY(-50%);
            color: #6b7280;
            transition: color 0.3s ease;
        }

        .input-with-icon {
            padding-left: 2.5rem;
        }

        .progress-bar {
            height: 4px;
            background: #e5e7eb;
            border-radius: 2px;
            overflow: hidden;
        }

        .progress-fill {
            height: 100%;
            background: linear-gradient(90deg, #3b82f6, #1d4ed8);
            border-radius: 2px;
            transition: width 0.3s ease;
        }

        .strength-text {
            font-size: 0.75rem;
            margin-top: 0.25rem;
        }
    </style>
</head>
<body class="min-h-screen gradient-bg font-sans">


<div class="flex flex-col lg:flex-row min-h-screen pt-16">
    <!-- Partie visuelle gauche - Améliorée -->
    <div class="lg:w-1/2 flex flex-col items-center justify-center p-10 relative overflow-hidden">
        <!-- Éléments décoratifs flottants -->
        <div class="absolute top-20 left-10 w-20 h-20 bg-white bg-opacity-20 rounded-full floating-animation"></div>
        <div class="absolute bottom-20 right-10 w-16 h-16 bg-white bg-opacity-15 rounded-full floating-animation" style="animation-delay: -2s;"></div>
        <div class="absolute top-1/2 left-20 w-12 h-12 bg-white bg-opacity-10 rounded-full floating-animation" style="animation-delay: -4s;"></div>

        <div class="text-center z-10 relative">
            <div class="mb-6">
                <i class="fas fa-home text-6xl text-white mb-4 opacity-90"></i>
            </div>
            <h1 class="text-5xl lg:text-6xl font-bold mb-6 text-white leading-tight">
                Bienvenue dans votre
                <span class="block text-yellow-300">nouvelle aventure !</span>
            </h1>
            <p class="mb-8 text-xl text-blue-100 max-w-md mx-auto leading-relaxed">
                Rejoignez notre communauté et découvrez des milliers de logements qui n'attendent que vous.
            </p>

            <!-- Stats ou features -->
            <div class="grid grid-cols-3 gap-4 mt-8">
                <div class="text-center">
                    <div class="text-2xl font-bold text-white">10K+</div>
                    <div class="text-sm text-blue-200">Logements</div>
                </div>
                <div class="text-center">
                    <div class="text-2xl font-bold text-white">5★</div>
                    <div class="text-sm text-blue-200">Satisfaction</div>
                </div>
                <div class="text-center">
                    <div class="text-2xl font-bold text-white">24/7</div>
                    <div class="text-sm text-blue-200">Support</div>
                </div>
            </div>
        </div>
    </div>

    <!-- Formulaire droite - Considérablement amélioré -->
    <div class="lg:w-1/2 flex flex-col justify-center p-6 lg:p-10">
        <div class="max-w-md mx-auto w-full glass-effect rounded-2xl p-8 shadow-2xl">
            <div class="text-center mb-8">
                <h2 class="text-3xl font-bold text-gray-800 mb-2">Créer un compte</h2>
                <p class="text-gray-600">Quelques étapes simples pour commencer</p>
            </div>

            <!-- Messages d'erreur/succès améliorés -->
            <c:if test="${not empty error}">
                <div class="bg-red-50 border-l-4 border-red-500 p-4 rounded-lg mb-6">
                    <div class="flex">
                        <i class="fas fa-exclamation-triangle text-red-500 mr-3 mt-0.5"></i>
                        <div class="text-red-700">${error}</div>
                    </div>
                </div>
            </c:if>
            <c:if test="${not empty success}">
                <div class="bg-green-50 border-l-4 border-green-500 p-4 rounded-lg mb-6">
                    <div class="flex">
                        <i class="fas fa-check-circle text-green-500 mr-3 mt-0.5"></i>
                        <div class="text-green-700">${success}</div>
                    </div>
                </div>
            </c:if>

            <form action="${pageContext.request.contextPath}/register" method="post" enctype="multipart/form-data"
                  class="space-y-6">

                <!-- Nom et Prénom sur la même ligne -->
                <div class="grid grid-cols-2 gap-4">
                    <div class="input-group">
                        <i class="fas fa-user input-icon"></i>
                        <input type="text" id="nom" name="nom" placeholder="Nom"
                               class="w-full input-with-icon py-3 border border-gray-300 rounded-xl focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent transition-all duration-300"
                               required>
                    </div>
                    <div class="input-group">
                        <i class="fas fa-user input-icon"></i>
                        <input type="text" id="prenom" name="prenom" placeholder="Prénom"
                               class="w-full input-with-icon py-3 border border-gray-300 rounded-xl focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent transition-all duration-300"
                               required>
                    </div>
                </div>

                <!-- Email -->
                <div class="input-group">
                    <i class="fas fa-envelope input-icon"></i>
                    <input type="email" id="email" name="email" placeholder="Adresse email"
                           class="w-full input-with-icon py-3 border border-gray-300 rounded-xl focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent transition-all duration-300"
                           required>
                </div>

                <!-- Mot de passe avec indicateur de force -->
                <div class="input-group">
                    <i class="fas fa-lock input-icon"></i>
                    <input type="password" id="password" name="password" placeholder="Mot de passe"
                           class="w-full input-with-icon py-3 border border-gray-300 rounded-xl focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent transition-all duration-300"
                           required>
                    <button type="button" id="togglePassword" class="absolute right-3 top-1/2 transform -translate-y-1/2 text-gray-500 hover:text-blue-500">
                        <i class="fas fa-eye"></i>
                    </button>
                </div>

                <!-- Indicateur de force du mot de passe -->
                <div class="progress-bar">
                    <div id="strengthBar" class="progress-fill" style="width: 0%"></div>
                </div>
                <div id="strengthText" class="strength-text text-gray-500"></div>

                <!-- Confirmation mot de passe -->
                <div class="input-group">
                    <i class="fas fa-lock input-icon"></i>
                    <input type="password" id="confirmPassword" name="confirmPassword" placeholder="Confirmer le mot de passe"
                           class="w-full input-with-icon py-3 border border-gray-300 rounded-xl focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent transition-all duration-300"
                           required>
                </div>

                <!-- Upload de photo amélioré -->
                <div class="space-y-3">
                    <label class="block text-sm font-medium text-gray-700">Photo de profil (optionnelle)</label>
                    <div class="flex items-center space-x-4">
                        <div class="flex-shrink-0">
                            <img id="photoPreview" alt="Aperçu"
                                 class="w-16 h-16 rounded-full object-cover border-2 border-gray-200 hidden">
                            <div id="defaultAvatar" class="w-16 h-16 bg-gray-200 rounded-full flex items-center justify-center">
                                <i class="fas fa-user text-gray-400 text-xl"></i>
                            </div>
                        </div>
                        <label for="photo" class="cursor-pointer bg-gray-50 hover:bg-gray-100 px-4 py-2 rounded-lg border border-gray-300 transition-colors duration-200">
                            <i class="fas fa-camera mr-2"></i>
                            Choisir une photo
                        </label>
                        <input type="file" id="photo" name="photo" accept="image/*" class="hidden">
                    </div>
                </div>

                <input type="hidden" name="role" value="LOCATAIRE">

                <!-- Bouton d'inscription amélioré -->
                <button type="submit" id="submitBtn"
                        class="w-full bg-gradient-to-r from-blue-600 to-blue-800 hover:from-blue-700 hover:to-blue-900 text-white font-bold py-3 px-6 rounded-xl transition-all duration-300 transform hover:scale-[1.02] hover:shadow-lg flex items-center justify-center">
                    <i class="fas fa-user-plus mr-2"></i>
                    Créer mon compte
                </button>
            </form>

            <!-- Lien de connexion -->
            <div class="text-center mt-8 pt-6 border-t border-gray-200">
                <p class="text-gray-600">
                    Déjà inscrit ?
                    <a href="${pageContext.request.contextPath}/login"
                       class="text-blue-600 hover:text-blue-800 font-semibold hover:underline transition-colors duration-200">
                        Se connecter
                    </a>
                </p>
            </div>
        </div>
    </div>
</div>

<script>
    document.addEventListener('DOMContentLoaded', function () {
        // Aperçu photo de profil amélioré
        const photoInput = document.getElementById('photo');
        const photoPreview = document.getElementById('photoPreview');
        const defaultAvatar = document.getElementById('defaultAvatar');

        if (photoInput && photoPreview && defaultAvatar) {
            photoInput.addEventListener('change', function () {
                const file = this.files && this.files[0];
                if (!file) {
                    photoPreview.style.display = 'none';
                    defaultAvatar.style.display = 'flex';
                    return;
                }
                const url = URL.createObjectURL(file);
                photoPreview.src = url;
                photoPreview.style.display = 'block';
                defaultAvatar.style.display = 'none';
            });
        }

        // Toggle password visibility
        const togglePassword = document.getElementById('togglePassword');
        const passwordInput = document.getElementById('password');

        if (togglePassword && passwordInput) {
            togglePassword.addEventListener('click', function () {
                const type = passwordInput.getAttribute('type') === 'password' ? 'text' : 'password';
                passwordInput.setAttribute('type', type);
                const icon = this.querySelector('i');
                icon.classList.toggle('fa-eye');
                icon.classList.toggle('fa-eye-slash');
            });
        }

        // Indicateur de force du mot de passe
        const strengthBar = document.getElementById('strengthBar');
        const strengthText = document.getElementById('strengthText');

        if (passwordInput && strengthBar && strengthText) {
            passwordInput.addEventListener('input', function () {
                const password = this.value;
                const strength = calculatePasswordStrength(password);

                strengthBar.style.width = strength.percentage + '%';
                strengthText.textContent = strength.text;
                strengthText.className = `strength-text ${strength.colorClass}`;
            });
        }

        function calculatePasswordStrength(password) {
            let score = 0;
            let feedback = [];

            if (password.length >= 8) score += 25;
            else feedback.push('8 caractères min');

            if (/[a-z]/.test(password)) score += 25;
            else feedback.push('minuscules');

            if (/[A-Z]/.test(password)) score += 25;
            else feedback.push('majuscules');

            if (/[0-9]/.test(password) || /[^A-Za-z0-9]/.test(password)) score += 25;
            else feedback.push('chiffres/symboles');

            if (score < 25) return { percentage: score, text: 'Très faible', colorClass: 'text-red-500' };
            if (score < 50) return { percentage: score, text: 'Faible - Ajoutez: ' + feedback.join(', '), colorClass: 'text-orange-500' };
            if (score < 75) return { percentage: score, text: 'Moyen', colorClass: 'text-yellow-500' };
            if (score < 100) return { percentage: score, text: 'Fort', colorClass: 'text-blue-500' };
            return { percentage: score, text: 'Très fort', colorClass: 'text-green-500' };
        }

        // Animation du bouton de soumission
        const submitBtn = document.getElementById('submitBtn');
        if (submitBtn) {
            submitBtn.addEventListener('click', function(e) {
                const form = this.closest('form');
                if (form.checkValidity()) {
                    this.innerHTML = '<i class="fas fa-spinner fa-spin mr-2"></i>Création en cours...';
                    this.disabled = true;
                }
            });
        }
    });
</script>

</body>
</html>