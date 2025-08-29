package org.example.demo2.controller;

import java.io.IOException;

import org.example.demo2.model.C02Request;
import org.example.demo2.model.C02Result;
import org.example.demo2.service.Casuistica02Service;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class Casuistica02Servlet extends HttpServlet {
  private final Casuistica02Service service = new Casuistica02Service();

  @Override protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
    req.getRequestDispatcher("/casuistica02.jsp").forward(req, resp);
  }

  @Override protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
    C02Request r = new C02Request();
    double sueldoBase = Double.parseDouble(req.getParameter("sueldoBase"));
    String estadoCivil = req.getParameter("estadoCivil");
    
    r.setSueldoBase(sueldoBase);
    r.setEstadoCivil(estadoCivil);
    r.setHijos(Integer.parseInt(req.getParameter("hijos")));
    
    double bonifEstado = 0.0;
    switch (estadoCivil.toUpperCase()) {
      case "CASADO":
        bonifEstado = sueldoBase * 0.13; // 13%
        break;
      case "VIUDO":
        bonifEstado = sueldoBase * 0.15; // 15%
        break;
      case "SOLTERO":
        bonifEstado = sueldoBase * 0.05; // 5%
        break;
      default:
        bonifEstado = 0.0;
    }
    
    r.setBonifEstado(bonifEstado);

    C02Result out = service.calcular(r);
    req.setAttribute("result", out);
    req.getRequestDispatcher("/result02.jsp").forward(req, resp);
  }
}
