package sn.isi.examen_jee.model;


import jakarta.persistence.*;
import lombok.*;

import java.util.List;

@Entity
@Table(name = "immeubles")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Immeuble {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String nom;
    private String adresse;
    private String description;
    private String image;


    @ManyToOne
    @JoinColumn(name = "gerant_id") // FK vers l'utilisateur gérant
    private Utilisateur gerant;

    @OneToMany(mappedBy = "immeuble", cascade = CascadeType.ALL)
    private List<Appartement> appartements;
}
