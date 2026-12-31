within OpAmps.OpAmpCicruits;
model Antoniou "Simulated inductor"
  parameter SI.Inductance L=10e-3 "Desired Inductor";
  parameter SI.Resistance R1=0.5e3 "Resistor 1";
  parameter SI.Resistance R2=5.0e3 "Resistor 2";
  parameter SI.Resistance R3=5.0e3 "Resistor 3";
  parameter SI.Resistance R5=5.0e3 "Resistor 4";
  parameter SI.Capacitance C=L*R2/(R1*R3*R5) "Capacitor C";
  parameter OpAmps.DataRecords.OpAmpData opAmpData
    annotation (choicesAllMatching=true, Placement(transformation(extent={{70,70},
            {90,90}})));
  parameter SI.Voltage Vps= +15 "Positive supply voltage";
  parameter SI.Voltage Vns=-Vps "Negative supply voltage";
  SI.Voltage vc(start=0)=z4.v "Capacitor voltage";
  SI.Current i(start=0)=pin_p.i "Current of component";
  Modelica.Electrical.Analog.Interfaces.PositivePin pin_p
    annotation (Placement(transformation(extent={{-10,90},{10,110}})));
  Modelica.Electrical.Analog.Basic.Ground ground
    annotation (Placement(transformation(extent={{-10,-100},{10,-80}})));
  Modelica.Electrical.Analog.Basic.Resistor z1(R=R1)
    annotation (Placement(transformation(extent={{-10,-10},{10,10}},
        origin={0,80},
        rotation=270)));
  Modelica.Electrical.Analog.Basic.Resistor z2(R=R2)
    annotation (Placement(transformation(extent={{-10,-10},{10,10}},
        origin={0,40},
        rotation=270)));
  Modelica.Electrical.Analog.Basic.Resistor z3(R=R3)
    annotation (Placement(transformation(extent={{-10,-10},{10,10}},
        rotation=270,
        origin={0,10})));
  Modelica.Electrical.Analog.Basic.Resistor z5(R=R5)
    annotation (Placement(transformation(extent={{-10,-10},{10,10}},
        origin={0,-60},
        rotation=270)));
  Modelica.Electrical.Analog.Basic.Capacitor z4(C=C) annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        origin={0,-30},
        rotation=270)));
  OpAmpModels.OpAmpLimited opAmp1(
    opAmpData=opAmpData,
    Vps=Vps,
    Vns=Vns)
    annotation (Placement(transformation(extent={{30,70},{50,50}})));
  OpAmpModels.OpAmpLimited opAmp2(
    opAmpData=opAmpData,
    Vps=Vps,
    Vns=Vns)
    annotation (Placement(transformation(extent={{-30,-20},{-50,0}})));
protected
  //additional initialization
  SI.Current iz2(start=0)=z2.i;
equation
  connect(pin_p,z1 .p)
    annotation (Line(points={{0,100},{0,90}}, color={0,0,255}));
  connect(z1.n,z2 .p)
    annotation (Line(points={{0,70},{0,50}}, color={0,0,255}));
  connect(z2.n,z3 .p)
    annotation (Line(points={{0,30},{0,20}}, color={0,0,255}));
  connect(z3.n, z4.p)
    annotation (Line(points={{0,0},{0,-20}}, color={0,0,255}));
  connect(z4.n, z5.p)
    annotation (Line(points={{0,-40},{0,-50}}, color={0,0,255}));
  connect(z5.n, ground.p)
    annotation (Line(points={{0,-70},{0,-80}}, color={0,0,255}));
  connect(z1.p, opAmp1.in_p) annotation (Line(points={{0,90},{20,90},{20,66},{30,
          66}}, color={0,0,255}));
  connect(z2.n, opAmp1.in_n) annotation (Line(points={{0,30},{20,30},{20,54},{30,
          54}}, color={0,0,255}));
  connect(z3.p, opAmp2.in_n) annotation (Line(points={{0,20},{-20,20},{-20,-4},{
          -30,-4}}, color={0,0,255}));
  connect(z4.n, opAmp2.in_p) annotation (Line(points={{0,-40},{-20,-40},{-20,-16},
          {-30,-16}}, color={0,0,255}));
  connect(opAmp1.out, z4.p) annotation (Line(points={{50,60},{60,60},{60,-10},{0,
          -10},{0,-20}}, color={0,0,255}));
  connect(opAmp2.out,z2 .p) annotation (Line(points={{-50,-10},{-60,-10},{-60,60},
          {0,60},{0,50}}, color={0,0,255}));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Line(points={{-30,-70},{30,-70}}, color={0,0,255}),
        Line(points={{-20,-80},{20,-80}}, color={0,0,255}),
        Line(points={{-10,-90},{10,-90}}, color={0,0,255}),
        Line(points={{0,90},{0,60}}, color={0,0,255}),
        Line(points={{0,-60},{0,-70}}, color={0,0,255}),
        Ellipse(
          extent={{-20,60},{20,20}},
          lineColor={0,0,255},
          startAngle=-90,
          endAngle=90,
          closure=EllipseClosure.None),
        Ellipse(
          extent={{-20,20},{20,-20}},
          lineColor={0,0,255},
          startAngle=-90,
          endAngle=90,
          closure=EllipseClosure.None),
        Ellipse(
          extent={{-20,-20},{20,-60}},
          lineColor={0,0,255},
          startAngle=-90,
          endAngle=90,
          closure=EllipseClosure.None),
        Polygon(points={{-20,0},{-80,40},{-80,-40},{-20,0}}, lineColor={0,0,255}),
        Text(
          extent={{-140,-100},{140,-130}},
          textColor={0,0,255},
          textString="%name")}),                                 Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>
This is a Generalized Impedance Converter (GIC) according to:<br>
Andreas Antoniou, „Realisation of gyrators using operational amplifiers, and their use in RC-active-network synthesis“, 
Proceedings of the Institution of Electrical Engineers (IEE), Vol. 116 (1969), 11, pp. 1838–1850, DOI 10.1049/piee.1969.0339.<br>
</p>
<p>
For rather low frequencies and high inductances, it is hard to realize an inductor.  
It is easier to simulate an inductance by using 2 OpAmps, 1 capacitor and 4 resistors. 
The OpAmps are operated in the linear region (not driven into saturation).
</p>
</html>"));
end Antoniou;
