package org.example.demo2.service;

import org.example.demo2.model.C03Request;
import org.example.demo2.model.C03Result;

public class Casuistica03Service {
  public C03Result calcular(C03Request r){
    C03Result out = new C03Result();
    out.setPrenda(r.getPrenda());
    out.setUnidades(r.getUnidades());
    out.setTarifa(r.getTarifaUnidad());

    double ingreso = r.getUnidades() * r.getTarifaUnidad();
    out.setIngresoBruto(ingreso);

    double bonificacion = 0.0;
    if (r.getUnidades() > 700){
      switch (r.getCategoria()){
        case "A": bonificacion = r.getBonoA(); break;
        case "B": bonificacion = r.getBonoB(); break;
        case "C": bonificacion = r.getBonoC(); break;
        case "D": bonificacion = r.getBonoD(); break;
      }
      out.setDetalleBono(">700 unidades, cat. " + r.getCategoria() + " (S/" + bonificacion + ")");
    } else {
      out.setDetalleBono("No aplica bonificación (≤700 unidades)");
    }
    out.setBonificacion(bonificacion);

    double base = ingreso + bonificacion;
    double imp = base * 0.09;
    double seg = Math.min(base * 0.02, 20.0);
    double sol = base * 0.01;
    out.setImpuesto(imp); 
    out.setSeguro(seg); 
    out.setSolidaridad(sol);
    out.setNeto(base - imp - seg - sol);
    return out;
  }
}
