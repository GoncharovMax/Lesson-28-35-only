import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/SaveRequest")
public class SaveRequestServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String name = req.getParameter("name");
        String message = req.getParameter("message");

        if (name == null || name.trim().isEmpty() || message == null || message.trim().isEmpty()) {
            req.setAttribute("error", true);
            req.setAttribute("name", name);
            req.setAttribute("message", message);
            req.getRequestDispatcher("/save-request.jsp").forward(req, resp);
        } else {
            HttpSession session = req.getSession();
            session.setAttribute("name", name);
            session.setAttribute("message", message);
            resp.sendRedirect(req.getContextPath() + "/success.jsp");
        }
    }
}