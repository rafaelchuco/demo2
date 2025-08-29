package org.example.demo2.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import org.example.demo2.model.C01Request;
import org.example.demo2.model.C01Result;
import org.example.demo2.service.Casuistica01Service;
import java.io.IOException;

public class Casuistica01Servlet extends HttpServlet {
  private final Casuistica01Service service = new Casuistica01Service();

  @Override protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
    req.getRequestDispatcher("/casuistica01.jsp").forward(req, resp);
  }

  @Override protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
    C01Request r = new C01Request();
    r.setCuota(Double.parseDouble(req.getParameter("cuota")));
    r.setColegio(req.getParameter("colegio"));
    r.setCategoria(req.getParameter("categoria"));

    C01Result out = service.calcular(r);
    req.setAttribute("result", out);
    req.getRequestDispatcher("/result01.jsp").forward(req, resp);
  }
}
