<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${utilisateur != null ? "Modifier" : "Ajouter"} un utilisateur</title>
    <%@ include file="/WEB-INF/views/includes/head.jspf" %>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/dashboard.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/utilisateur-form.css">
</head>
<body>
<%@ include file="/WEB-INF/views/includes/navbar.jsp" %>

<div class="form-container">
    <h1>${utilisateur != null ? "Modifier" : "Ajouter"} un utilisateur</h1>

    <form method="post" action="${pageContext.request.contextPath}/admin/utilisateurs">
        <c:if test="${utilisateur != null}">
            <input type="hidden" name="id" value="${utilisateur.id}">
        </c:if>

        <label>Nom :</label>
        <input type="text" name="nom" value="${utilisateur != null ? utilisateur.nom : ''}" required>

        <label>Prénom :</label>
        <input type="text" name="prenom" value="${utilisateur != null ? utilisateur.prenom : ''}" required>

        <label>Email :</label>
        <input type="email" name="email" value="${utilisateur != null ? utilisateur.email : ''}" required>

        <label>Mot de passe :</label>
        <input type="password" name="password" placeholder="${utilisateur != null ? 'Laisser vide pour ne pas changer' : ''}">

        <label>Rôle :</label>
        <select name="role" required>
            <option value="ADMIN" ${utilisateur != null && utilisateur.role == 'ADMIN' ? 'selected' : ''}>Admin</option>
            <option value="GERANT" ${utilisateur != null && utilisateur.role == 'GERANT' ? 'selected' : ''}>Gérant</option>
            <option value="LOCATAIRE" ${utilisateur != null && utilisateur.role == 'LOCATAIRE' ? 'selected' : ''}>Locataire</option>
        </select>

        <button type="submit" class="btn-submit">Enregistrer</button>
    </form>
</div>
</body>
</html>
