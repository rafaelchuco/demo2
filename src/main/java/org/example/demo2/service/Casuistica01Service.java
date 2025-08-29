package org.example.demo2.service;

import org.example.demo2.model.C01Request;
import org.example.demo2.model.C01Result;
import java.util.HashMap;
import java.util.Map;

public class Casuistica01Service {
  // Tabla de descuentos
  private static final Map<String, Double> TABLA = new HashMap<>();
  static {
    TABLA.put("NACIONAL-A", 50.0);
    TABLA.put("NACIONAL-B", 40.0);
    TABLA.put("NACIONAL-C", 30.0);
    TABLA.put("PARTICULAR-A", 25.0);
    TABLA.put("PARTICULAR-B", 20.0);
    TABLA.put("PARTICULAR-C", 15.0);
  }

  public C01Result calcular(C01Request req){
    C01Result out = new C01Result();
    out.setCuota(req.getCuota());
    out.setColegio(req.getColegio());
    out.setCategoria(req.getCategoria());

    String key = req.getColegio().toUpperCase() + "-" + req.getCategoria().toUpperCase();
    double porcentaje = TABLA.getOrDefault(key, 0.0);

    double desc = req.getCuota() * (porcentaje/100.0);
    out.setPorcentaje(porcentaje);
    out.setDescuento(desc);
    out.setTotal(req.getCuota() - desc);
    return out;
  }
}
