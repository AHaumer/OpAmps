within OpAmps.OpAmpCicruits;
model Feedback
  extends BaseClasses.PartialOpAmpCircuit(i1(start=0));
  parameter Real k(final min=0)=1 "Desired amplification";
  parameter SI.Resistance R1=1000 "Resistance at inputs of OpAmp";
  parameter SI.Resistance R2=R1/k "Calculated resistance to reach desired amplification k";
  Modelica.Electrical.Analog.Basic.Resistor r12(final R=R1) annotation (
      Placement(transformation(
        extent={{10,10},{-10,-10}},
        rotation=180,
        origin={-40,-30})));
  Modelica.Electrical.Analog.Basic.Resistor r22(final R=R2) annotation (
      Placement(transformation(
        extent={{10,10},{-10,-10}},
        rotation=180,
        origin={0,-30})));
  Modelica.Electrical.Analog.Basic.Resistor r21(final R=R2) annotation (
      Placement(transformation(extent={{10,-10},{-10,10}}, origin={0,30})));
  Modelica.Electrical.Analog.Basic.Resistor r11(final R=R1) annotation (
      Placement(transformation(extent={{-10,-10},{10,10}}, origin={-40,30})));
  Modelica.Electrical.Analog.Interfaces.PositivePin pin2
    "Negative electrical pin of port 1" annotation (Placement(transformation(
          extent={{-110,-10},{-90,10}}), iconTransformation(extent={{-110,-10},{
            -90,10}})));
equation
  connect(r12.n, r22.p)
    annotation (Line(points={{-30,-30},{-10,-30}}, color={0,0,255}));
  connect(opAmp.in_p, r22.p) annotation (Line(points={{-10,-6},{-20,-6},{-20,
          -30},{-10,-30}}, color={0,0,255}));
  connect(r22.n, n2) annotation (Line(points={{10,-30},{20,-30},{20,-100},{100,
          -100}}, color={0,0,255}));
  connect(opAmp.out, r21.p)
    annotation (Line(points={{10,0},{20,0},{20,30},{10,30}}, color={0,0,255}));
  connect(opAmp.in_n, r21.n) annotation (Line(points={{-10,6},{-20,6},{-20,30},
          {-10,30}}, color={0,0,255}));
  connect(r21.n, r11.n)
    annotation (Line(points={{-10,30},{-30,30}}, color={0,0,255}));
  connect(r11.p, p1)
    annotation (Line(points={{-50,30},{-100,30},{-100,100}}, color={0,0,255}));
  connect(r12.p,pin2)
    annotation (Line(points={{-50,-30},{-100,-30},{-100,0}}, color={0,0,255}));
  connect(opAmp.out, p2)
    annotation (Line(points={{10,0},{100,0},{100,100}}, color={0,0,255}));
  annotation (Icon(graphics={
                          Text(
          extent={{-40,40},{40,-40}},
          textColor={0,0,255},
          textString="-")}));
end Feedback;
