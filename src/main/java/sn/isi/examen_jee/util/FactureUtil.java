package sn.isi.examen_jee.util;

import com.itextpdf.kernel.colors.Color;
import com.itextpdf.kernel.colors.ColorConstants;
import com.itextpdf.kernel.colors.DeviceRgb;
import com.itextpdf.kernel.geom.PageSize;
import com.itextpdf.kernel.pdf.PdfDocument;
import com.itextpdf.kernel.pdf.PdfWriter;
import com.itextpdf.kernel.pdf.canvas.draw.SolidLine;
import com.itextpdf.layout.Document;
import com.itextpdf.layout.borders.Border;
import com.itextpdf.layout.borders.SolidBorder;
import com.itextpdf.layout.element.*;
import com.itextpdf.io.image.ImageDataFactory;
import com.itextpdf.layout.properties.TextAlignment;
import com.itextpdf.layout.properties.UnitValue;
// Removed unused imports VerticalAlignment and HorizontalAlignment
import com.itextpdf.layout.properties.BorderRadius;
import com.itextpdf.kernel.font.PdfFont;
import com.itextpdf.kernel.font.PdfFontFactory;
import sn.isi.examen_jee.model.Location;

import java.io.File;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.text.DecimalFormat;

public class FactureUtil {

    // Couleurs modernes
    private static final Color PRIMARY_COLOR = new DeviceRgb(37, 99, 235);      // Bleu moderne
    private static final Color SECONDARY_COLOR = new DeviceRgb(99, 102, 241);   // Indigo
    private static final Color ACCENT_COLOR = new DeviceRgb(16, 185, 129);      // Vert success
    private static final Color BACKGROUND_COLOR = new DeviceRgb(248, 250, 252); // Gris très clair
    private static final Color TEXT_PRIMARY = new DeviceRgb(15, 23, 42);        // Gris foncé
    private static final Color TEXT_SECONDARY = new DeviceRgb(100, 116, 139);   // Gris moyen
    private static final Color BORDER_COLOR = new DeviceRgb(226, 232, 240);     // Gris clair

    private static final DecimalFormat MONEY_FORMAT = new DecimalFormat("#,###");
    private static final DateTimeFormatter DATE_FORMAT = DateTimeFormatter.ofPattern("dd/MM/yyyy");

    public static void generatePDF(Location location, String path, boolean isPreFacture) throws Exception {
        // 1. Création du writer et du document
        PdfWriter writer = new PdfWriter(path);
        PdfDocument pdf = new PdfDocument(writer);
        Document document = new Document(pdf, PageSize.A4);
        document.setMargins(40, 40, 40, 40);

        // Police par défaut
        PdfFont font = PdfFontFactory.createFont();

        // 2. En-tête avec logo et informations société
        addHeader(document, isPreFacture);

        // 3. Informations client et facture
        addClientAndInvoiceInfo(document, location, isPreFacture);

        // 4. Tableau des détails de la location
        addLocationDetails(document, location);

        // 5. Résumé financier
        addFinancialSummary(document, location);

        // 6. Conditions et notes
        addTermsAndNotes(document, isPreFacture);

        // 7. Pied de page
        addFooter(document);

        // 8. Fermer le document
        document.close();
    }

    private static void addHeader(Document document, boolean isPreFacture) throws Exception {
        // Conteneur principal de l'en-tête
        Table headerTable = new Table(UnitValue.createPercentArray(new float[]{2, 3}));
        headerTable.setWidth(UnitValue.createPercentValue(100));
        headerTable.setMarginBottom(30);

        // Logo et nom de l'entreprise
        Cell logoCell = new Cell();
        logoCell.setBorder(Border.NO_BORDER);

        // Chargement logo: priorité au classpath (resources/images/logo.png), fallback disque
        try {
            java.net.URL res = FactureUtil.class.getClassLoader().getResource("images/logo.png");
            if (res != null) {
                Image logo = new Image(ImageDataFactory.create(res));
                logo.scaleToFit(80, 80);
                logoCell.add(logo);
            } else {
                String logoPath = "src/main/resources/images/logo.png";
                File logoFile = new File(logoPath);
                if (logoFile.exists()) {
                    Image logo = new Image(ImageDataFactory.create(logoPath));
                    logo.scaleToFit(80, 80);
                    logoCell.add(logo);
                }
            }
        } catch (Exception ignore) {
            // Pas de logo disponible: OK
        }

        // Nom de l'entreprise
        Paragraph companyName = new Paragraph("IMMOBILIER PLUS")
                .setFontSize(24)
                .setBold()
                .setFontColor(PRIMARY_COLOR)
                .setMarginTop(10);
        logoCell.add(companyName);

        Paragraph companyTagline = new Paragraph("Gestion Immobilière de Prestige")
                .setFontSize(12)
                .setFontColor(TEXT_SECONDARY)
                .setItalic();
        logoCell.add(companyTagline);

        // Informations de contact
        Cell contactCell = new Cell();
        contactCell.setBorder(Border.NO_BORDER);
        contactCell.setTextAlignment(TextAlignment.RIGHT);

        Paragraph address = new Paragraph()
                .add("123 Avenue Léopold Sédar Senghor\n")
                .add("Dakar, Sénégal\n")
                .add("Tél: +221 33 123 45 67\n")
                .add("Email: contact@immobilierplus.sn\n")
                .add("Web: www.immobilierplus.sn")
                .setFontSize(11)
                .setFontColor(TEXT_SECONDARY)
                .setTextAlignment(TextAlignment.RIGHT);
        contactCell.add(address);

        headerTable.addCell(logoCell);
        headerTable.addCell(contactCell);
        document.add(headerTable);

        // Ligne de séparation
        LineSeparator separator = new LineSeparator(new SolidLine(2));
        separator.setStrokeColor(PRIMARY_COLOR);
        document.add(separator);
    }

    private static void addClientAndInvoiceInfo(Document document, Location location, boolean isPreFacture) {
        document.add(new Paragraph(" ").setMarginTop(20));

        Table infoTable = new Table(UnitValue.createPercentArray(new float[]{1, 1}));
        infoTable.setWidth(UnitValue.createPercentValue(100));

        // Informations client
        Cell clientCell = new Cell();
        clientCell.setBorder(Border.NO_BORDER);
        clientCell.setBackgroundColor(BACKGROUND_COLOR);
        clientCell.setPadding(20);
        clientCell.setBorderRadius(new BorderRadius(8));

        Paragraph clientTitle = new Paragraph("FACTURÉ À")
                .setFontSize(12)
                .setBold()
                .setFontColor(TEXT_PRIMARY)
                .setMarginBottom(10);
        clientCell.add(clientTitle);

        Paragraph clientInfo = new Paragraph()
                .add(new Text(location.getLocataire().getNom()).setBold().setFontSize(14))
                .add("\n")
                .add("Email: " + location.getLocataire().getEmail() + "\n")
                .add("Téléphone: " + (location.getLocataire().getTelephone() != null ? location.getLocataire().getTelephone() : "Non renseigné"))
                .setFontSize(11)
                .setFontColor(TEXT_PRIMARY);
        clientCell.add(clientInfo);

        // Informations facture
        Cell invoiceCell = new Cell();
        invoiceCell.setBorder(Border.NO_BORDER);
        invoiceCell.setTextAlignment(TextAlignment.RIGHT);

        Paragraph invoiceTitle = new Paragraph(isPreFacture ? "PRÉ-FACTURE" : "FACTURE")
                .setFontSize(28)
                .setBold()
                .setFontColor(PRIMARY_COLOR)
                .setTextAlignment(TextAlignment.RIGHT)
                .setMarginBottom(15);
        invoiceCell.add(invoiceTitle);

        String invoiceNumber = "INV-" + LocalDate.now().getYear() + "-" +
                String.format("%04d", location.getId());

        Table invoiceDetails = new Table(2);
        invoiceDetails.setWidth(UnitValue.createPercentValue(100));

        addInvoiceRow(invoiceDetails, "N° Facture:", invoiceNumber);
        addInvoiceRow(invoiceDetails, "Date d'émission:", LocalDate.now().format(DATE_FORMAT));
        addInvoiceRow(invoiceDetails, "Date d'échéance:", LocalDate.now().plusDays(30).format(DATE_FORMAT));
        addInvoiceRow(invoiceDetails, "Statut:", getStatusBadge(location.getStatut()));

        invoiceCell.add(invoiceDetails);

        infoTable.addCell(clientCell);
        infoTable.addCell(invoiceCell);
        document.add(infoTable);
    }

    private static void addInvoiceRow(Table table, String label, String value) {
        Cell labelCell = new Cell();
        labelCell.setBorder(Border.NO_BORDER);
        labelCell.add(new Paragraph(label).setFontSize(11).setFontColor(TEXT_SECONDARY).setBold());

        Cell valueCell = new Cell();
        valueCell.setBorder(Border.NO_BORDER);
        valueCell.setTextAlignment(TextAlignment.RIGHT);
        valueCell.add(new Paragraph(value).setFontSize(11).setFontColor(TEXT_PRIMARY));

        table.addCell(labelCell);
        table.addCell(valueCell);
    }

    private static String getStatusBadge(String status) {
        if (status == null) return "⚪ N/A";
        String s = status.toUpperCase();
        switch (s) {
            case "EN_COURS":
                return "🟡 EN COURS";
            case "TERMINE":
            case "TERMINEE":
                return "🟢 TERMINÉE";
            case "ANNULE":
            case "ANNULEE":
                return "🔴 ANNULÉE";
            case "EN_ATTENTE_PAIEMENT":
                return "🟠 EN ATTENTE DE PAIEMENT";
            default:
                return "⚪ " + s;
        }
    }

    private static void addLocationDetails(Document document, Location location) {
        document.add(new Paragraph(" ").setMarginTop(30));

        // Titre de la section
        Paragraph detailsTitle = new Paragraph("DÉTAILS DE LA LOCATION")
                .setFontSize(16)
                .setBold()
                .setFontColor(PRIMARY_COLOR)
                .setMarginBottom(15);
        document.add(detailsTitle);

        // Tableau des détails
        Table detailsTable = new Table(UnitValue.createPercentArray(new float[]{3, 2}));
        detailsTable.setWidth(UnitValue.createPercentValue(100));

        // En-tête du tableau
        Cell headerDesc = new Cell();
        headerDesc.setBackgroundColor(PRIMARY_COLOR);
        headerDesc.setFontColor(ColorConstants.WHITE);
        headerDesc.setBold();
        headerDesc.setPadding(12);
        headerDesc.add(new Paragraph("DESCRIPTION").setFontSize(12));

        Cell headerValue = new Cell();
        headerValue.setBackgroundColor(PRIMARY_COLOR);
        headerValue.setFontColor(ColorConstants.WHITE);
        headerValue.setBold();
        headerValue.setPadding(12);
        headerValue.setTextAlignment(TextAlignment.RIGHT);
        headerValue.add(new Paragraph("VALEUR").setFontSize(12));

        detailsTable.addHeaderCell(headerDesc);
        detailsTable.addHeaderCell(headerValue);

        // Lignes de détails
        addDetailRow(detailsTable, "🏠 Appartement", location.getAppartement().getNumero(), false);
        addDetailRow(detailsTable, "📐 Superficie", location.getAppartement().getSuperficie() + " m²", false);
        addDetailRow(detailsTable, "🛏️ Nombre de chambres", String.valueOf(location.getAppartement().getNbChambres()), false);

        String periode = location.getDateDebut().format(DATE_FORMAT) + " → " + location.getDateFin().format(DATE_FORMAT);
        addDetailRow(detailsTable, "📅 Période de location", periode, false);

        addDetailRow(detailsTable, "🏢 Type de bien", "Appartement résidentiel", false);

        // Ligne totale
        addDetailRow(detailsTable, "💰 MONTANT TOTAL", MONEY_FORMAT.format(location.getMontant()) + " FCFA", true);

        document.add(detailsTable);
    }

    private static void addDetailRow(Table table, String description, String value, boolean isTotal) {
        Cell descCell = new Cell();
        descCell.setBorder(new SolidBorder(BORDER_COLOR, 1));
        descCell.setPadding(12);
        if (isTotal) {
            descCell.setBackgroundColor(BACKGROUND_COLOR);
            descCell.setBold();
        }
        descCell.add(new Paragraph(description).setFontSize(11).setFontColor(TEXT_PRIMARY));

        Cell valueCell = new Cell();
        valueCell.setBorder(new SolidBorder(BORDER_COLOR, 1));
        valueCell.setPadding(12);
        valueCell.setTextAlignment(TextAlignment.RIGHT);
        if (isTotal) {
            valueCell.setBackgroundColor(BACKGROUND_COLOR);
            valueCell.setBold();
        }
        Paragraph valuePara = new Paragraph(value).setFontSize(11).setFontColor(TEXT_PRIMARY);
        if (isTotal) {
            valuePara.setFontSize(14).setFontColor(ACCENT_COLOR);
        }
        valueCell.add(valuePara);

        table.addCell(descCell);
        table.addCell(valueCell);
    }

    private static void addFinancialSummary(Document document, Location location) {
        document.add(new Paragraph(" ").setMarginTop(20));

        // Conteneur du résumé financier
        Table summaryContainer = new Table(UnitValue.createPercentArray(new float[]{1, 1}));
        summaryContainer.setWidth(UnitValue.createPercentValue(100));

        // Cellule vide à gauche
        Cell emptyCell = new Cell();
        emptyCell.setBorder(Border.NO_BORDER);

        // Résumé financier à droite
        Cell summaryCell = new Cell();
        summaryCell.setBorder(Border.NO_BORDER);

        Table financialTable = new Table(2);
        financialTable.setWidth(UnitValue.createPercentValue(100));

        // Calculs financiers
        double montantHT = location.getMontant() / 1.18; // Supposons TVA de 18%
        double tva = location.getMontant() - montantHT;

        addSummaryRow(financialTable, "Sous-total HT:", MONEY_FORMAT.format(montantHT) + " FCFA", false);
        addSummaryRow(financialTable, "TVA (18%):", MONEY_FORMAT.format(tva) + " FCFA", false);
        addSummaryRow(financialTable, "TOTAL TTC:", MONEY_FORMAT.format(location.getMontant()) + " FCFA", true);

        summaryCell.add(financialTable);

        summaryContainer.addCell(emptyCell);
        summaryContainer.addCell(summaryCell);
        document.add(summaryContainer);
    }

    private static void addSummaryRow(Table table, String label, String value, boolean isTotal) {
        Cell labelCell = new Cell();
        labelCell.setBorder(Border.NO_BORDER);
        labelCell.setTextAlignment(TextAlignment.RIGHT);
        labelCell.setPadding(5);
        Paragraph labelPara = new Paragraph(label).setFontSize(11).setFontColor(TEXT_SECONDARY);
        if (isTotal) {
            labelPara.setBold().setFontColor(TEXT_PRIMARY).setFontSize(14);
        }
        labelCell.add(labelPara);

        Cell valueCell = new Cell();
        valueCell.setBorder(Border.NO_BORDER);
        valueCell.setTextAlignment(TextAlignment.RIGHT);
        valueCell.setPadding(5);
        Paragraph valuePara = new Paragraph(value).setFontSize(11).setFontColor(TEXT_PRIMARY);
        if (isTotal) {
            valuePara.setBold().setFontColor(ACCENT_COLOR).setFontSize(16);
            valueCell.setBackgroundColor(BACKGROUND_COLOR);
            valueCell.setBorderRadius(new BorderRadius(4));
            valueCell.setPadding(10);
        }
        valueCell.add(valuePara);

        table.addCell(labelCell);
        table.addCell(valueCell);
    }

    private static void addTermsAndNotes(Document document, boolean isPreFacture) {
        document.add(new Paragraph(" ").setMarginTop(30));

        // Section des conditions
        Paragraph termsTitle = new Paragraph("CONDITIONS DE PAIEMENT")
                .setFontSize(14)
                .setBold()
                .setFontColor(PRIMARY_COLOR)
                .setMarginBottom(10);
        document.add(termsTitle);

        String termsText = isPreFacture ?
                "• Cette pré-facture est valable 30 jours\n" +
                        "• Un acompte de 50% est requis pour confirmer la réservation\n" +
                        "• Le solde sera dû à la signature du contrat de location\n" +
                        "• Paiement par virement bancaire, chèque ou espèces" :
                "• Paiement à effectuer dans les 30 jours suivant la date d'émission\n" +
                        "• Pénalités de retard : 2% par mois de retard\n" +
                        "• Paiement par virement bancaire, chèque ou espèces\n" +
                        "• Toute réclamation doit être formulée dans les 8 jours";

        Paragraph terms = new Paragraph(termsText)
                .setFontSize(10)
                .setFontColor(TEXT_SECONDARY)
                .setMarginBottom(20);
        document.add(terms);

        // Informations bancaires
        Table bankTable = new Table(UnitValue.createPercentArray(new float[]{1, 1}));
        bankTable.setWidth(UnitValue.createPercentValue(100));
        bankTable.setBackgroundColor(BACKGROUND_COLOR);
        bankTable.setPadding(15);
        bankTable.setBorderRadius(new BorderRadius(8));

        Cell bankTitleCell = new Cell(1, 2);
        bankTitleCell.setBorder(Border.NO_BORDER);
        bankTitleCell.add(new Paragraph("INFORMATIONS BANCAIRES")
                .setFontSize(12)
                .setBold()
                .setFontColor(PRIMARY_COLOR)
                .setMarginBottom(10));
        bankTable.addCell(bankTitleCell);

        addBankInfoRow(bankTable, "Banque:", "CBAO Groupe Attijariwafa Bank");
        addBankInfoRow(bankTable, "IBAN:", "SN08 SN020 01201000012345 67");
        addBankInfoRow(bankTable, "Code SWIFT:", "CBAOSNDA");
        addBankInfoRow(bankTable, "Bénéficiaire:", "IMMOBILIER PLUS SARL");

        document.add(bankTable);

        // Message de remerciement
        document.add(new Paragraph(" ").setMarginTop(20));
        Paragraph thankYou = new Paragraph("Merci de votre confiance ! 🙏")
                .setFontSize(14)
                .setFontColor(ACCENT_COLOR)
                .setBold()
                .setTextAlignment(TextAlignment.CENTER)
                .setMarginTop(20);
        document.add(thankYou);
    }

    private static void addBankInfoRow(Table table, String label, String value) {
        Cell labelCell = new Cell();
        labelCell.setBorder(Border.NO_BORDER);
        labelCell.add(new Paragraph(label).setFontSize(10).setFontColor(TEXT_SECONDARY).setBold());

        Cell valueCell = new Cell();
        valueCell.setBorder(Border.NO_BORDER);
        valueCell.add(new Paragraph(value).setFontSize(10).setFontColor(TEXT_PRIMARY));

        table.addCell(labelCell);
        table.addCell(valueCell);
    }

    private static void addFooter(Document document) {
        document.add(new Paragraph(" ").setMarginTop(30));

        // Ligne de séparation
        LineSeparator separator = new LineSeparator(new SolidLine(1));
        separator.setStrokeColor(BORDER_COLOR);
        document.add(separator);

        document.add(new Paragraph(" ").setMarginTop(10));

        // Pied de page
        Table footerTable = new Table(UnitValue.createPercentArray(new float[]{1, 1, 1}));
        footerTable.setWidth(UnitValue.createPercentValue(100));

        // Colonne 1
        Cell col1 = new Cell();
        col1.setBorder(Border.NO_BORDER);
        col1.add(new Paragraph("📧 contact@immobilierplus.sn")
                .setFontSize(9)
                .setFontColor(TEXT_SECONDARY));

        // Colonne 2
        Cell col2 = new Cell();
        col2.setBorder(Border.NO_BORDER);
        col2.setTextAlignment(TextAlignment.CENTER);
        col2.add(new Paragraph("www.immobilierplus.sn")
                .setFontSize(9)
                .setFontColor(TEXT_SECONDARY));

        // Colonne 3
        Cell col3 = new Cell();
        col3.setBorder(Border.NO_BORDER);
        col3.setTextAlignment(TextAlignment.RIGHT);
        col3.add(new Paragraph("📞 +221 33 123 45 67")
                .setFontSize(9)
                .setFontColor(TEXT_SECONDARY));

        footerTable.addCell(col1);
        footerTable.addCell(col2);
        footerTable.addCell(col3);
        document.add(footerTable);

        // Copyright
        Paragraph copyright = new Paragraph("© " + LocalDate.now().getYear() + " Immobilier Plus - Tous droits réservés")
                .setFontSize(8)
                .setFontColor(TEXT_SECONDARY)
                .setTextAlignment(TextAlignment.CENTER)
                .setMarginTop(10);
        document.add(copyright);
    }
}