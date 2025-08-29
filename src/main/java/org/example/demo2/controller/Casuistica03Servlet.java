package org.example.demo2.controller;

import java.io.IOException;

import org.example.demo2.model.C03Request;
import org.example.demo2.model.C03Result;
import org.example.demo2.service.Casuistica03Service;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class Casuistica03Servlet extends HttpServlet {
  private final Casuistica03Service service = new Casuistica03Service();

  @Override protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
    req.getRequestDispatcher("/casuistica03.jsp").forward(req, resp);
  }

  @Override protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
    C03Request r = new C03Request();
    String prenda = req.getParameter("prenda");
    String categoria = req.getParameter("categoria");
    
    r.setPrenda(prenda);
    r.setUnidades(Integer.parseInt(req.getParameter("unidades")));
    r.setCategoria(categoria);
    
    double tarifa = 0.0;
    switch (prenda.toUpperCase()) {
      case "POLO":
        tarifa = 0.50;
        break;
      case "CAMISA":
        tarifa = 1.00;
        break;
      case "PANTALON":
        tarifa = 1.50;
        break;
      default:
        tarifa = Double.parseDouble(req.getParameter("tarifaUnidad"));
    }
    r.setTarifaUnidad(tarifa);
    
    r.setBonoA(250.0);
    r.setBonoB(150.0);
    r.setBonoC(100.0);
    r.setBonoD(50.0);

    C03Result out = service.calcular(r);
    req.setAttribute("result", out);
    req.getRequestDispatcher("/result03.jsp").forward(req, resp);
  }

  private double parseOr(String s, double def){ try { return Double.parseDouble(s);} catch(Exception e){ return def; } }
}
