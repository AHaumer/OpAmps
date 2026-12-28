within ;
package OpAmps
  extends Modelica.Icons.Package;
  import Modelica.Units.SI;
  import Modelica.Constants.pi;

  annotation (uses(Modelica(version="4.1.0")),
    version="1.x.x dev", versionDate="2026-xx-xx",
    Icon(graphics={
        Polygon(
          points={{70,0},{-70,80},{-70,-80},{70,0}},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,255}),
        Line(points={{-60,50},{-40,50}}, color={0,0,255}),
        Line(points={{-60,-50},{-40,-50}}, color={0,0,255}),
        Line(points={{-50,-40},{-50,-60}}, color={0,0,255})}),
    Documentation(info="<html>
<p>
This library provides a rather realistic model of an operational amplifier and demonstrates various circuits based on operational amplifiers.
</p>
</html>"));
end OpAmps;
