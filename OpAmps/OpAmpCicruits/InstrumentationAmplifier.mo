within OpAmps.OpAmpCicruits;
model InstrumentationAmplifier
  extends Modelica.Blocks.Icons.Block;
  extends Modelica.Electrical.Analog.Interfaces.FourPin;
  import Modelica.Constants.inf;
  parameter DataRecords.OpAmpData opAmpData
    annotation (choicesAllMatching=true, Placement(transformation(extent={{-10,80},{10,100}})));
  final parameter Boolean enableOutputRise=true "Enable rise of output voltage";
  parameter SI.Voltage Vps= +15 "Positive supply voltage";
  parameter SI.Voltage Vns=-Vps "Negative supply voltage";
  parameter Real G(final min=1)=1 "Desired gain";
  parameter SI.Resistance Rg=if noEvent(G>1) then 2*R1/(G - 1) else inf
    "Gain resistor";
  parameter SI.Resistance R1=25e3;
  parameter SI.Resistance R2=40e3;
  parameter SI.Resistance R3=40e3;
  OpAmpModels.OpAmpLimited opAmp1(
    opAmpData=opAmpData,
    Vps=Vps,
    Vns=Vns,
    enableOutputRise=enableOutputRise)
    annotation (Placement(transformation(extent={{-70,-70},{-50,-50}})));
  OpAmpModels.OpAmpLimited opAmp2(
    opAmpData=opAmpData,
    Vps=Vps,
    Vns=Vns,
    enableOutputRise=enableOutputRise)
    annotation (Placement(transformation(extent={{-70,70},{-50,50}})));
  OpAmpModels.OpAmpLimited opAmp3(
    opAmpData=opAmpData,
    Vps=Vps,
    Vns=Vns,
    enableOutputRise=enableOutputRise)
    annotation (Placement(transformation(extent={{10,10},{30,-10}})));
  Modelica.Electrical.Analog.Basic.Resistor rg(R=Rg, i(start=0))
                                                     if G>1
    annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        origin={-80,0},
        rotation=270)));
  Modelica.Electrical.Analog.Basic.Resistor r12(R=R1) annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        origin={-60,30},
        rotation=0)));
  Modelica.Electrical.Analog.Basic.Resistor r11(R=R1) annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        origin={-60,-30},
        rotation=0)));
  Modelica.Electrical.Analog.Basic.Resistor r22(R=R2) annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        origin={-20,60},
        rotation=0)));
  Modelica.Electrical.Analog.Basic.Resistor r21(R=R2) annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        origin={-20,-60},
        rotation=0)));
  Modelica.Electrical.Analog.Basic.Resistor r31(R=R3) annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        origin={20,-30},
        rotation=0)));
  Modelica.Electrical.Analog.Basic.Resistor r32(R=R3) annotation (Placement(
        transformation(
        extent={{10,-10},{-10,10}},
        origin={20,20},
        rotation=0)));
  Modelica.Electrical.Analog.Basic.Ground ground
    annotation (Placement(transformation(extent={{70,-100},{90,-80}})));
equation
  connect(opAmp2.in_p, p1)
    annotation (Line(points={{-70,66},{-100,66},{-100,100}}, color={0,0,255}));
  connect(opAmp1.in_p, n1) annotation (Line(points={{-70,-66},{-100,-66},{-100,-100}},
        color={0,0,255}));
  connect(opAmp2.in_n, rg.p)
    annotation (Line(points={{-70,54},{-80,54},{-80,10}}, color={0,0,255}));
  connect(rg.n, opAmp1.in_n)
    annotation (Line(points={{-80,-10},{-80,-54},{-70,-54}}, color={0,0,255}));
  connect(r11.p, opAmp1.in_n) annotation (Line(points={{-70,-30},{-80,-30},{-80,
          -54},{-70,-54}}, color={0,0,255}));
  connect(opAmp2.in_n, r12.p) annotation (Line(points={{-70,54},{-80,54},{-80,30},
          {-70,30}}, color={0,0,255}));
  connect(opAmp1.out, r21.p)
    annotation (Line(points={{-50,-60},{-30,-60}}, color={0,0,255}));
  connect(r11.n, r21.p) annotation (Line(points={{-50,-30},{-40,-30},{-40,-60},{
          -30,-60}}, color={0,0,255}));
  connect(opAmp2.out, r22.p)
    annotation (Line(points={{-50,60},{-30,60}}, color={0,0,255}));
  connect(r12.n, r22.p) annotation (Line(points={{-50,30},{-40,30},{-40,60},{-30,
          60}}, color={0,0,255}));
  connect(r22.n, opAmp3.in_p)
    annotation (Line(points={{-10,60},{0,60},{0,6},{10,6}}, color={0,0,255}));
  connect(r21.n, opAmp3.in_n) annotation (Line(points={{-10,-60},{0,-60},{0,-6},
          {10,-6}}, color={0,0,255}));
  connect(opAmp3.in_n, r31.p) annotation (Line(points={{10,-6},{0,-6},{0,-30},{10,
          -30}}, color={0,0,255}));
  connect(r31.n, opAmp3.out) annotation (Line(points={{30,-30},{40,-30},{40,0},{
          30,0}}, color={0,0,255}));
  connect(opAmp3.out, p2)
    annotation (Line(points={{30,0},{100,0},{100,100}}, color={0,0,255}));
  connect(ground.p, n2)
    annotation (Line(points={{80,-80},{100,-80},{100,-100}}, color={0,0,255}));
  connect(opAmp3.in_p, r32.n)
    annotation (Line(points={{10,6},{0,6},{0,20},{10,20}}, color={0,0,255}));
  connect(r32.p, ground.p)
    annotation (Line(points={{30,20},{80,20},{80,-80}}, color={0,0,255}));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Polygon(
          points={{70,0},{-70,80},{-70,-80},{70,0}},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,255}),
        Line(points={{-60,50},{-40,50}}, color={0,0,255}),
        Line(points={{-60,-50},{-40,-50}}, color={0,0,255}),
        Text(
          extent={{-68,14},{40,-14}},
          textColor={0,0,0},
          textString="%opAmpData.part"),
        Line(points={{-50,60},{-50,40}},   color={0,0,255}),
        Line(points={{48,-80},{72,-80}}, color={0,0,255}),
        Line(points={{40,-72},{80,-72}}, color={0,0,255}),
        Line(points={{56,-88},{64,-88}}, color={0,0,255}),
        Line(points={{60,-72},{60,-60},{100,-60},{100,-90}}, color={0,0,255})}),
                                                                 Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>
Such amplifiers - built from 3 OpAmps - are used to amplify signals from sensors with low voltage ouput, like straing gauges or temperature sensors.
</p>
</html>"));
end InstrumentationAmplifier;
