within OpAmps.OpAmpCicruits;
model Gain
  extends BaseClasses.PartialOpAmpCircuit;
  parameter Real k=1 "Amplification";
  parameter SI.Resistance R1=1000 "Resistance at negative pin";
  parameter SI.Resistance R2=k*R1 "Calculated resistance to reach desired amplification k";

  Modelica.Electrical.Analog.Basic.Resistor r2(final R=R2) annotation (
      Placement(transformation(
        extent={{-10,10},{10,-10}},
        rotation=180,
        origin={0,30})));
  Modelica.Electrical.Analog.Basic.Resistor r1(final R=R1) annotation (
      Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=0,
        origin={-40,30})));
equation
  connect(opAmp.in_p, n2) annotation (Line(points={{-10,-6},{-20,-6},{-20,-100},
          {100,-100}}, color={0,0,255}));
  connect(r1.n, r2.n)
    annotation (Line(points={{-30,30},{-10,30}}, color={0,0,255}));
  connect(opAmp.in_n, r2.n) annotation (Line(points={{-10,6},{-20,6},{-20,30},{
          -10,30}}, color={0,0,255}));
  connect(opAmp.out, r2.p)
    annotation (Line(points={{10,0},{20,0},{20,30},{10,30}}, color={0,0,255}));
  connect(r1.p, p1)
    annotation (Line(points={{-50,30},{-100,30},{-100,100}}, color={0,0,255}));
  connect(opAmp.out, p2)
    annotation (Line(points={{10,0},{100,0},{100,100}}, color={0,0,255}));
  annotation (Icon(graphics={
        Polygon(
          points={{-80,90},{-88,68},{-72,68},{-80,90}},
          lineColor={192,192,192},
          fillColor={192,192,192},
          fillPattern=FillPattern.Solid),
        Line(points={{-80,78},{-80,-90}}, color={192,192,192}),
        Line(points={{-90,-80},{82,-80}}, color={192,192,192}),
        Polygon(
          points={{90,-80},{68,-72},{68,-88},{90,-80}},
          lineColor={192,192,192},
          fillColor={192,192,192},
          fillPattern=FillPattern.Solid),
        Line(points={{-80,-80},{-80,40},{60,40}},                color = {0,0,127})}));
end Gain;
