<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Paiement - M LO Makhmadane</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>
</head>
<body class="bg-gray-100 font-sans">

<%@ include file="/WEB-INF/views/includes/navbar.jsp" %>

<section class="max-w-6xl mx-auto mt-10 px-4">
    <!-- Messages de feedback -->
    <c:if test="${not empty param.success}">
        <div class="mb-4 rounded-lg bg-green-50 text-green-800 border border-green-200 px-4 py-3">
            <i class="fa-solid fa-check-circle mr-2"></i>Votre paiement a été enregistré avec succès.
        </div>
    </c:if>
    <c:if test="${not empty param.error}">
        <div class="mb-4 rounded-lg bg-red-50 text-red-800 border border-red-200 px-4 py-3">
            <i class="fa-solid fa-circle-exclamation mr-2"></i>${param.error}
        </div>
    </c:if>

    <div class="grid md:grid-cols-2 gap-6">
        <!-- Colonne gauche: Récapitulatif -->
        <div class="bg-white rounded-xl shadow-md overflow-hidden">
            <div class="px-6 py-5 border-b">
                <h1 class="text-2xl font-bold text-gray-800">Récapitulatif du contrat</h1>
                <p class="text-sm text-gray-500">Vérifiez les informations avant de procéder au paiement.</p>
            </div>
            <div class="p-6 space-y-4">
                <div class="flex items-start gap-4">
                    <c:choose>
                        <c:when test="${not empty location.appartement.image}">
                            <c:set var="imgVal" value="${location.appartement.image}"/>
                            <c:choose>
                                <c:when test="${fn:startsWith(imgVal,'http://') or fn:startsWith(imgVal,'https://')}">
                                    <img src="${imgVal}" alt="Appartement" class="w-28 h-28 object-cover rounded">
                                </c:when>
                                <c:when test="${fn:startsWith(imgVal,'/uploads/')}">
                                    <img src="${pageContext.request.contextPath}${imgVal}" alt="Appartement" class="w-28 h-28 object-cover rounded">
                                </c:when>
                                <c:when test="${fn:startsWith(imgVal,'uploads/')}">
                                    <img src="${pageContext.request.contextPath}/${imgVal}" alt="Appartement" class="w-28 h-28 object-cover rounded">
                                </c:when>
                                <c:when test="${fn:startsWith(imgVal,'/')}">
                                    <img src="${pageContext.request.contextPath}${imgVal}" alt="Appartement" class="w-28 h-28 object-cover rounded">
                                </c:when>
                                <c:otherwise>
                                    <img src="${pageContext.request.contextPath}/uploads/appartements/${imgVal}" alt="Appartement" class="w-28 h-28 object-cover rounded">
                                </c:otherwise>
                            </c:choose>
                        </c:when>
                        <c:otherwise>
                            <img src="https://via.placeholder.com/112x112?text=Appartement" alt="Appartement" class="w-28 h-28 object-cover rounded">
                        </c:otherwise>
                    </c:choose>
                    <div class="flex-1">
                        <h2 class="text-lg font-semibold">Appartement ${location.appartement.numero}</h2>
                        <p class="text-gray-600"><i class="fa-solid fa-building"></i> ${location.appartement.immeuble.nom}</p>
                        <p class="text-gray-600"><i class="fa-solid fa-location-dot"></i> ${location.appartement.immeuble.adresse}</p>
                        <p class="text-gray-500 text-sm mt-1"><i class="fa-solid fa-calendar-days"></i> Du ${location.dateDebut} au ${location.dateFin}</p>
                    </div>
                </div>

                <div class="bg-gray-50 rounded-lg p-4">
                    <div class="flex justify-between text-gray-700">
                        <span>Loyer mensuel</span>
                        <span class="font-semibold">${location.montantTotal} FCFA</span>
                    </div>
                    <div class="flex justify-between text-gray-700 mt-1">
                        <span>Déjà payé ce mois</span>
                        <span class="font-semibold text-green-600">${location.montantTotal - location.soldeRestant} FCFA</span>
                    </div>
                    <div class="flex justify-between text-gray-700 mt-1">
                        <span>Solde restant</span>
                        <span class="font-semibold text-red-600">${location.soldeRestant} FCFA</span>
                    </div>
                    <div class="w-full bg-gray-200 h-2 rounded-full mt-3">
                        <div class="bg-green-500 h-2 rounded-full" style="width:${(location.montantTotal - location.soldeRestant) / location.montantTotal * 100}%"></div>
                    </div>
                </div>

                <div class="text-xs text-gray-500">En payant votre solde, vous recevez un reçu numérique sécurisé. Conservez-le pour vos dossiers.</div>
            </div>
        </div>

        <!-- Colonne droite: Paiement -->
        <div class="bg-white rounded-xl shadow-md p-6">
            <h2 class="text-xl font-bold text-gray-800 mb-4">Payer maintenant</h2>
            <form id="paymentForm" action="${pageContext.request.contextPath}/locataire/payer" method="post" class="space-y-5">
                <input type="hidden" name="locationId" value="${location.id}" />

                <!-- Montant -->
                <div>
                    <label class="block text-gray-700 mb-1">Montant à payer</label>
                    <div class="flex gap-2">
                        <input id="amountInput" type="number" name="montant" value="${location.soldeRestant}" min="1" max="${location.soldeRestant}" step="1"
                               class="w-full border rounded px-3 py-2" required/>
                        <span class="inline-flex items-center px-3 rounded border bg-gray-50 text-gray-700">FCFA</span>
                    </div>
                    <div class="flex gap-2 mt-2 text-sm">
                        <button type="button" class="quickAmt px-3 py-1 rounded border hover:bg-gray-100" data-pct="0.25">25%</button>
                        <button type="button" class="quickAmt px-3 py-1 rounded border hover:bg-gray-100" data-pct="0.50">50%</button>
                        <button type="button" class="quickAmt px-3 py-1 rounded border hover:bg-gray-100" data-pct="1.00">100%</button>
                    </div>
                    <p id="amountHint" class="text-xs text-gray-500 mt-1">Solde restant: ${location.soldeRestant} FCFA</p>
                </div>

                <!-- Mode de paiement (onglets) -->
                <div>
                    <label class="block text-gray-700 mb-2">Mode de paiement</label>
                    <div class="flex gap-2 mb-3">
                        <button type="button" class="tabBtn px-3 py-2 rounded border bg-blue-50 text-blue-700" data-target="tab-especes"><i class="fa-solid fa-money-bill-wave"></i> Espèces</button>
                        <button type="button" class="tabBtn px-3 py-2 rounded border" data-target="tab-virement"><i class="fa-solid fa-landmark"></i> Virement</button>
                        <button type="button" class="tabBtn px-3 py-2 rounded border" data-target="tab-carte"><i class="fa-solid fa-credit-card"></i> Carte</button>
                    </div>

                    <input type="hidden" name="modePaiement" id="modePaiement" value="ESPECES"/>

                    <!-- Especes -->
                    <div id="tab-especes" class="tabPane">
                        <div class="text-sm text-gray-600 bg-gray-50 rounded p-3">
                            Le paiement en espèces se fait auprès du gérant. Un reçu vous sera remis après enregistrement.
                        </div>
                    </div>

                    <!-- Virement -->
                    <div id="tab-virement" class="tabPane hidden space-y-2">
                        <div class="text-sm text-gray-600 bg-gray-50 rounded p-3">
                            Effectuez le virement avec la référence <span class="font-semibold">LOC-${location.id}</span>.
                        </div>
                        <ul class="text-sm text-gray-700 list-disc pl-5">
                            <li>Banque: Exemple Bank</li>
                            <li>IBAN: SN00 1234 5678 9012 3456 7890</li>
                            <li>BIC: EXSNXXXX</li>
                        </ul>
                    </div>

                    <!-- Carte -->
                    <div id="tab-carte" class="tabPane hidden space-y-3">
                        <div class="grid grid-cols-1 sm:grid-cols-2 gap-3">
                            <div>
                                <label class="block text-gray-700 mb-1">Numéro de carte</label>
                                <input id="cardNumber" type="text" class="w-full border rounded px-3 py-2" placeholder="1234 5678 9012 3456"/>
                                <p class="text-xs text-gray-500 mt-1">Simulation: aucun débit réel ne sera effectué.</p>
                            </div>
                            <div>
                                <label class="block text-gray-700 mb-1">Titulaire</label>
                                <input id="cardHolder" type="text" class="w-full border rounded px-3 py-2" placeholder="NOM Prénom"/>
                            </div>
                            <div>
                                <label class="block text-gray-700 mb-1">Expiration (MM/AA)</label>
                                <input id="cardExp" type="text" class="w-full border rounded px-3 py-2" placeholder="12/25"/>
                            </div>
                            <div>
                                <label class="block text-gray-700 mb-1">CVV</label>
                                <input id="cardCvv" type="text" class="w-full border rounded px-3 py-2" placeholder="123"/>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="flex items-center justify-between pt-2">
                    <a href="${pageContext.request.contextPath}/locataire/paiements" class="px-4 py-2 rounded border text-gray-700 hover:bg-gray-50">Retour</a>
                    <button id="payBtn" type="submit" class="px-5 py-2.5 rounded bg-blue-600 text-white hover:bg-blue-700 disabled:opacity-50">Payer maintenant</button>
                </div>
            </form>
        </div>
    </div>
</section>

<!-- Overlay de chargement -->
<div id="loadingOverlay" class="fixed inset-0 bg-black/40 hidden items-center justify-center z-50">
  <div class="bg-white rounded-xl shadow-lg p-6 flex items-center gap-3">
    <svg class="animate-spin h-6 w-6 text-blue-600" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24">
      <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
      <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8v4a4 4 0 00-4 4H4z"></path>
    </svg>
    <span class="text-gray-700">Traitement du paiement...</span>
  </div>
  <style>
    /* fallback si tailwind n'applique pas hidden/flex via JS */
    .hidden{ display:none; }
    .flex{ display:flex; }
  </style>
  </div>

<script>
    (function(){
        const maxSolde = Number('${location.soldeRestant}');
        const amountInput = document.getElementById('amountInput');
        const hint = document.getElementById('amountHint');
        const payBtn = document.getElementById('payBtn');
        const modeField = document.getElementById('modePaiement');
        const overlay = document.getElementById('loadingOverlay');

        function clampAmount(){
            let v = Number(amountInput.value || 0);
            if (v < 1) v = 1;
            if (v > maxSolde) v = maxSolde;
            amountInput.value = v;
            hint.textContent = 'Solde restant: ' + (maxSolde - v).toFixed(0) + ' FCFA après paiement';
            payBtn.disabled = v <= 0 || v > maxSolde;
        }
        document.querySelectorAll('.quickAmt').forEach(btn => {
            btn.addEventListener('click', () => {
                const pct = Number(btn.getAttribute('data-pct'));
                amountInput.value = Math.max(1, Math.round(maxSolde * pct));
                clampAmount();
            });
        });
        amountInput.addEventListener('input', clampAmount);
        clampAmount();

        // Onglets de paiement
        const tabBtns = document.querySelectorAll('.tabBtn');
        const panes = document.querySelectorAll('.tabPane');
        function activate(target){
            panes.forEach(p => p.classList.add('hidden'));
            const pane = document.getElementById(target);
            if (pane) pane.classList.remove('hidden');
            tabBtns.forEach(b => b.classList.remove('bg-blue-50','text-blue-700'));
            const activeBtn = Array.from(tabBtns).find(b => b.getAttribute('data-target') === target);
            if (activeBtn){ activeBtn.classList.add('bg-blue-50','text-blue-700'); }
            // Fixer modePaiement
            if (target === 'tab-especes') modeField.value = 'ESPECES';
            if (target === 'tab-virement') modeField.value = 'VIREMENT';
            if (target === 'tab-carte') modeField.value = 'CARTE';
        }
        tabBtns.forEach(b => b.addEventListener('click', () => activate(b.getAttribute('data-target'))));
        activate('tab-especes');

        // Validation et overlay
        document.getElementById('paymentForm').addEventListener('submit', function(e){
            const v = Number(amountInput.value || 0);
            if (isNaN(v) || v <= 0 || v > maxSolde){
              e.preventDefault();
              alert('Montant invalide. Maximum autorisé: ' + maxSolde + ' FCFA');
              return;
            }
            if (modeField.value === 'CARTE'){
                const num = (document.getElementById('cardNumber').value || '').replace(/\s+/g,'');
                const exp = document.getElementById('cardExp').value || '';
                const cvv = document.getElementById('cardCvv').value || '';
                if (num.length < 15 || !/^[0-9]{15,19}$/.test(num) || !/^(0[1-9]|1[0-2])\/[0-9]{2}$/.test(exp) || !/^[0-9]{3,4}$/.test(cvv)){
                    e.preventDefault();
                    alert('Veuillez renseigner des informations de carte valides (simulation).');
                    return;
                }
            }
            payBtn.disabled = true;
            overlay.classList.remove('hidden');
            overlay.classList.add('flex');
        });
    })();
</script>

    </body>
    </html>