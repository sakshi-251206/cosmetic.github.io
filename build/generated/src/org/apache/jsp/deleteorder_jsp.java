package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import java.sql.*;

public final class deleteorder_jsp extends org.apache.jasper.runtime.HttpJspBase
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
      out.write("    <title>Delete Order</title>\n");
      out.write("    <style>\n");
      out.write("        body {\n");
      out.write("            font-family: Arial, sans-serif;\n");
      out.write("            background-image: url('https://images.all-free-download.com/images/graphiclarge/abstract_light_pink_background_310518.jpg');\n");
      out.write("            background-color: #f4f4f4;\n");
      out.write("            background-position:center;\n");
      out.write("            margin: 0;\n");
      out.write("            padding: 0;\n");
      out.write("            height: 100vh;\n");
      out.write("            display: flex;\n");
      out.write("            justify-content: center;     \n");
      out.write("            align-items: center;  \n");
      out.write("            animation: backgroundAnimation 30s infinite linear;\n");
      out.write("        }\n");
      out.write("        .form-container {\n");
      out.write("            width: 100%;\n");
      out.write("            max-width: 500px;\n");
      out.write("            background: white;\n");
      out.write("            padding: 20px;\n");
      out.write("            border-radius: 10px;\n");
      out.write("            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\n");
      out.write("            display: flex;\n");
      out.write("            flex-direction: column;  \n");
      out.write("            justify-content: flex-start; \n");
      out.write("            text-color: #ff66b2;\n");
      out.write("        }\n");
      out.write("        h2 {\n");
      out.write("            text-align: center;\n");
      out.write("            color: #ff66b2;\n");
      out.write("        }\n");
      out.write("        label {\n");
      out.write("            display: block;\n");
      out.write("            margin: 15px 0 5px;\n");
      out.write("        }\n");
      out.write("        input[type=\"text\"], button {\n");
      out.write("            width: 100%;\n");
      out.write("            padding: 10px;\n");
      out.write("            margin-bottom: 15px;\n");
      out.write("            border: 1px solid #ccc;\n");
      out.write("            border-radius: 5px;\n");
      out.write("            text-color: #ff66b2;\n");
      out.write("        }\n");
      out.write("        button {\n");
      out.write("            background-color: #ff66b2;\n");
      out.write("            color: white;\n");
      out.write("            font-size: 16px;\n");
      out.write("            border: none;\n");
      out.write("            cursor: pointer;\n");
      out.write("        }\n");
      out.write("        button:hover {\n");
      out.write("            background-color: #ff66b2;\n");
      out.write("        }\n");
      out.write("        .message {\n");
      out.write("            text-align: center;\n");
      out.write("            margin-top: 20px;\n");
      out.write("            font-size: 16px;\n");
      out.write("            text-color: #ff66b2;\n");
      out.write("        }\n");
      out.write("        .success {\n");
      out.write("            color: pink;\n");
      out.write("        }\n");
      out.write("        .error {\n");
      out.write("            color: red;\n");
      out.write("        }\n");
      out.write("    </style>\n");
      out.write("</head>\n");
      out.write("<body>\n");
      out.write("    <div class=\"form-container\">\n");
      out.write("        <h2>Delete Order</h2>\n");
      out.write("        <form action=\"deleteorder.jsp\" method=\"post\">\n");
      out.write("            <label for=\"id\">Enter Order ID to Delete:</label>\n");
      out.write("            <input type=\"text\" id=\"id\" name=\"id\" placeholder=\"Order ID\" required>\n");
      out.write("            <button type=\"submit\">Delete Order</button>\n");
      out.write("        </form>\n");
      out.write("        <p>Want to go back? <a href=\"order.jsp\">Go back</a></p>\n");
      out.write("\n");
      out.write("       \n");
      out.write("        <div class=\"message\">\n");
      out.write("            ");

                String orderId = request.getParameter("id");
                if (orderId != null && !orderId.isEmpty()) {
                    Connection connection = null;
                    PreparedStatement preparedStatement = null;

                    try {
                    
                        Class.forName("com.mysql.cj.jdbc.Driver");

                     
                        connection = DriverManager.getConnection(
                            "jdbc:mysql://localhost:3306/sonu", 
                            "root",                           
                            "Sakshi_25!Par#12"                
                        );

                       
                        String sql = "DELETE FROM product_orders WHERE id = ?";
                        preparedStatement = connection.prepareStatement(sql);
                        preparedStatement.setString(1, orderId);

                        int rowsAffected = preparedStatement.executeUpdate();

                      
                        if (rowsAffected > 0) {
                            out.println("<p class='success'>Order with ID " + orderId + " has been deleted successfully.</p>");
                        } else {
                            out.println("<p class='error'>No order found with ID " + orderId + ".</p>");
                        }
                    } catch (Exception e) {
                        out.println("<p class='error'>Error: " + e.getMessage() + "</p>");
                        e.printStackTrace();
                    } finally {
                    
                        if (preparedStatement != null) try { preparedStatement.close(); } catch (SQLException ignore) {}
                        if (connection != null) try { connection.close(); } catch (SQLException ignore) {}
                    }
                }
            
      out.write("\n");
      out.write("        </div>\n");
      out.write("    </div>\n");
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
