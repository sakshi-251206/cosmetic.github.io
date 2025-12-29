package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import java.util.Map;
import java.util.HashMap;

public final class makeup_jsp extends org.apache.jasper.runtime.HttpJspBase
    implements org.apache.jasper.runtime.JspSourceDependent {

  private static final JspFactory _jspxFactory = JspFactory.getDefaultFactory();

  private static java.util.List<String> _jspx_dependants;

  private org.glassfish.jsp.api.ResourceInjector _jspx_resourceInjector;

  public java.util.List<String> getDependants() {
    return _jspx_dependants;
  }

  public void _jspService(HttpServletRequest request, HttpServletResponse response)
        throws java.io.IOException, ServletException {

    PageContext pageContext = null;
    HttpSession session = null;
    ServletContext application = null;
    ServletConfig config = null;
    JspWriter out = null;
    Object page = this;
    JspWriter _jspx_out = null;
    PageContext _jspx_page_context = null;

    try {
      response.setContentType("text/html; charset=UTF-8");
      pageContext = _jspxFactory.getPageContext(this, request, response,
      			null, true, 8192, true);
      _jspx_page_context = pageContext;
      application = pageContext.getServletContext();
      config = pageContext.getServletConfig();
      session = pageContext.getSession();
      out = pageContext.getOut();
      _jspx_out = out;
      _jspx_resourceInjector = (org.glassfish.jsp.api.ResourceInjector) application.getAttribute("com.sun.appserv.jsp.resource.injector");

      out.write("\n");
      out.write("\n");
      out.write("<!DOCTYPE html>\n");
      out.write("<html>\n");
      out.write("<head>\n");
      out.write("    <meta charset=\"UTF-8\">\n");
      out.write("    <title>Makeup Trends | NB Beauty</title>\n");
      out.write("    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n");
      out.write("\n");
      out.write("    <style>\n");
      out.write("        body {\n");
      out.write("            margin: 0;\n");
      out.write("            font-family: Arial, sans-serif;\n");
      out.write("            background: #fff;\n");
      out.write("            color: #000;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        /* HEADER */\n");
      out.write("        .header {\n");
      out.write("            background: #000;\n");
      out.write("            color: #fff;\n");
      out.write("            padding: 25px;\n");
      out.write("            text-align: center;\n");
      out.write("            font-size: 28px;\n");
      out.write("            letter-spacing: 2px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        /* CONTENT */\n");
      out.write("        .content {\n");
      out.write("            padding: 60px;\n");
      out.write("            max-width: 900px;\n");
      out.write("            margin: auto;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .content img {\n");
      out.write("            width: 100%;\n");
      out.write("            height: 400px;\n");
      out.write("            object-fit: cover;\n");
      out.write("            margin-bottom: 30px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .content h2 {\n");
      out.write("            margin-bottom: 20px;\n");
      out.write("            font-size: 26px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .content p {\n");
      out.write("            font-size: 16px;\n");
      out.write("            line-height: 1.8;\n");
      out.write("            color: #555;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        /* BUTTON */\n");
      out.write("        .btn {\n");
      out.write("            display: inline-block;\n");
      out.write("            margin-top: 30px;\n");
      out.write("            padding: 12px 26px;\n");
      out.write("            border: 1px solid #000;\n");
      out.write("            text-decoration: none;\n");
      out.write("            color: #000;\n");
      out.write("            transition: 0.3s;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .btn:hover {\n");
      out.write("            background: #000;\n");
      out.write("            color: #fff;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        /* FOOTER */\n");
      out.write("        footer {\n");
      out.write("            background: #111;\n");
      out.write("            text-align: center;\n");
      out.write("            padding: 20px;\n");
      out.write("            color: #aaa;\n");
      out.write("            font-size: 14px;\n");
      out.write("        }\n");
      out.write("    </style>\n");
      out.write("</head>\n");
      out.write("\n");
      out.write("<body>\n");
      out.write("\n");
      out.write("<!-- HEADER -->\n");
      out.write("<div class=\"header\">MAKEUP TRENDS</div>\n");
      out.write("\n");

    // Get the product ID from URL
    String id = request.getParameter("id");

    // Product details map: id -> {title, description, imageURL}
    Map<String, String[]> products = new HashMap<>();
    products.put("1", new String[]{
        "THE PERFECT DATE NIGHT MAKEUP",
        "Rose-Inspired Glam for a Perfect Date Night. Perfect for romantic dinners and special occasions.",
        "assets/images/image1.jpg"
    });
    products.put("2", new String[]{
        "DEWY GLOW FOUNDATION",
        "Lightweight foundation for a radiant, hydrated finish. Ideal for a fresh daytime look.",
        "assets/images/image2.jpg"
    });
    products.put("3", new String[]{
        "CLASSIC RED LIPSTICK",
        "Bold red lips that suit every skin tone. Perfect for evening and party looks.",
        "assets/images/image3.jpg"
    });
    // Add more products as needed
    products.put("4", new String[]{
        "SOFT PINK BLUSH",
        "Cream blush for a natural, rosy glow.",
        "assets/images/image4.jpg"
    });
    products.put("5", new String[]{
        "SHIMMERY EYESHADOW PALETTE",
        "A versatile palette for day and night looks.",
        "assets/images/image5.jpg"
    });
     products.put("6", new String[]{
        "LONG-LASTING MASCARA",
        "Volumizing and lengthening mascara for bold lashes.",
        "assets/images/image6"
    });
      products.put("7", new String[]{
        "BRONZE GLOW",
        "Creamy bronzer for a sun-kissed look.",
        "assets/images/image7.jpg"
    });
       products.put("8", new String[]{
        "LIP GLOSS COLLECTION",
        "Shimmer and matte lip glosses for every look.",
        "assets/images/image8"
    });

    String[] product = products.get(id);

      out.write("\n");
      out.write("\n");
      out.write("<!-- CONTENT -->\n");
      out.write("<div class=\"content\">\n");

    if (product != null) {

      out.write("\n");
      out.write("    <img src=\"");
      out.print( product[2] );
      out.write("\" alt=\"Product Image\">\n");
      out.write("\n");
      out.write("    <h2>");
      out.print( product[0] );
      out.write("</h2>\n");
      out.write("\n");
      out.write("    <p>");
      out.print( product[1] );
      out.write("</p>\n");
      out.write("\n");
      out.write("    <a href=\"products.jsp\" class=\"btn\">Shop This Product</a>\n");

    } else {

      out.write("\n");
      out.write("    <h2>Product Not Found</h2>\n");
      out.write("    <p>Sorry, the product you are looking for does not exist.</p>\n");
      out.write("    <a href=\"products.jsp\" class=\"btn\">Back to Shop</a>\n");

    }

      out.write("\n");
      out.write("</div>\n");
      out.write("\n");
      out.write("<!-- FOOTER -->\n");
      out.write("<footer>\n");
      out.write("    © 2025 NB Beauty Store | Makeup Page\n");
      out.write("</footer>\n");
      out.write("\n");
      out.write("</body>\n");
      out.write("</html>\n");
    } catch (Throwable t) {
      if (!(t instanceof SkipPageException)){
        out = _jspx_out;
        if (out != null && out.getBufferSize() != 0)
          out.clearBuffer();
        if (_jspx_page_context != null) _jspx_page_context.handlePageException(t);
        else throw new ServletException(t);
      }
    } finally {
      _jspxFactory.releasePageContext(_jspx_page_context);
    }
  }
}
