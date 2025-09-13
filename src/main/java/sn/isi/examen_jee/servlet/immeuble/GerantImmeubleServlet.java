package sn.isi.examen_jee.servlet.immeuble;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import sn.isi.examen_jee.dao.ImmeubleDAO;
import sn.isi.examen_jee.model.Immeuble;
import sn.isi.examen_jee.model.Utilisateur;

import java.io.IOException;
import java.util.List;

@WebServlet("/gerant/immeubles")
public class GerantImmeubleServlet extends HttpServlet {
    private ImmeubleDAO immeubleDAO;

    @Override
    public void init() {
        immeubleDAO = new ImmeubleDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Utilisateur gerant = (Utilisateur) req.getSession().getAttribute("user");

        if (gerant == null || !"GERANT".equals(gerant.getRole())) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        // ✅ Récupérer uniquement les immeubles de ce gérant
        List<Immeuble> immeubles = immeubleDAO.findByGerantId(gerant.getId());
        req.setAttribute("immeubles", immeubles);

        req.getRequestDispatcher("/WEB-INF/views/admin/immeuble/immeubles.jsp").forward(req, resp);
    }
}

