within OpAmps.Examples;
model Subtracter "Inverting subtracter"
  extends Modelica.Icons.Example;
  parameter SI.Voltage Vps=+15 "Positive supply";
  parameter SI.Voltage Vns=-15 "Negative supply";
  parameter Real V0=15000.0 "No-load amplification";
  parameter SI.Voltage Vin=5 "Amplitude of input voltage";
  parameter SI.Frequency f=10 "Frequency of input voltage";
  parameter Real k(final min=0)=1 "Desired amplification";
  parameter SI.Resistance R1=1000 "Resistance at inputs of OpAmp";
  parameter SI.Resistance R2=R1/k "Calculated resistance to reach desired amplification k";
  Modelica.Electrical.Analog.Basic.Ground ground
    annotation (Placement(transformation(extent={{-10,-100},{10,-80}})));
  Modelica.Electrical.Analog.Sources.SineVoltage vIn1(V=Vin, f=f) annotation
    (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={-80,0})));
  Modelica.Electrical.Analog.Sources.ConstantVoltage vIn2(V=Vin) annotation (
      Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={-60,-60})));
  Modelica.Electrical.Analog.Sensors.VoltageSensor vOut annotation (Placement(
        transformation(
        extent={{-10,10},{10,-10}},
        rotation=270,
        origin={60,-20})));
  OpAmpModels.OpAmpLimited          opAmp(
    V0=V0,
    final useSupply=false,
    final Vps=Vps,
    final Vns=Vns)
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));
  Modelica.Electrical.Analog.Basic.Resistor r11(final R=R1) annotation (
      Placement(transformation(extent={{-10,-10},{10,10}}, origin={-40,30})));
  Modelica.Electrical.Analog.Basic.Resistor r21(final R=R2) annotation (
      Placement(transformation(extent={{10,-10},{-10,10}}, origin={0,30})));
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
equation
  connect(ground.p, vIn1.n)
    annotation (Line(points={{0,-80},{-80,-80},{-80,-10}},   color={0,0,255}));
  connect(ground.p, vOut.n)
    annotation (Line(points={{0,-80},{60,-80},{60,-30}}, color={0,0,255}));
  connect(vIn2.n, vIn1.n) annotation (Line(points={{-60,-70},{-60,-80},{-80,-80},
          {-80,-10}}, color={0,0,255}));
  connect(vIn2.p, r12.p)
    annotation (Line(points={{-60,-50},{-60,-30},{-50,-30}}, color={0,0,255}));
  connect(r12.n, opAmp.in_p) annotation (Line(points={{-30,-30},{-20,-30},{-20,
          -6},{-10,-6}}, color={0,0,255}));
  connect(opAmp.in_n, r11.n) annotation (Line(points={{-10,6},{-20,6},{-20,30},
          {-30,30}}, color={0,0,255}));
  connect(r11.p, vIn1.p)
    annotation (Line(points={{-50,30},{-80,30},{-80,10}}, color={0,0,255}));
  connect(r11.n, r21.n)
    annotation (Line(points={{-30,30},{-10,30}}, color={0,0,255}));
  connect(opAmp.out, r21.p)
    annotation (Line(points={{10,0},{20,0},{20,30},{10,30}}, color={0,0,255}));
  connect(opAmp.out, vOut.p)
    annotation (Line(points={{10,0},{60,0},{60,-10}}, color={0,0,255}));
  connect(r12.n, r22.p)
    annotation (Line(points={{-30,-30},{-10,-30}}, color={0,0,255}));
  connect(r22.n, vOut.n) annotation (Line(points={{10,-30},{20,-30},{20,-80},{
          60,-80},{60,-30}}, color={0,0,255}));
  annotation (Documentation(info="<html>
<p>This is an inverting subtracter.</p>
</html>"),
    experiment(
      StartTime=0,
      StopTime=1,
      Tolerance=1e-006,
      Interval=0.001));
end Subtracter;
