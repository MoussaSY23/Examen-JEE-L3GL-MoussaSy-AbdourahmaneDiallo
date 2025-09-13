package sn.isi.examen_jee.servlet.appartement;


import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import sn.isi.examen_jee.dao.AppartementDAO;
import sn.isi.examen_jee.model.Appartement;
import sn.isi.examen_jee.model.Utilisateur;

import java.io.IOException;
import java.util.List;

@WebServlet("/gerant/appartements")
public class GerantAppartementServlet extends HttpServlet {

    private AppartementDAO appartementDAO;

    @Override
    public void init() {
        appartementDAO = new AppartementDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        // Récupérer le gérant connecté
        Utilisateur gerant = (Utilisateur) req.getSession().getAttribute("user");
        if (gerant == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        // Récupérer les appartements liés à ce gérant
        List<Appartement> appartements = appartementDAO.findByGerant(gerant.getId());
        req.setAttribute("appartements", appartements);

        // Compter les stats pour le dashboard
        long total = appartements.size();
        long nbLibres = appartements.stream().filter(a -> "LIBRE".equals(a.getStatut())).count();
        long nbLoues = appartements.stream().filter(a -> "LOUE".equals(a.getStatut())).count();
        long nbMaintenance = appartements.stream().filter(a -> "MAINTENANCE".equals(a.getStatut())).count();

        req.setAttribute("totalAppartements", total);
        req.setAttribute("nbLibres", nbLibres);
        req.setAttribute("nbLoues", nbLoues);
        req.setAttribute("nbMaintenance", nbMaintenance);

        req.getRequestDispatcher("/WEB-INF/views/admin/appartements/appartements.jsp").forward(req, resp);
    }
}
