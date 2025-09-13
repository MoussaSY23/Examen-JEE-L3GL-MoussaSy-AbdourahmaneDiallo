package sn.isi.examen_jee.model;

import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDate;

@Entity
@Table(name = "paiements")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Paiement {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private LocalDate datePaiement;
    private double montant;
    private String modePaiement; // ESPECES, VIREMENT, CARTE

    @ManyToOne
    @JoinColumn(name = "location_id")
    private Location location;
}

