package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import java.sql.*;
import java.util.*;

public final class cart_jsp extends org.apache.jasper.runtime.HttpJspBase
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
      out.write("    <title>Add to Bag | NB Beauty</title>\n");
      out.write("    <style>\n");
      out.write("        body { font-family: Arial, sans-serif; background: #f4f4f4; margin: 20px; }\n");
      out.write("        form { max-width: 400px; margin: auto; padding: 20px; background: white; border-radius: 10px; box-shadow: 0 4px 8px rgba(0,0,0,0.1); }\n");
      out.write("        input, button { width: 100%; padding: 10px; margin-top: 10px; border-radius: 5px; border: 1px solid #ccc; }\n");
      out.write("        button { background: #e80071; color: #fff; font-weight: bold; cursor: pointer; margin-top: 15px; }\n");
      out.write("        button:hover { background: #c70060; }\n");
      out.write("        .message { text-align: center; margin-top: 20px; font-weight: bold; color: green; }\n");
      out.write("    </style>\n");
      out.write("</head>\n");
      out.write("<body>\n");
      out.write("\n");

    String message = "";
    if(request.getMethod().equalsIgnoreCase("POST")) {
        String productId = request.getParameter("product_id");
        String productName = request.getParameter("product_name");
        String price = request.getParameter("price");
        int quantity = Integer.parseInt(request.getParameter("quantity"));

        int userId = 1; // Temporary user id, replace with session user id if available

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/sonu", "root", "Sakshi_25!Par#12");

            String sql = "INSERT INTO cart (user_id, product_id, product_name, price, quantity) VALUES (?,?,?,?,?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);
            ps.setString(2, productId);
            ps.setString(3, productName);
            ps.setString(4, price);
            ps.setInt(5, quantity);

            int rows = ps.executeUpdate();
            if(rows > 0) {
                message = "✅ Product added to your bag successfully!";
            } else {
                message = "❌ Failed to add product. Try again!";
            }

            ps.close();
            con.close();
        } catch(Exception e) {
            e.printStackTrace();
            message = "Error: " + e.getMessage();
        }
    }

      out.write("\n");
      out.write("\n");
      out.write("<h2 style=\"text-align:center;\">Add Product to Bag</h2>\n");
      out.write("\n");
      out.write("<form method=\"post\">\n");
      out.write("    <label>Product ID:</label>\n");
      out.write("    <input type=\"text\" name=\"product_id\" required>\n");
      out.write("\n");
      out.write("    <label>Product Name:</label>\n");
      out.write("    <input type=\"text\" name=\"product_name\" required>\n");
      out.write("\n");
      out.write("    <label>Price:</label>\n");
      out.write("    <input type=\"text\" name=\"price\" required>\n");
      out.write("\n");
      out.write("    <label>Quantity:</label>\n");
      out.write("    <input type=\"number\" name=\"quantity\" value=\"1\" min=\"1\" required>\n");
      out.write("\n");
      out.write("    <button type=\"submit\">Add to Bag</button>\n");
      out.write("</form>\n");
      out.write("\n");
      out.write("<div class=\"message\">");
      out.print( message );
      out.write("</div>\n");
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
