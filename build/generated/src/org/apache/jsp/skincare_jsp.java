package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import java.util.*;

public final class skincare_jsp extends org.apache.jasper.runtime.HttpJspBase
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
      out.write("<html lang=\"en\">\n");
      out.write("<head>\n");
      out.write("    <meta charset=\"UTF-8\">\n");
      out.write("    <title>Product Details | NB Beauty</title>\n");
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
      out.write("        .header {\n");
      out.write("            background: #000;\n");
      out.write("            color: #fff;\n");
      out.write("            padding: 18px;\n");
      out.write("            text-align: center;\n");
      out.write("            font-size: 26px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .container {\n");
      out.write("            max-width: 1100px;\n");
      out.write("            margin: 40px auto;\n");
      out.write("            display: flex;\n");
      out.write("            gap: 50px;\n");
      out.write("            padding: 20px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .image-box {\n");
      out.write("            position: relative;\n");
      out.write("            flex: 1;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .image-box img {\n");
      out.write("            width: 100%;\n");
      out.write("            max-width: 420px;\n");
      out.write("            border-radius: 12px;\n");
      out.write("            box-shadow: 0 6px 12px rgba(0,0,0,0.15);\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .wishlist {\n");
      out.write("            position: absolute;\n");
      out.write("            top: 15px;\n");
      out.write("            right: 30px;\n");
      out.write("            font-size: 22px;\n");
      out.write("            background: #fff;\n");
      out.write("            padding: 6px 10px;\n");
      out.write("            border-radius: 50%;\n");
      out.write("            cursor: pointer;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .details {\n");
      out.write("            flex: 1.2;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .details h2 {\n");
      out.write("            font-size: 28px;\n");
      out.write("            margin-bottom: 10px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .rating {\n");
      out.write("            font-size: 14px;\n");
      out.write("            color: #555;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .price {\n");
      out.write("            font-size: 26px;\n");
      out.write("            font-weight: bold;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .old-price {\n");
      out.write("            text-decoration: line-through;\n");
      out.write("            color: #888;\n");
      out.write("            font-size: 16px;\n");
      out.write("            margin-left: 10px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .discount {\n");
      out.write("            color: green;\n");
      out.write("            font-size: 14px;\n");
      out.write("            margin-left: 8px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .tax {\n");
      out.write("            font-size: 14px;\n");
      out.write("            color: #555;\n");
      out.write("            margin-top: 6px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        /* OFFER BOX */\n");
      out.write("        .offer-box {\n");
      out.write("            margin: 20px 0;\n");
      out.write("            padding: 15px;\n");
      out.write("            background: #f6f6f6;\n");
      out.write("            border-radius: 6px;\n");
      out.write("            font-size: 14px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .offer-box span {\n");
      out.write("            color: #e80071;\n");
      out.write("            font-weight: bold;\n");
      out.write("            cursor: pointer;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .add-btn {\n");
      out.write("            background: #e80071;\n");
      out.write("            color: #fff;\n");
      out.write("            padding: 14px 40px;\n");
      out.write("            border: none;\n");
      out.write("            font-size: 16px;\n");
      out.write("            border-radius: 6px;\n");
      out.write("            cursor: pointer;\n");
      out.write("            margin-top: 20px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .delivery {\n");
      out.write("            margin-top: 25px;\n");
      out.write("            font-size: 15px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        footer {\n");
      out.write("            margin-top: 60px;\n");
      out.write("            background: #111;\n");
      out.write("            color: #aaa;\n");
      out.write("            text-align: center;\n");
      out.write("            padding: 18px;\n");
      out.write("            font-size: 14px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        @media (max-width: 768px) {\n");
      out.write("            .container {\n");
      out.write("                flex-direction: column;\n");
      out.write("                text-align: center;\n");
      out.write("            }\n");
      out.write("        }\n");
      out.write("    </style>\n");
      out.write("</head>\n");
      out.write("\n");
      out.write("<body>\n");
      out.write("\n");
      out.write("<div class=\"header\">NB BEAUTY STORE</div>\n");
      out.write("\n");

    String id = request.getParameter("id");

    Map<String, String[]> products = new HashMap<>();

    products.put("1", new String[]{
        "Hydrating Face Cream",
        "₹3650", "₹3285",
        "assets/images/skincare/image1"
    });

    products.put("2", new String[]{
        "Vitamin C Serum",
        "₹999", "₹899",
        "assets/images/skincare/image2"
    });

    String[] product = (id != null) ? products.get(id) : null;

      out.write("\n");
      out.write("\n");
      out.write("<div class=\"container\">\n");
 if (product != null) { 
      out.write("\n");
      out.write("\n");
      out.write("    <!-- LEFT IMAGE -->\n");
      out.write("    <div class=\"image-box\">\n");
      out.write("        <span class=\"wishlist\">♡</span>\n");
      out.write("        <img src=\"");
      out.print( product[3] );
      out.write("\" alt=\"");
      out.print( product[0] );
      out.write("\">\n");
      out.write("    </div>\n");
      out.write("\n");
      out.write("    <!-- RIGHT DETAILS -->\n");
      out.write("    <div class=\"details\">\n");
      out.write("        <h2>");
      out.print( product[0] );
      out.write("</h2>\n");
      out.write("\n");
      out.write("        <div class=\"rating\">\n");
      out.write("            ★★★★☆ 4/5 | 5 ratings & 1 review\n");
      out.write("        </div>\n");
      out.write("\n");
      out.write("        <div class=\"price\">\n");
      out.write("            ");
      out.print( product[2] );
      out.write("\n");
      out.write("            <span class=\"old-price\">");
      out.print( product[1] );
      out.write("</span>\n");
      out.write("            <span class=\"discount\">10% Off</span>\n");
      out.write("        </div>\n");
      out.write("\n");
      out.write("        <div class=\"tax\">inclusive of all taxes</div>\n");
      out.write("\n");
      out.write("        <!-- OFFERS WITH VIEW MORE / LESS -->\n");
      out.write("        <div class=\"offer-box\">\n");
      out.write("            <strong>Available Offers</strong><br><br>\n");
      out.write("\n");
      out.write("            <div id=\"offerShort\">\n");
      out.write("                • Get free gifts on Charlotte Tilbury orders above ₹10000<br>\n");
      out.write("            </div>\n");
      out.write("\n");
      out.write("            <div id=\"offerFull\" style=\"display:none;\">\n");
      out.write("                • Get free gifts on Charlotte Tilbury orders above ₹10000<br>\n");
      out.write("                • Get free gifts on Charlotte Tilbury orders above ₹15000<br>\n");
      out.write("                • Extra 10% off on Charlotte Tilbury orders above ₹6000<br>\n");
      out.write("                • Get 2 free gifts on Charlotte Tilbury orders above ₹7000<br>\n");
      out.write("            </div>\n");
      out.write("\n");
      out.write("            <span onclick=\"toggleOffers()\" id=\"toggleText\">View More</span>\n");
      out.write("        </div>\n");
      out.write("\n");
      out.write("        <button class=\"add-btn\">Add to Bag</button>\n");
      out.write("\n");
      out.write("        <div class=\"delivery\">\n");
      out.write("            📍 Delivery Options<br><br>\n");
      out.write("            <input type=\"text\" placeholder=\"Enter pincode\">\n");
      out.write("            <button>Check</button>\n");
      out.write("        </div>\n");
      out.write("    </div>\n");
      out.write("\n");
 } else { 
      out.write("\n");
      out.write("    <h2>Product Not Found</h2>\n");
 } 
      out.write("\n");
      out.write("</div>\n");
      out.write("\n");
      out.write("<footer>\n");
      out.write("    © 2025 NB Beauty Store\n");
      out.write("</footer>\n");
      out.write("\n");
      out.write("<script>\n");
      out.write("function toggleOffers() {\n");
      out.write("    var full = document.getElementById(\"offerFull\");\n");
      out.write("    var short = document.getElementById(\"offerShort\");\n");
      out.write("    var text = document.getElementById(\"toggleText\");\n");
      out.write("\n");
      out.write("    if (full.style.display === \"none\") {\n");
      out.write("        full.style.display = \"block\";\n");
      out.write("        short.style.display = \"none\";\n");
      out.write("        text.innerHTML = \"View Less\";\n");
      out.write("    } else {\n");
      out.write("        full.style.display = \"none\";\n");
      out.write("        short.style.display = \"block\";\n");
      out.write("        text.innerHTML = \"View More\";\n");
      out.write("    }\n");
      out.write("}\n");
      out.write("</script>\n");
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
