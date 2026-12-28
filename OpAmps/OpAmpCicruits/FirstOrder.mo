within OpAmps.OpAmpCicruits;
model FirstOrder
  extends BaseClasses.PartialOpAmpCircuit(v2(start=0), opAmp(v_in(fixed=true))
                                                     );
  parameter Real k(final min=0)=1 "Desired amplification";
  parameter SI.Time T "Time constant";
  parameter SI.Resistance R1=1000 "Resistance at negative input of OpAmp";
  parameter SI.Resistance R2=k*R1 "Calculated resistance to reach k";
  parameter SI.Capacitance C=T/R2 "Calculated capacitance to reach T";
  Modelica.Electrical.Analog.Basic.Resistor r1(R=R1)
    annotation (Placement(transformation(extent={{-50,20},{-30,40}})));
  Modelica.Electrical.Analog.Basic.Resistor r2(R=R2)
    annotation (Placement(transformation(extent={{10,20},{-10,40}})));
  Modelica.Electrical.Analog.Basic.Capacitor c(
                                                              C=C)
    annotation (Placement(transformation(extent={{10,42},{-10,62}})));
equation
  connect(opAmp.out, r2.p)
    annotation (Line(points={{10,0},{20,0},{20,30},{10,30}}, color={0,0,255}));
  connect(r2.p, c.p) annotation (Line(points={{10,30},{20,30},{20,52},{10,52}},
        color={0,0,255}));
  connect(r2.n, r1.n)
    annotation (Line(points={{-10,30},{-30,30}}, color={0,0,255}));
  connect(c.n, r1.n) annotation (Line(points={{-10,52},{-20,52},{-20,30},{-30,30}},
        color={0,0,255}));
  connect(opAmp.in_n, r1.n) annotation (Line(points={{-10,6},{-20,6},{-20,30},{-30,
          30}}, color={0,0,255}));
  connect(opAmp.in_p, n2) annotation (Line(points={{-10,-6},{-20,-6},{-20,-100},
          {100,-100}}, color={0,0,255}));
  connect(r1.p, p1)
    annotation (Line(points={{-50,30},{-100,30},{-100,100}}, color={0,0,255}));
  connect(opAmp.out, p2)
    annotation (Line(points={{10,0},{100,0},{100,100}}, color={0,0,255}));
  annotation (Icon(graphics={
  Line(points={{-80,78},{-80,-90}},
    color={192,192,192}),
  Polygon(lineColor={192,192,192},
    fillColor={192,192,192},
    fillPattern=FillPattern.Solid,
    points={{-80,90},{-88,68},{-72,68},{-80,90}}),
  Line(points={{-90,-80},{82,-80}},
    color={192,192,192}),
  Polygon(lineColor={192,192,192},
    fillColor={192,192,192},
    fillPattern=FillPattern.Solid,
    points={{90,-80},{68,-72},{68,-88},{90,-80}}),
  Line(origin={-26.667,6.667},
      points = {{106.667,43.333},{-13.333,29.333},{-53.333,-86.667}},
      color = {0,0,127},
      smooth = Smooth.Bezier)}));
end FirstOrder;
