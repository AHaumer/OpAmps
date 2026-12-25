within OpAmps.Examples;
model InvertingAmplifier "Inverting amplifier"
  extends Modelica.Icons.Example;
  parameter SI.Voltage Vps=+15 "Positive supply";
  parameter SI.Voltage Vns=-15 "Negative supply";
  parameter Real V0=15000.0 "No-load amplification";
  parameter SI.Voltage Vin=5 "Amplitude of input voltage";
  parameter SI.Frequency f=10 "Frequency of input voltage";
  parameter Real k=2 "Amplification";
  parameter SI.Resistance R1=1000 "Resistance at negative pin";
  parameter SI.Resistance R2=k*R1 "Calculated resistance to reach desired amplification k";
  Modelica.Electrical.Analog.Basic.Ground ground
    annotation (Placement(transformation(extent={{-10,-100},{10,-80}})));
  Modelica.Electrical.Analog.Sources.TrapezoidVoltage vIn(
    V=2*Vin,
    rising=0.2/f,
    width=0.3/f,
    falling=0.2/f,
    period=1/f,
    nperiod=-1,
    offset=-Vin,
    startTime=-(vIn.rising + vIn.width/2)) annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={-60,0})));
  Modelica.Electrical.Analog.Sensors.VoltageSensor vOut annotation (Placement(
        transformation(
        extent={{-10,10},{10,-10}},
        rotation=270,
        origin={60,-20})));
  OpAmpModels.OpAmpLimited          opAmp(
    V0=V0,
    Vps=Vps,
    Vns=Vns)
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));
  Modelica.Electrical.Analog.Basic.Resistor r2(final R=R2) annotation (
      Placement(transformation(
        extent={{-10,10},{10,-10}},
        rotation=180,
        origin={0,30})));
  Modelica.Electrical.Analog.Basic.Resistor r1(final R=R1) annotation (
      Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=0,
        origin={-40,30})));
equation
  connect(opAmp.out, r2.p)
    annotation (Line(points={{10,0},{20,0},{20,30},{10,30}}, color={0,0,255}));
  connect(opAmp.in_n, r1.n) annotation (Line(points={{-10,6},{-20,6},{-20,30},{
          -30,30}}, color={0,0,255}));
  connect(r2.n, r1.n)
    annotation (Line(points={{-10,30},{-30,30}}, color={0,0,255}));
  connect(vIn.p, r1.p)
    annotation (Line(points={{-60,10},{-60,30},{-50,30}}, color={0,0,255}));
  connect(opAmp.in_p, ground.p) annotation (Line(points={{-10,-6},{-20,-6},{-20,
          -80},{0,-80}}, color={0,0,255}));
  connect(ground.p, vIn.n)
    annotation (Line(points={{0,-80},{-60,-80},{-60,-10}}, color={0,0,255}));
  connect(opAmp.out, vOut.p)
    annotation (Line(points={{10,0},{60,0},{60,-10}}, color={0,0,255}));
  connect(ground.p, vOut.n)
    annotation (Line(points={{0,-80},{60,-80},{60,-30}}, color={0,0,255}));
  annotation (
    Documentation(info="<html>
<p>This is an inverting amplifier.</p>
</html>"),
    experiment(
      StartTime=0,
      StopTime=1,
      Tolerance=1e-006,
      Interval=0.001));
end InvertingAmplifier;
