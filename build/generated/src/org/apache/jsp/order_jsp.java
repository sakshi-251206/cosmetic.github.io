package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import java.sql.*;

public final class order_jsp extends org.apache.jasper.runtime.HttpJspBase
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
      out.write("\n");
      out.write("<!DOCTYPE html>\n");
      out.write("<html lang=\"en\">\n");
      out.write("<head>\n");
      out.write("    <meta charset=\"UTF-8\">\n");
      out.write("    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n");
      out.write("    <title>Order Beauty Products</title>\n");
      out.write("    <style>\n");
      out.write("        body {\n");
      out.write("            font-family: Arial, sans-serif;\n");
      out.write("            background-image: url('https://images.all-free-download.com/images/graphiclarge/abstract_light_pink_background_310518.jpg');\n");
      out.write("            background-color: #f4f4f4;\n");
      out.write("            margin: 20px;\n");
      out.write("            padding: 20px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        form {\n");
      out.write("            max-width: 500px;\n");
      out.write("            margin: auto;\n");
      out.write("            padding: 20px;\n");
      out.write("            background: white;\n");
      out.write("            border-radius: 10px;\n");
      out.write("            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        label {\n");
      out.write("            display: block;\n");
      out.write("            margin-top: 10px;\n");
      out.write("            font-weight: bold;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        input, select, button {\n");
      out.write("            width: 100%;\n");
      out.write("            padding: 10px;\n");
      out.write("            margin-top: 5px;\n");
      out.write("            margin-bottom: 15px;\n");
      out.write("            border: 1px solid #ccc;\n");
      out.write("            border-radius: 5px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        button {\n");
      out.write("            background-color: #ff6699;\n");
      out.write("            color: white;\n");
      out.write("            font-weight: bold;\n");
      out.write("            cursor: pointer;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        button:hover {\n");
      out.write("            background-color: #ff3366;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .success-message {\n");
      out.write("            text-align: center;\n");
      out.write("            background-color: #ffccdd;\n");
      out.write("            color: #d63384;\n");
      out.write("            font-size: 18px;\n");
      out.write("            font-weight: bold;\n");
      out.write("            padding: 15px;\n");
      out.write("            margin: 20px auto;\n");
      out.write("            border-radius: 8px;\n");
      out.write("            max-width: 500px;\n");
      out.write("            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n");
      out.write("        }\n");
      out.write("    </style>\n");
      out.write("</head>\n");
      out.write("<body>\n");
      out.write("\n");
      out.write("<h1 style=\"text-align: center;\">Order Beauty Products</h1>\n");
      out.write("\n");

boolean orderSuccess = false;

if (request.getMethod().equalsIgnoreCase("POST")) {
    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String phone = request.getParameter("phone");
    String product = request.getParameter("product");
    int quantity = Integer.parseInt(request.getParameter("quantity"));

    try {
       
        Class.forName("com.mysql.cj.jdbc.Driver");

     
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/sonu", "root", "Sakshi_25!Par#12");

      
        String query = "INSERT INTO product_orders (name, email, phone, product, quantity) VALUES (?, ?, ?, ?, ?)";
        PreparedStatement ps = con.prepareStatement(query);
        ps.setString(1, name);
        ps.setString(2, email);
        ps.setString(3, phone);
        ps.setString(4, product);
        ps.setInt(5, quantity);

        int rows = ps.executeUpdate();

        if (rows > 0) {
            orderSuccess = true; 
        }

        ps.close();
        con.close();
    } catch (Exception e) {
        e.printStackTrace();
    }

    if (orderSuccess) {

      out.write("\n");
      out.write("    <div class=\"success-message\">\n");
      out.write("         Order Successfully Placed!   \n");
      out.write("        <br>Thank you for your order.\n");
      out.write("    </div>\n");
      out.write("    <script>\n");
      out.write("      \n");
      out.write("        setTimeout(function() {\n");
      out.write("            window.location.href = \"payment.jsp\";\n");
      out.write("        }, 3000);\n");
      out.write("    </script>\n");

    }
}

      out.write("\n");
      out.write("\n");
      out.write("<form action=\"order.jsp\" method=\"post\">\n");
      out.write("    <label for=\"name\">Full Name:</label>\n");
      out.write("    <input type=\"text\" id=\"name\" name=\"name\" required>\n");
      out.write("\n");
      out.write("    <label for=\"email\">Email:</label>\n");
      out.write("    <input type=\"email\" id=\"email\" name=\"email\" required>\n");
      out.write("\n");
      out.write("    <label for=\"phone\">Phone Number:</label>\n");
      out.write("    <input type=\"tel\" id=\"phone\" name=\"phone\" required>\n");
      out.write("\n");
      out.write("    <label for=\"product\">Select Product:</label>\n");
      out.write("    <select id=\"product\" name=\"product\" required>\n");
      out.write("        <option value=\"\">Select a Product</option>\n");
      out.write("        <option value=\"Lipstick\">Lipstick</option>\n");
      out.write("        <option value=\"Foundation\">Foundation</option>\n");
      out.write("        <option value=\"Eyeliner\">Eyeliner</option>\n");
      out.write("             <option value=\"Blush\">Blush</option>\n");
      out.write("                  <option value=\"Lip Gloss\">Lip Gloss</option>\n");
      out.write("                       <option value=\"Studio Fix Foundation\">Studio Fix Foundation</option>\n");
      out.write("                            <option value=\"Compact Powder\">Compact Powder</option>\n");
      out.write("                                 <option value=\"Organic Skincare\">Organic Skincare</option>   \n");
      out.write("                                 <option value=\"Organic Face Serum\">Organic Face Serum</option>\n");
      out.write("                                      <option value=\"Organic Hand Cream\">Organic Hand Cream</option>\n");
      out.write("                                      <option value=\"Organic Body Butter\">Organic Body Butter</option>\n");
      out.write("                                      <option value=\"other\">Other</option>\n");
      out.write("                                 \n");
      out.write("        \n");
      out.write("    </select>\n");
      out.write("\n");
      out.write("    <label for=\"quantity\">Quantity:</label>\n");
      out.write("    <input type=\"number\" id=\"quantity\" name=\"quantity\" min=\"1\" required>\n");
      out.write("\n");
      out.write("    <button type=\"submit\">Place Order</button>\n");
      out.write("</form>\n");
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
