package sn.isi.examen_jee.model;


import jakarta.persistence.*;
import lombok.*;

import java.util.List;

@Entity
@Table(name = "appartements")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Appartement {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String numero;
    private double superficie;
    private int nbChambres;
    private double loyer;

    private String statut; // LIBRE, LOUE
    private String image;

    @ManyToOne
    @JoinColumn(name = "immeuble_id")
    private Immeuble immeuble;

    @Transient
    private boolean nouveau = false;


    @OneToMany(mappedBy = "appartement", cascade = CascadeType.ALL)
    private List<Location> locations;
}

