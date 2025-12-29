package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import java.sql.*;

public final class deleteUser_jsp extends org.apache.jasper.runtime.HttpJspBase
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
      out.write("    <title>Delete User</title>\n");
      out.write("    <style>\n");
      out.write("        body {\n");
      out.write("            font-family: Arial, sans-serif;\n");
      out.write("            background-color: #fce4ec;\n");
      out.write("        }\n");
      out.write("        .form-container {\n");
      out.write("            width: 300px;\n");
      out.write("            margin: 0 auto;\n");
      out.write("            padding: 20px;\n");
      out.write("            border: 1px solid #f8bbd0;\n");
      out.write("            border-radius: 5px;\n");
      out.write("            background-color: #ffffff;\n");
      out.write("            box-shadow: 0px 4px 6px rgba(0, 0, 0, 0.1);\n");
      out.write("        }\n");
      out.write("        .form-container h2 {\n");
      out.write("            text-align: center;\n");
      out.write("            color: #ec407a;\n");
      out.write("        }\n");
      out.write("        .form-container input {\n");
      out.write("            width: 100%;\n");
      out.write("            padding: 10px;\n");
      out.write("            margin: 10px 0;\n");
      out.write("            box-sizing: border-box;\n");
      out.write("            border: 1px solid #f8bbd0;\n");
      out.write("            border-radius: 5px;\n");
      out.write("        }\n");
      out.write("        .form-container button {\n");
      out.write("            width: 100%;\n");
      out.write("            padding: 10px;\n");
      out.write("            margin-top: 10px;\n");
      out.write("            background-color: #ec407a;\n");
      out.write("            color: white;\n");
      out.write("            border: none;\n");
      out.write("            border-radius: 5px;\n");
      out.write("            cursor: pointer;\n");
      out.write("        }\n");
      out.write("        .form-container button:hover {\n");
      out.write("            background-color: #d81b60;\n");
      out.write("        }\n");
      out.write("        .form-container p {\n");
      out.write("            text-align: center;\n");
      out.write("            margin-top: 15px;\n");
      out.write("            color: #ec407a;\n");
      out.write("            font-size: 14px;\n");
      out.write("        }\n");
      out.write("    </style>\n");
      out.write("</head>\n");
      out.write("<body>\n");
      out.write("    <div class=\"form-container\">\n");
      out.write("        <h2>Delete User</h2>\n");
      out.write("        <form method=\"post\">\n");
      out.write("            <input type=\"text\" name=\"id\" placeholder=\"Enter User ID to delete\" required>\n");
      out.write("            <button type=\"submit\">Delete</button>\n");
      out.write("        </form>\n");
      out.write("        <p>Want to login? <a href=\"login.jsp\">Login here</a></p>\n");
      out.write("    </div>\n");
      out.write("\n");
      out.write("    ");

        if (request.getMethod().equalsIgnoreCase("POST")) {
            String userId = request.getParameter("id");

            String jdbcURL = "jdbc:mysql://localhost:3306/sonu";
            String dbUser = "root";
            String dbPassword = "Sakshi_25!Par#12";

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection connection = DriverManager.getConnection(jdbcURL, dbUser, dbPassword);

             
                String sql = "DELETE FROM users WHERE id = ?";
                PreparedStatement statement = connection.prepareStatement(sql);
                statement.setInt(1, Integer.parseInt(userId));  

                int rowsDeleted = statement.executeUpdate();

                if (rowsDeleted > 0) {
                    out.println("<h3 style='color: green; text-align: center;'>User deleted successfully!</h3>");
                } else {
                    out.println("<h3 style='color: red; text-align: center;'>No user found with ID " + userId + "</h3>");
                }

                statement.close();
                connection.close();
            } catch (Exception e) {
                out.println("<h3 style='color: red; text-align: center;'>Error: " + e.getMessage() + "</h3>");
                e.printStackTrace();
            }
        }
    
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
