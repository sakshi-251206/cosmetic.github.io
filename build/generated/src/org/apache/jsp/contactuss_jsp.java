package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;

public final class contactuss_jsp extends org.apache.jasper.runtime.HttpJspBase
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
      out.write("<!DOCTYPE html>\n");
      out.write("<html lang=\"en\">\n");
      out.write("<head>\n");
      out.write("    <meta charset=\"UTF-8\">\n");
      out.write("    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n");
      out.write("    <title>Contact Us - Beauty Product Management System</title>\n");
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
      out.write("            animation: backgroundAnimation 30s infinite linear;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("      \n");
      out.write("        @keyframes backgroundAnimation {\n");
      out.write("            0% {\n");
      out.write("                background-position: center;\n");
      out.write("            }\n");
      out.write("            50% {\n");
      out.write("                background-position: right;\n");
      out.write("            }\n");
      out.write("            100% {\n");
      out.write("                background-position: center;\n");
      out.write("            }\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .container {\n");
      out.write("            text-align: center;\n");
      out.write("            color: black;\n");
      out.write("            animation: fadeIn 2s ease-in-out;\n");
      out.write("            font-family: 'Times New Roman', serif;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        h1 {\n");
      out.write("            color: #ff69b4; \n");
      out.write("            font-size: 3em;\n");
      out.write("            margin-bottom: 20px;\n");
      out.write("            animation: fadeIn 2s ease-in-out;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        p {\n");
      out.write("            font-size: 1.5em;\n");
      out.write("            animation: fadeIn 3s ease-in-out;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        \n");
      out.write("        .contact-form {\n");
      out.write("            text-align: left;\n");
      out.write("            display: inline-block;\n");
      out.write("            padding: 20px;\n");
      out.write("            background-color: white;\n");
      out.write("            border-radius: 10px;\n");
      out.write("            box-shadow: 0px 8px 16px rgba(0, 0, 0, 0.1);\n");
      out.write("            width: 400px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .contact-form input,\n");
      out.write("        .contact-form textarea {\n");
      out.write("            width: 100%;\n");
      out.write("            padding: 10px;\n");
      out.write("            margin: 10px 0;\n");
      out.write("            font-size: 1.1em;\n");
      out.write("            border: 1px solid #ccc;\n");
      out.write("            border-radius: 5px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .contact-form button {\n");
      out.write("            background-color: #ec407a;\n");
      out.write("            color: white;\n");
      out.write("            border: none;\n");
      out.write("            padding: 12px 25px;\n");
      out.write("            font-size: 1.2em;\n");
      out.write("            border-radius: 5px;\n");
      out.write("            cursor: pointer;\n");
      out.write("            transition: background-color 0.3s ease;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .contact-form button:hover {\n");
      out.write("            background-color: #d81b60;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("      \n");
      out.write("        @keyframes fadeIn {\n");
      out.write("            0% {\n");
      out.write("                opacity: 0;\n");
      out.write("            }\n");
      out.write("            100% {\n");
      out.write("                opacity: 1;\n");
      out.write("            }\n");
      out.write("        }\n");
      out.write("\n");
      out.write("     \n");
      out.write("        .success-message {\n");
      out.write("            color: green;\n");
      out.write("            font-size: 1.5em;\n");
      out.write("            margin-top: 20px;\n");
      out.write("        }\n");
      out.write("    </style>\n");
      out.write("</head>\n");
      out.write("<body>\n");
      out.write("\n");
 
    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String phone = request.getParameter("phone");
    String address = request.getParameter("address");
    String message = request.getParameter("message");


    if (name != null && email != null && phone != null && address != null && message != null) {
        try {
       
            String dbURL = "jdbc:mysql://localhost:3306/sonu";
            String dbUser = "root";
            String dbPassword = "Sakshi_25!Par#12"; 

            
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(dbURL, dbUser, dbPassword);

            
            String query = "INSERT INTO contact_messages (name, email, phone, address, message) VALUES (?, ?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(query);

            
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, phone);
            ps.setString(4, address);
            ps.setString(5, message);

            
            ps.executeUpdate();

            ps.close();
            conn.close();

          
            session.setAttribute("successMessage", "Your message has been sent successfully!");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

      out.write("\n");
      out.write("\n");
      out.write("  \n");
      out.write("    <div class=\"container\">\n");
      out.write("        <h1>Contact Us</h1>\n");
      out.write("        <p>We would love to hear from you! Please fill out the form below and we'll get back to you as soon as possible.</p>\n");
      out.write("    </div>\n");
      out.write("\n");
      out.write("  \n");
      out.write("    <div class=\"container\">\n");
      out.write("        ");

            String successMessage = (String) session.getAttribute("successMessage");
            if (successMessage != null) {
        
      out.write("\n");
      out.write("            <div class=\"success-message\">");
      out.print( successMessage );
      out.write("</div>\n");
      out.write("        ");

                session.removeAttribute("successMessage"); 
            }
        
      out.write("\n");
      out.write("    </div>\n");
      out.write("\n");
      out.write("   \n");
      out.write("    <div class=\"container\">\n");
      out.write("        <div class=\"contact-form\">\n");
      out.write("            <form method=\"post\">\n");
      out.write("                <label for=\"name\">Your Name:</label>\n");
      out.write("                <input type=\"text\" id=\"name\" name=\"name\" required>\n");
      out.write("\n");
      out.write("                <label for=\"email\">Your Email:</label>\n");
      out.write("                <input type=\"email\" id=\"email\" name=\"email\" required>\n");
      out.write("\n");
      out.write("                <label for=\"phone\">Your Phone Number:</label>\n");
      out.write("                <input type=\"tel\" id=\"phone\" name=\"phone\" required>\n");
      out.write("\n");
      out.write("                <label for=\"address\">Your Address:</label>\n");
      out.write("                <textarea id=\"address\" name=\"address\" rows=\"3\" required></textarea>\n");
      out.write("\n");
      out.write("                <label for=\"message\">Your Message:</label>\n");
      out.write("                <textarea id=\"message\" name=\"message\" rows=\"5\" required></textarea>\n");
      out.write("\n");
      out.write("                <button type=\"submit\">Send Message</button>\n");
      out.write("            </form>\n");
      out.write("        </div>\n");
      out.write("    </div>\n");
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
