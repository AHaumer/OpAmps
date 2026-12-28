within OpAmps.OpAmpCicruits;
model Add
  extends BaseClasses.PartialOpAmpCircuit(i1(start=0));
  parameter Real k1(final min=0)=1 "Weight of input 1";
  parameter Real k2(final min=0)=1 "Weight of input 2";
  parameter SI.Resistance R=1000 "Resistance at output of OpAmp";
  parameter SI.Resistance R1=R/k1 "Calculated resistance to reach desired weight 1";
  parameter SI.Resistance R2=R/k2 "Calculated resistance to reach desired weight 2";
  Modelica.Electrical.Analog.Basic.Resistor r2(final R=R2, i(start=0))
                                                           annotation (
      Placement(transformation(
        extent={{10,-10},{-10,10}},
        rotation=180,
        origin={-40,0})));
  Modelica.Electrical.Analog.Basic.Resistor r1(final R=R1) annotation (
      Placement(transformation(extent={{-10,-10},{10,10}}, origin={-40,30})));
  Modelica.Electrical.Analog.Basic.Resistor r(final R=R) annotation (
      Placement(transformation(extent={{10,-10},{-10,10}}, origin={0,30})));
  Modelica.Electrical.Analog.Interfaces.PositivePin pin2
    "Positive electrical pin of port 1" annotation (Placement(transformation(
          extent={{-110,-10},{-90,10}}), iconTransformation(extent={{-110,-10},{
            -90,10}})));
equation
  connect(r1.n, r.n)
    annotation (Line(points={{-30,30},{-10,30}}, color={0,0,255}));
  connect(opAmp.in_n, r.n) annotation (Line(points={{-10,6},{-20,6},{-20,30},{
          -10,30}}, color={0,0,255}));
  connect(r2.n, r.n) annotation (Line(points={{-30,0},{-20,0},{-20,30},{-10,30}},
        color={0,0,255}));
  connect(opAmp.in_p, n2) annotation (Line(points={{-10,-6},{-20,-6},{-20,-100},
          {100,-100}}, color={0,0,255}));
  connect(opAmp.out, r.p)
    annotation (Line(points={{10,0},{20,0},{20,30},{10,30}}, color={0,0,255}));
  connect(opAmp.out, p2)
    annotation (Line(points={{10,0},{100,0},{100,100}}, color={0,0,255}));
  connect(r1.p, p1)
    annotation (Line(points={{-50,30},{-100,30},{-100,100}}, color={0,0,255}));
  connect(r2.p, pin2)
    annotation (Line(points={{-50,0},{-100,0}}, color={0,0,255}));
  annotation (Icon(graphics={
                          Text(
          extent={{-40,40},{40,-40}},
          textColor={0,0,255},
          textString="+")}));
end Add;
