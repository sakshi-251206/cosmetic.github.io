package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import java.sql.*;
import javax.servlet.http.*;
import javax.servlet.*;

public final class registration_jsp extends org.apache.jasper.runtime.HttpJspBase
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
      out.write("    <title>Registration Page</title>\n");
      out.write("    <style>\n");
      out.write("        body {\n");
      out.write("            font-family: Arial, sans-serif;\n");
      out.write("            background-image: url('https://images.all-free-download.com/images/graphiclarge/abstract_light_pink_background_310518.jpg');\n");
      out.write("            background-size: cover;\n");
      out.write("            background-position: center;\n");
      out.write("            background-attachment: fixed;\n");
      out.write("            margin: 0;\n");
      out.write("            padding: 0;\n");
      out.write("            height: 100vh;\n");
      out.write("            display: flex;\n");
      out.write("            justify-content: center;\n");
      out.write("            align-items: center;\n");
      out.write("            animation: backgroundAnimation 30s infinite linear;\n");
      out.write("        }\n");
      out.write("        .form-container {\n");
      out.write("    width: 300px;\n");
      out.write("    margin: 0 auto;\n");
      out.write("    padding: 20px;\n");
      out.write("    border: 1px solid #f8bbd0; \n");
      out.write("    border-radius: 5px;\n");
      out.write("    background-color: #ffffff; \n");
      out.write("    box-shadow: 0px 4px 6px rgba(0, 0, 0, 0.1); \n");
      out.write("}\n");
      out.write("\n");
      out.write("        .form-container h2 {\n");
      out.write("            text-align: center;\n");
      out.write("            color: #ec407a; \n");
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
      out.write("            background-color: #ec407a; \n");
      out.write("            color: white;\n");
      out.write("            border: none;\n");
      out.write("            border-radius: 5px;\n");
      out.write("            cursor: pointer;\n");
      out.write("        }\n");
      out.write("        .form-container button:hover {\n");
      out.write("            background-color: #d81b60; \n");
      out.write("        }\n");
      out.write("        .form-container p {\n");
      out.write("            text-align: center;\n");
      out.write("            margin-top: 15px;\n");
      out.write("            color: #ec407a;\n");
      out.write("            font-size: 14px;\n");
      out.write("        }\n");
      out.write("        .form-container p a {\n");
      out.write("            color: #d81b60;\n");
      out.write("            text-decoration: none;\n");
      out.write("            font-weight: bold;\n");
      out.write("        }\n");
      out.write("        .form-container p a:hover {\n");
      out.write("            text-decoration: underline;\n");
      out.write("        }\n");
      out.write("        .message {\n");
      out.write("            text-align: center;\n");
      out.write("            margin-top: 20px;\n");
      out.write("            font-size: 16px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .success {\n");
      out.write("            color: pink;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .error {\n");
      out.write("            color: red;\n");
      out.write("        }\n");
      out.write("    </style>\n");
      out.write("</head>\n");
      out.write("<body>\n");
      out.write("    <div class=\"form-container\">\n");
      out.write("        <h2>Register</h2>\n");
      out.write("        <form method=\"post\">\n");
      out.write("            <input type=\"text\" name=\"username\" placeholder=\"Enter Username\" required>\n");
      out.write("            <input type=\"email\" name=\"email\" placeholder=\"Enter Email\" required>\n");
      out.write("            <input type=\"password\" name=\"password\" placeholder=\"Enter Password\" required>\n");
      out.write("            <button type=\"submit\">Register</button>\n");
      out.write("        </form>\n");
      out.write("        <p>Already have an account? <a href=\"login.jsp\">Login here</a></p>\n");
      out.write("    </div>\n");
      out.write("\n");
      out.write("    ");

        
        String message = "";
        String messageClass = "";

       
        if (request.getMethod().equalsIgnoreCase("POST")) {
            String username = request.getParameter("username");
            String email = request.getParameter("email");
            String password = request.getParameter("password");

            String jdbcURL = "jdbc:mysql://localhost:3306/sonu";
            String dbUser = "root";
            String dbPassword = "Sakshi_25!Par#12";

            try {
               
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection connection = DriverManager.getConnection(jdbcURL, dbUser, dbPassword);

                String sql = "INSERT INTO users (username, email, password) VALUES (?, ?, ?)";
                PreparedStatement statement = connection.prepareStatement(sql);
                statement.setString(1, username);
                statement.setString(2, email);
                statement.setString(3, password);

                int rowsInserted = statement.executeUpdate();
                
                if (rowsInserted > 0) {
                    message = "Registration successful!";
                    messageClass = "success";  
                    
                    session.setAttribute("message", message);
                    session.setAttribute("messageClass", messageClass);
                    response.sendRedirect("login.jsp"); 
                } else {
                    message = "Something went wrong. Please try again!";
                    messageClass = "error"; 
                }

                statement.close();
                connection.close();
            } catch (Exception e) {
                message = "Error: " + e.getMessage();
                messageClass = "error";  
                e.printStackTrace();
            }
        }

       
        if (session.getAttribute("message") != null) {
            String sessionMessage = (String) session.getAttribute("message");
            String sessionMessageClass = (String) session.getAttribute("messageClass");
            out.println("<div class='message " + sessionMessageClass + "'>");
            out.println("<h3>" + sessionMessage + "</h3>");
            out.println("</div>");

           
            session.removeAttribute("message");
            session.removeAttribute("messageClass");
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
