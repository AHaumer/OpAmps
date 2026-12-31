within OpAmps.Utilities;
model SgFullBridge "Strain gauge full bridge"
  extends Modelica.Blocks.Icons.Block;
  extends Modelica.Electrical.Analog.Interfaces.FourPin;
  parameter SI.Resistance R0=120 "Base resistance";
  parameter Real k=2 "Gauge factor";
  Modelica.Blocks.Interfaces.RealInput eps annotation (Placement(transformation(
        extent={{-20,-20},{20,20}},
        origin={0,-120},
        rotation=90), iconTransformation(
        extent={{-20,-20},{20,20}},
        origin={0,-120},
        rotation=90)));
  Modelica.Electrical.Analog.Basic.VariableResistor resistor1 annotation (
      Placement(transformation(
        extent={{-10,-10},{10,10}},
        origin={-80,40},
        rotation=270)));
  Modelica.Electrical.Analog.Basic.VariableResistor resistor4 annotation (
      Placement(transformation(
        extent={{-10,-10},{10,10}},
        origin={-80,-40},
        rotation=270)));
  Modelica.Electrical.Analog.Basic.VariableResistor resistor2 annotation (
      Placement(transformation(
        extent={{-10,10},{10,-10}},
        origin={80,40},
        rotation=270)));
  Modelica.Electrical.Analog.Basic.VariableResistor resistor3 annotation (
      Placement(transformation(
        extent={{-10,10},{10,-10}},
        origin={80,-40},
        rotation=270)));
  LinearDependency linearDependency1(y0=R0, k=-k) annotation (Placement(
        transformation(
        extent={{-10,10},{10,-10}},
        origin={-30,0},
        rotation=180)));
  LinearDependency linearDependency2(y0=R0, k=+k) annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        origin={30,0},
        rotation=0)));
equation
  connect(resistor4.n, resistor3.n) annotation (Line(points={{-80,-50},{-80,-60},
          {80,-60},{80,-50}}, color={0,0,255}));
  connect(resistor3.p, resistor2.n)
    annotation (Line(points={{80,-30},{80,30}}, color={0,0,255}));
  connect(resistor4.p, resistor1.n)
    annotation (Line(points={{-80,-30},{-80,30}}, color={0,0,255}));
  connect(resistor1.p, resistor2.p) annotation (Line(points={{-80,50},{-80,60},{
          80,60},{80,50}}, color={0,0,255}));
  connect(p1, resistor1.p)
    annotation (Line(points={{-100,100},{-80,100},{-80,50}}, color={0,0,255}));
  connect(resistor4.n, n1) annotation (Line(points={{-80,-50},{-80,-100},{-100,-100}},
        color={0,0,255}));
  connect(n2, resistor2.n) annotation (Line(points={{100,-100},{100,0},{80,0},{80,
          30}}, color={0,0,255}));
  connect(p2, resistor1.n) annotation (Line(points={{100,100},{98,100},{98,80},{
          -100,80},{-100,0},{-80,0},{-80,30}}, color={0,0,255}));
  connect(linearDependency1.y, resistor1.R) annotation (Line(points={{-41,0},{-60,
          0},{-60,40},{-68,40}}, color={0,0,127}));
  connect(linearDependency2.y, resistor2.R)
    annotation (Line(points={{41,0},{60,0},{60,40},{68,40}}, color={0,0,127}));
  connect(eps, linearDependency1.u)
    annotation (Line(points={{0,-120},{0,0},{-18,0}}, color={0,0,127}));
  connect(eps, linearDependency2.u)
    annotation (Line(points={{0,-120},{0,0},{18,0}}, color={0,0,127}));
  connect(linearDependency2.y, resistor4.R) annotation (Line(points={{41,0},{50,
          0},{50,-32},{-60,-32},{-60,-40},{-68,-40}}, color={0,0,127}));
  connect(linearDependency1.y, resistor3.R) annotation (Line(points={{-41,0},{-50,
          0},{-50,-40},{68,-40}}, color={0,0,127}));
  annotation (Icon(graphics={
        Line(points={{-70,-80},{-70,80}}, color={0,0,255}),
        Line(points={{-50,-80},{-50,80}}, color={0,0,255}),
        Line(points={{-30,-80},{-30,80}}, color={0,0,255}),
        Ellipse(
          extent={{-50,-70},{-30,-90}},
          lineColor={0,0,255},
          startAngle=0,
          endAngle=180,
          closure=EllipseClosure.None),
        Ellipse(
          extent={{-70,90},{-50,70}},
          lineColor={0,0,255},
          startAngle=180,
          endAngle=360,
          closure=EllipseClosure.None),
        Ellipse(
          extent={{-30,90},{-10,70}},
          lineColor={0,0,255},
          startAngle=180,
          endAngle=360,
          closure=EllipseClosure.None),
        Line(points={{-10,-80},{-10,80}}, color={0,0,255}),
        Ellipse(
          extent={{-10,-70},{10,-90}},
          lineColor={0,0,255},
          startAngle=0,
          endAngle=180,
          closure=EllipseClosure.None),
        Line(points={{10,-80},{10,80}}, color={0,0,255}),
        Ellipse(
          extent={{10,90},{30,70}},
          lineColor={0,0,255},
          startAngle=180,
          endAngle=360,
          closure=EllipseClosure.None),
        Line(points={{30,-80},{30,80}}, color={0,0,255}),
        Ellipse(
          extent={{30,-70},{50,-90}},
          lineColor={0,0,255},
          startAngle=0,
          endAngle=180,
          closure=EllipseClosure.None),
        Line(points={{50,-80},{50,80}}, color={0,0,255}),
        Ellipse(
          extent={{50,90},{70,70}},
          lineColor={0,0,255},
          startAngle=180,
          endAngle=360,
          closure=EllipseClosure.None),
        Line(points={{70,-80},{70,80}}, color={0,0,255}),
        Rectangle(
          extent={{-72,-80},{-66,-90}},
          lineColor={0,0,255},
          fillColor={0,0,255},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{66,-80},{72,-90}},
          lineColor={0,0,255},
          fillColor={0,0,255},
          fillPattern=FillPattern.Solid)}), Documentation(info="<html>
<p>
Thhis is a model for a strain gauge full bridge. 
The influence of the elongation at the input <code>eps</code> is positive on the upper left and lower right, 
and negative on the upper right and lower left resistor.<br>
Meaningful elongation is up to 0.2 &percnt;. 
</p>
</html>"));
end SgFullBridge;
