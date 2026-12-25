within OpAmps.Examples;
model Adder "Inverting adder"
  extends Modelica.Icons.Example;
  parameter SI.Voltage Vps=+15 "Positive supply";
  parameter SI.Voltage Vns=-15 "Negative supply";
  parameter Real V0=15000.0 "No-load amplification";
  parameter SI.Voltage Vin=5 "Amplitude of input voltage";
  parameter SI.Frequency f=10 "Frequency of input voltage";
  parameter Real k1(final min=0)=1 "Weight of input 1";
  parameter Real k2(final min=0)=1 "Weight of input 2";
  parameter SI.Resistance R=1000 "Resistance at output of OpAmp";
  parameter SI.Resistance R1=R/k1 "Calculated resistance to reach desired weight 1";
  parameter SI.Resistance R2=R/k2 "Calculated resistance to reach desired weight 2";
  Modelica.Electrical.Analog.Sources.SineVoltage vIn1(V=Vin, f=f) annotation
    (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={-80,0})));
  Modelica.Electrical.Analog.Sources.ConstantVoltage vIn2(V=Vin) annotation (
      Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={-60,0})));
  Modelica.Electrical.Analog.Sensors.VoltageSensor vOut annotation (Placement(
        transformation(
        extent={{-10,10},{10,-10}},
        rotation=270,
        origin={60,-20})));
  Modelica.Electrical.Analog.Basic.Ground ground
    annotation (Placement(transformation(extent={{-10,-100},{10,-80}})));
  Modelica.Electrical.Analog.Basic.Resistor r2(final R=R2, i(start=0))
                                                           annotation (
      Placement(transformation(
        extent={{10,-10},{-10,10}},
        rotation=180,
        origin={-40,30})));
  Modelica.Electrical.Analog.Basic.Resistor r1(final R=R1) annotation (
      Placement(transformation(extent={{-10,-10},{10,10}}, origin={-40,60})));
  Modelica.Electrical.Analog.Basic.Resistor r(final R=R) annotation (
      Placement(transformation(extent={{10,-10},{-10,10}}, origin={0,30})));
  OpAmpModels.OpAmpLimited          opAmp(
    V0=V0,
    final useSupply=false,
    final Vps=Vps,
    final Vns=Vns)
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));
equation
  connect(opAmp.in_n, r.n) annotation (Line(points={{-10,6},{-20,6},{-20,30},{
          -10,30}}, color={0,0,255}));
  connect(r.p, opAmp.out)
    annotation (Line(points={{10,30},{20,30},{20,0},{10,0}}, color={0,0,255}));
  connect(r2.n, r.n)
    annotation (Line(points={{-30,30},{-10,30}}, color={0,0,255}));
  connect(r1.n, r.n) annotation (Line(points={{-30,60},{-20,60},{-20,30},{-10,
          30}}, color={0,0,255}));
  connect(vIn2.p, r2.p)
    annotation (Line(points={{-60,10},{-60,30},{-50,30}}, color={0,0,255}));
  connect(vIn1.p, r1.p)
    annotation (Line(points={{-80,10},{-80,60},{-50,60}}, color={0,0,255}));
  connect(opAmp.in_p, ground.p) annotation (Line(points={{-10,-6},{-20,-6},{-20,
          -80},{0,-80}}, color={0,0,255}));
  connect(ground.p, vIn2.n)
    annotation (Line(points={{0,-80},{-60,-80},{-60,-10}}, color={0,0,255}));
  connect(ground.p, vIn1.n)
    annotation (Line(points={{0,-80},{-80,-80},{-80,-10}}, color={0,0,255}));
  connect(ground.p, vOut.n)
    annotation (Line(points={{0,-80},{60,-80},{60,-30}}, color={0,0,255}));
  connect(vOut.p, opAmp.out)
    annotation (Line(points={{60,-10},{60,0},{10,0}}, color={0,0,255}));
  annotation (Documentation(info="<html>
<p>This is an inverting adder.</p>
</html>"),
    experiment(
      StartTime=0,
      StopTime=1,
      Tolerance=1e-006,
      Interval=0.001));
end Adder;
