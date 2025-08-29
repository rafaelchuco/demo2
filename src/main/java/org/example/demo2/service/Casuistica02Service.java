package org.example.demo2.service;

import org.example.demo2.model.C02Request;
import org.example.demo2.model.C02Result;

public class Casuistica02Service {
  private static final double PORC_HIJO = 0.015;
  private static final int MAX_HIJOS_BONO = 6;

  public C02Result calcular(C02Request req){
    C02Result out = new C02Result();
    out.setSueldoBase(req.getSueldoBase());
    out.setEstadoCivil(req.getEstadoCivil());
    out.setHijos(req.getHijos());

    int hijosTomados = Math.min(req.getHijos(), MAX_HIJOS_BONO);
    double bonifHijos = req.getSueldoBase() * PORC_HIJO * hijosTomados;

    out.setBonifEstado(req.getBonifEstado());
    out.setBonifHijos(bonifHijos);
    out.setNeto(req.getSueldoBase() + req.getBonifEstado() + bonifHijos);
    return out;
  }
}
