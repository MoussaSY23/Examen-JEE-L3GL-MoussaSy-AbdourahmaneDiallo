package sn.isi.examen_jee.model;

import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDate;
import java.time.YearMonth;
import java.util.List;

@Entity
@Table(name = "locations")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Location {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private LocalDate dateDebut;
    private LocalDate dateFin;
    private double montant;
    private String statut; // EN_COURS, TERMINE, ANNULE

    @ManyToOne
    @JoinColumn(name = "locataire_id")
    private Utilisateur locataire;

    @ManyToOne
    @JoinColumn(name = "appartement_id")
    private Appartement appartement;

    @OneToMany(mappedBy = "location", cascade = CascadeType.ALL)
    private List<Paiement> paiements;

    // Propriétés calculées pour la vue (non persistées)
    @Transient
    public double getMontantTotal() {
        // Ici, on considère que 'montant' représente le loyer du contrat (mensuel)
        // Pour l'affichage actuel de la JSP, le "montant total" attendu correspond au loyer.
        return montant;
    }

    @Transient
    public double getSoldeRestant() {
        // Solde du mois courant = loyer - somme des paiements du mois courant
        if (paiements == null || paiements.isEmpty()) return montant;
        YearMonth now = YearMonth.now();
        double payeCeMois = paiements.stream()
                .filter(p -> p.getDatePaiement() != null && YearMonth.from(p.getDatePaiement()).equals(now))
                .mapToDouble(Paiement::getMontant)
                .sum();
        double solde = montant - payeCeMois;
        return solde > 0 ? solde : 0;
    }
}
