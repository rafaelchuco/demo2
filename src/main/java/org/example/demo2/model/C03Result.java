package org.example.demo2.model;

import java.util.Locale;

public class C03Result {
  private String prenda, detalleBono;
  private int unidades;
  private double tarifa, ingresoBruto, bonificacion, impuesto, seguro, solidaridad, neto;

  public static String fmt(double v){ return String.format(Locale.US,"%.2f", v); }

  public String getPrenda(){ return prenda; }
  public void setPrenda(String s){ prenda=s; }
  public int getUnidades(){ return unidades; }
  public void setUnidades(int i){ unidades=i; }
  public String getTarifaFmt(){ return fmt(tarifa); }
  public void setTarifa(double t){ tarifa=t; }
  public String getIngresoBrutoFmt(){ return fmt(ingresoBruto); }
  public void setIngresoBruto(double v){ ingresoBruto=v; }
  public String getBonificacionFmt(){ return fmt(bonificacion); }
  public void setBonificacion(double v){ bonificacion=v; }
  public String getImpuestoFmt(){ return fmt(impuesto); }
  public void setImpuesto(double v){ impuesto=v; }
  public String getSeguroFmt(){ return fmt(seguro); }
  public void setSeguro(double v){ seguro=v; }
  public String getSolidaridadFmt(){ return fmt(solidaridad); }
  public void setSolidaridad(double v){ solidaridad=v; }
  public String getNetoFmt(){ return fmt(neto); }
  public void setNeto(double v){ neto=v; }
  public String getDetalleBono(){ return detalleBono; }
  public void setDetalleBono(String s){ detalleBono=s; }
}
