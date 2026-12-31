within OpAmps.Utilities;
model Pt100
  extends Modelica.Electrical.Analog.Interfaces.TwoPin;
  SI.Current i=p.i "Current through Pt100";
  parameter SI.Resistance Rref=100 "Resistance at Tref";
  parameter SI.Temperature Tref(displayUnit="degC")=273.15 "Reference temperature";
  parameter SI.LinearTemperatureCoefficient alpha=0.00385 "Temperature coefficient";
  extends Modelica.Electrical.Analog.Interfaces.PartialConditionalHeatPort;
  Modelica.Electrical.Analog.Basic.Resistor resistor(
    R=Rref,
    T_ref=Tref,
    alpha=alpha,
    useHeatPort=true)
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));
  Modelica.Electrical.Analog.Interfaces.PositivePin p1 "Positive electrical pin"
    annotation (Placement(transformation(extent={{-80,90},{-60,110}})));
  Modelica.Electrical.Analog.Interfaces.NegativePin n1 "Negative electrical pin"
    annotation (Placement(transformation(extent={{60,90},{80,110}})));
equation
  connect(p, resistor.p)
    annotation (Line(points={{-100,0},{-10,0}}, color={0,0,255}));
  connect(resistor.n, n)
    annotation (Line(points={{10,0},{100,0}}, color={0,0,255}));
  connect(resistor.heatPort, internalHeatPort)
    annotation (Line(points={{0,-10},{0,-80}}, color={191,0,0}));
  connect(resistor.n, n1)
    annotation (Line(points={{10,0},{70,0},{70,100}}, color={0,0,255}));
  connect(resistor.p, p1)
    annotation (Line(points={{-10,0},{-70,0},{-70,100}}, color={0,0,255}));
  annotation (Icon(graphics={
        Rectangle(
          extent={{-70,30},{70,-30}},
          lineColor={0,0,255},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Line(points={{-90,0},{-70,0}}, color={0,0,255}),
        Line(points={{70,0},{90,0}}, color={0,0,255}),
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
