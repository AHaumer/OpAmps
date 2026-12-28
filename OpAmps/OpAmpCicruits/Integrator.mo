within OpAmps.OpAmpCicruits;
model Integrator
  extends BaseClasses.PartialOpAmpCircuit(v2(start=0), opAmp(v_in(fixed=true))
                                                     );
  parameter Real k(final min=0)=1 "Desired amplification at frequency f";
  parameter SI.Frequency f "Frequency";
  parameter SI.Resistance R=1000 "Resistance at negative input of OpAmp";
  parameter SI.Capacitance C=1/k/(2*pi*f*R) "Calculated capacitance to reach desired amplification k";
  Modelica.Electrical.Analog.Basic.Resistor r(final R=R)
    annotation (Placement(transformation(extent={{-50,20},{-30,40}})));
  Modelica.Electrical.Analog.Basic.Capacitor c(
                                                                         final
      C=C)
    annotation (Placement(transformation(extent={{10,20},{-10,40}})));
equation
  connect(c.p, opAmp.out)
    annotation (Line(points={{10,30},{20,30},{20,0},{10,0}}, color={0,0,255}));
  connect(c.n, r.n)
    annotation (Line(points={{-10,30},{-30,30}}, color={0,0,255}));
  connect(opAmp.in_n, r.n) annotation (Line(points={{-10,6},{-20,6},{-20,30},{-30,
          30}}, color={0,0,255}));
  connect(r.p, p1)
    annotation (Line(points={{-50,30},{-100,30},{-100,100}}, color={0,0,255}));
  connect(opAmp.out, p2)
    annotation (Line(points={{10,0},{100,0},{100,100}}, color={0,0,255}));
  connect(opAmp.in_p, n2) annotation (Line(points={{-10,-6},{-20,-6},{-20,-100},
          {100,-100}}, color={0,0,255}));
  annotation (Icon(graphics={
          Polygon(
            lineColor={192,192,192},
            fillColor={192,192,192},
            fillPattern=FillPattern.Solid,
            points={{90,-80},{68,-72},{68,-88},{90,-80}}),
          Line(
            points={{-90,-80},{82,-80}},
            color={192,192,192}),
          Line(
            points={{-80,78},{-80,-90}},
            color={192,192,192}),
          Polygon(
            lineColor={192,192,192},
            fillColor={192,192,192},
            fillPattern=FillPattern.Solid,
            points={{-80,90},{-88,68},{-72,68},{-80,90}}),
          Line(
            points={{-80,-80},{80,80}},
            color={0,0,127})}));
end Integrator;
