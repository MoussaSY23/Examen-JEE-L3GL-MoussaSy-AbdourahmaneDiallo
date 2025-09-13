package sn.isi.examen_jee.model;

import jakarta.persistence.*;
import lombok.*;

import java.util.List;

@Entity
@Table(name = "utilisateurs")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Utilisateur {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String nom;
    private String prenom;

    @Column(unique = true, nullable = false)
    private String email;

    private String telephone;

    private String motDePasse;

    private String role; // ADMIN, GERANT, LOCATAIRE

    private String imageProfil;

    @OneToMany(mappedBy = "locataire", cascade = CascadeType.ALL)
    private List<Location> locations;

    @OneToMany(mappedBy = "destinataire", cascade = CascadeType.ALL)
    private List<Notification> notifications;
}
