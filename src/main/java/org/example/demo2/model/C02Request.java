package org.example.demo2.model;

public class C02Request {
  private double sueldoBase;
  private String estadoCivil;
  private int hijos;
  private double bonifEstado;

  public double getSueldoBase(){ return sueldoBase; }
  public void setSueldoBase(double v){ sueldoBase=v; }
  public String getEstadoCivil(){ return estadoCivil; }
  public void setEstadoCivil(String s){ estadoCivil=s; }
  public int getHijos(){ return hijos; }
  public void setHijos(int h){ hijos=h; }
  public double getBonifEstado(){ return bonifEstado; }
  public void setBonifEstado(double v){ bonifEstado=v; }
}
