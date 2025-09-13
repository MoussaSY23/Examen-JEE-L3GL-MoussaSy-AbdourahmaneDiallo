package sn.isi.examen_jee.model;

import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDateTime;

@Entity
@Table(name = "demandes_location")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class DemandeLocation {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private LocalDateTime dateDemande;

    private String statut; // EN_ATTENTE, ACCEPTEE, REFUSEE

    @ManyToOne
    @JoinColumn(name = "locataire_id")
    private Utilisateur locataire;

    @ManyToOne
    @JoinColumn(name = "appartement_id")
    private Appartement appartement;
}
