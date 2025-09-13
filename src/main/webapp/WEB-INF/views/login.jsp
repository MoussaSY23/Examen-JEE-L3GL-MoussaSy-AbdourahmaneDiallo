<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Connexion - Location immobilière</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>
</head>
<body class="h-screen flex">

<!-- Colonne gauche : Image -->
<div class="hidden md:flex w-1/2 relative">
    <img src="${pageContext.request.contextPath}/images/images.jpeg" alt="Appartements Dakar"
         class="w-full h-full object-cover"/>
    <!-- Overlay bleu -->
    <div class="absolute inset-0 bg-blue-900/60 flex items-center justify-center">
        <h1 class="text-white text-4xl md:text-5xl font-bold text-center px-6 leading-tight">
            Bienvenue sur <span class="text-green-400">M Location immobiliere</span><br>
            Trouvez votre appartement idéal
        </h1>
    </div>
</div>

<!-- Colonne droite : Formulaire -->
<div class="w-full md:w-1/2 flex items-center justify-center bg-gray-50">
    <div class="bg-white rounded-2xl shadow-xl p-8 w-full max-w-md">
        <h2 class="text-3xl font-bold text-blue-600 mb-6 text-center">Connexion</h2>

        <c:if test="${not empty error}">
            <div class="bg-red-100 text-red-700 px-4 py-2 rounded mb-4 text-sm">${error}</div>
        </c:if>

        <form action="${pageContext.request.contextPath}/login" method="post" class="space-y-5">
            <div class="relative">
                <i class="fa-solid fa-envelope absolute left-3 top-3 text-gray-400"></i>
                <input type="email" id="email" name="email" placeholder="Votre email"
                       class="pl-10 pr-3 py-2 w-full border rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500" required>
            </div>

            <div class="relative">
                <i class="fa-solid fa-lock absolute left-3 top-3 text-gray-400"></i>
                <input type="password" id="password" name="password" placeholder="Votre mot de passe"
                       class="pl-10 pr-3 py-2 w-full border rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500" required>
            </div>

            <button type="submit"
                    class="w-full bg-blue-600 text-white py-2 rounded-lg font-semibold hover:bg-blue-700 transition">
                Se connecter
            </button>
        </form>

        <p class="mt-6 text-center text-gray-600 text-sm">
            Pas encore inscrit ?
            <a href="${pageContext.request.contextPath}/register"
               class="text-green-600 font-semibold hover:underline">Créer un compte</a>
        </p>
    </div>
</div>

</body>
</html>
