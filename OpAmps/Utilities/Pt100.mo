within OpAmps.Utilities;
model Pt100 "Temperature dependent electrical resistor"
  import Modelica.Units.Conversions.from_degC;
  parameter SI.Resistance R=100 "Resistance at temperature T_ref";
  parameter SI.Temperature T_ref(displayUnit="degC")=273.15 "Reference temperature";
  parameter SI.LinearTemperatureCoefficient alpha=3.9083e-3
    "Linear temperature coefficient of resistance";
  parameter SI.QuadraticTemperatureCoefficient beta=-5.775e-7
    "Quadratic temperature coefficient of resistance";
  extends Modelica.Electrical.Analog.Interfaces.OnePort;
  extends Modelica.Electrical.Analog.Interfaces.ConditionalHeatPort(T=T_ref);
  Modelica.Units.SI.Resistance R_actual "Actual resistance";
  Modelica.Electrical.Analog.Interfaces.PositivePin p1 "Positive electrical pin"
    annotation (Placement(transformation(extent={{-80,90},{-60,110}}),
        iconTransformation(extent={{-80,90},{-60,110}})));
  Modelica.Electrical.Analog.Interfaces.NegativePin n1 "Negative electrical pin"
    annotation (Placement(transformation(extent={{60,90},{80,110}}),
        iconTransformation(extent={{60,90},{80,110}})));
equation
  assert(T_heatPort >= from_degC(0), "Temperature outside scope of model!");
  assert(T_heatPort <= from_degC(850), "Temperature outside scope of model!");
  R_actual = R*(1 + alpha*(T_heatPort - T_ref) + beta*(T_heatPort - T_ref)^2);
  v = R_actual*i;
  LossPower = v*i;
  p1.v = p.v;
  n1.v = n.v;
  annotation (
    Documentation(info="<html>
<p>
This is a model of a temperature dependent resistor, especially a Pt100 or Pt100.<br>
The parameters of LinearTemperatureCoefficient alpha and QuadraticTemperatureCoefficient beta are 
according to the Callendar-Van-Dusen equation in the temoerature range 0&deg;C &lt; T &lt; 850&deg;C.
</p>
</html>"),
    Icon(coordinateSystem(preserveAspectRatio=true, extent={{-100,-100},{100,
            100}}), graphics={
        Rectangle(
          extent={{-70,30},{70,-30}},
          lineColor={0,0,255},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Line(points={{-90,0},{-70,0}}, color={0,0,255}),
        Line(points={{70,0},{90,0}}, color={0,0,255}),
        Line(
          visible=useHeatPort,
          points={{0,-100},{0,-30}},
          color={127,0,0},
          pattern=LinePattern.Dot),
        Text(
          extent={{-150,-40},{150,-80}},
          textString="%name",
          textColor={0,0,255}),
        Line(points={{-10,0},{50,0}},  color={0,0,255},
          origin={-70,40},
          rotation=90),
        Line(points={{-10,0},{50,0}},  color={0,0,255},
          origin={70,40},
          rotation=90)}));
end Pt100;
