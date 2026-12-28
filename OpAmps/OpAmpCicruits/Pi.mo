within OpAmps.OpAmpCicruits;
model Pi
  extends BaseClasses.PartialOpAmpCircuit(v2(start=0), opAmp(v_in(fixed=true))
                                                     );
  parameter Real k(final min=0)=1 "Desired amplification";
  parameter SI.Time T "Time constant";
  parameter SI.Resistance R1=1000 "Resistance at negative input of OpAmp";
  parameter SI.Resistance R2=k*R1 "Calculated resistance to reach k";
  parameter SI.Capacitance C=T/k/R1 "Calculated capacitance to reach T";
  Modelica.Electrical.Analog.Basic.Resistor r1(R=R1)
    annotation (Placement(transformation(extent={{-50,20},{-30,40}})));
  Modelica.Electrical.Analog.Basic.Resistor r2(R=R2)
    annotation (Placement(transformation(extent={{10,20},{-10,40}})));
  Modelica.Electrical.Analog.Basic.Capacitor c(                          C=C)
    annotation (Placement(transformation(extent={{40,20},{20,40}})));
equation
  connect(r1.n, r2.n)
    annotation (Line(points={{-30,30},{-10,30}}, color={0,0,255}));
  connect(opAmp.in_n, r2.n) annotation (Line(points={{-10,6},{-20,6},{-20,30},{-10,
          30}}, color={0,0,255}));
  connect(opAmp.out, p2)
    annotation (Line(points={{10,0},{100,0},{100,100}}, color={0,0,255}));
  connect(r2.p, c.n)
    annotation (Line(points={{10,30},{20,30}}, color={0,0,255}));
  connect(c.p, p2) annotation (Line(points={{40,30},{50,30},{50,0},{100,0},{100,
          100}}, color={0,0,255}));
  connect(opAmp.in_p, n2) annotation (Line(points={{-10,-6},{-20,-6},{-20,-100},
          {100,-100}}, color={0,0,255}));
  connect(r1.p, p1)
    annotation (Line(points={{-50,30},{-100,30},{-100,100}}, color={0,0,255}));
  annotation (Icon(graphics={
        Line(points={{-80,78},{-80,-90}}, color={192,192,192}),
        Polygon(
          points={{-80,90},{-88,68},{-72,68},{-80,90}},
          lineColor={192,192,192},
          fillColor={192,192,192},
          fillPattern=FillPattern.Solid),
        Line(points={{-90,-80},{82,-80}}, color={192,192,192}),
        Polygon(
          points={{90,-80},{68,-72},{68,-88},{90,-80}},
          lineColor={192,192,192},
          fillColor={192,192,192},
          fillPattern=FillPattern.Solid),
        Line(points={{-80,-80},{-80,-20},{60,80}},               color = {0,0,127})}));
end Pi;
