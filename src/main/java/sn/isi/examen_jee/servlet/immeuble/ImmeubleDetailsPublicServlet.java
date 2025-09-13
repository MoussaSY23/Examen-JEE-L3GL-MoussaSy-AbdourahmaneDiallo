package sn.isi.examen_jee.servlet.immeuble;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import sn.isi.examen_jee.dao.ImmeubleDAO;
import sn.isi.examen_jee.model.Immeuble;

import java.io.IOException;

@WebServlet("/immeubles/details")
public class ImmeubleDetailsPublicServlet extends HttpServlet {
    private ImmeubleDAO immeubleDAO;

    @Override
    public void init() {
        immeubleDAO = new ImmeubleDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idParam = req.getParameter("id");
        Long id = null;
        try { id = Long.parseLong(idParam); } catch (Exception ignored) {}
        if (id == null) {
            resp.sendRedirect(req.getContextPath() + "/");
            return;
        }
        Immeuble immeuble = immeubleDAO.findByIdWithAppartements(id);
        if (immeuble == null) {
            resp.sendRedirect(req.getContextPath() + "/");
            return;
        }
        req.setAttribute("immeuble", immeuble);
        req.getRequestDispatcher("/WEB-INF/views/locataire/immeuble-details.jsp").forward(req, resp);
    }
}
