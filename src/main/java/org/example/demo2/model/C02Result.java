package org.example.demo2.model;

import java.util.Locale;

public class C02Result {
  private double sueldoBase, bonifEstado, bonifHijos, neto;
  private String estadoCivil; private int hijos;

  public static String fmt(double v){ return String.format(Locale.US,"%.2f", v); }
  public String getSueldoBaseFmt(){ return fmt(sueldoBase); }
  public String getBonifEstadoFmt(){ return fmt(bonifEstado); }
  public String getBonifHijosFmt(){ return fmt(bonifHijos); }
  public String getNetoFmt(){ return fmt(neto); }

  public double getSueldoBase(){ return sueldoBase; }
  public void setSueldoBase(double v){ sueldoBase=v; }
  public double getBonifEstado(){ return bonifEstado; }
  public void setBonifEstado(double v){ bonifEstado=v; }
  public double getBonifHijos(){ return bonifHijos; }
  public void setBonifHijos(double v){ bonifHijos=v; }
  public double getNeto(){ return neto; }
  public void setNeto(double v){ neto=v; }
  public String getEstadoCivil(){ return estadoCivil; }
  public void setEstadoCivil(String s){ estadoCivil=s; }
  public int getHijos(){ return hijos; }
  public void setHijos(int h){ hijos=h; }
}
