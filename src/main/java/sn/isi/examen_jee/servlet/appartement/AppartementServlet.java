package sn.isi.examen_jee.servlet.appartement;


import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import sn.isi.examen_jee.dao.AppartementDAO;
import sn.isi.examen_jee.dao.ImmeubleDAO;
import sn.isi.examen_jee.model.Appartement;
import sn.isi.examen_jee.model.Immeuble;

import java.io.File;
import java.io.IOException;
import java.util.List;
import java.util.UUID;

@WebServlet("/admin/appartements")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024, // 1MB
        maxFileSize = 5 * 1024 * 1024,   // 5MB
        maxRequestSize = 10 * 1024 * 1024 // 10MB
)
public class AppartementServlet extends HttpServlet {

    private AppartementDAO appartementDAO;
    private ImmeubleDAO immeubleDAO;

    @Override
    public void init() {
        appartementDAO = new AppartementDAO();
        immeubleDAO = new ImmeubleDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null) action = "list";

        switch (action) {
            case "new":
                req.setAttribute("immeubles", immeubleDAO.findAll());
                req.getRequestDispatcher("/WEB-INF/views/admin/appartements/appartement-form.jsp").forward(req, resp);
                break;

            case "edit":
                Long id = Long.parseLong(req.getParameter("id"));
                Appartement app = appartementDAO.findById(id);
                req.setAttribute("appartement", app);
                req.setAttribute("immeubles", immeubleDAO.findAll());
                req.getRequestDispatcher("/WEB-INF/views/admin/appartements/appartement-form.jsp").forward(req, resp);
                break;

            case "details":
                Long detailId = Long.parseLong(req.getParameter("id"));
                Appartement detailApp = appartementDAO.findById(detailId);
                req.setAttribute("appartement", detailApp);
                req.getRequestDispatcher("/WEB-INF/views/admin/appartements/appartement-details.jsp").forward(req, resp);
                break;

            case "delete":
                Long deleteId = Long.parseLong(req.getParameter("id"));
                appartementDAO.delete(deleteId);
                resp.sendRedirect(req.getContextPath() + "/admin/appartements");
                break;

            default:
                List<Appartement> appartements = appartementDAO.findAll();
                req.setAttribute("appartements", appartements);
                req.getRequestDispatcher("/WEB-INF/views/admin/appartements/appartements.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");

        Long id = req.getParameter("id") != null && !req.getParameter("id").isEmpty()
                ? Long.parseLong(req.getParameter("id"))
                : null;

        String numero = req.getParameter("numero");
        double superficie = parseDoubleSafe(req.getParameter("superficie"));
        int nbChambres = parseIntSafe(req.getParameter("nbChambres"));
        double loyer = parseDoubleSafe(req.getParameter("loyer"));
        String statut = req.getParameter("statut");

        Long immeubleId = parseLongSafe(req.getParameter("immeubleId"));
        Immeuble immeuble = immeubleDAO.findById(immeubleId);

        Appartement appartement = (id != null) ? appartementDAO.findById(id) : new Appartement();
        appartement.setNumero(numero);
        appartement.setSuperficie(superficie);
        appartement.setNbChambres(nbChambres);
        appartement.setLoyer(loyer);
        appartement.setStatut(statut);
        appartement.setImmeuble(immeuble);

        // Gestion upload image
        Part filePart = req.getPart("image");
        if (filePart != null && filePart.getSize() > 0) {
            String fileName = UUID.randomUUID() + "_" + filePart.getSubmittedFileName();
            String uploadPath = getServletContext().getRealPath("/uploads/appartements");
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdirs();
            filePart.write(uploadPath + File.separator + fileName);
            appartement.setImage(fileName);
        }

        if (id == null) {
            appartementDAO.save(appartement);
        } else {
            appartementDAO.update(appartement);
        }

        resp.sendRedirect(req.getContextPath() + "/admin/appartements");
    }

    private double parseDoubleSafe(String val) {
        try {
            return (val != null && !val.trim().isEmpty()) ? Double.parseDouble(val) : 0;
        } catch (NumberFormatException e) {
            return 0;
        }
    }

    private int parseIntSafe(String val) {
        try {
            return (val != null && !val.trim().isEmpty()) ? Integer.parseInt(val) : 0;
        } catch (NumberFormatException e) {
            return 0;
        }
    }

    private Long parseLongSafe(String val) {
        try {
            return (val != null && !val.trim().isEmpty()) ? Long.parseLong(val) : null;
        } catch (NumberFormatException e) {
            return null;
        }
    }
}
