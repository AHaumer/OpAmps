within OpAmps.Examples.Discrete;
model InvertingSchmittTrigger "Inverting Schmitt trigger with hysteresis"
  extends Modelica.Icons.Example;
  parameter SI.Voltage Vin=5 "Amplitude of input voltage";
  parameter SI.Frequency f=10 "Frequency of input voltage";
  //opAmp.enableOutputRise=true
  parameter SI.Voltage Vps= +15 "Positive supply";
  parameter SI.Voltage Vns=-Vps "Negative supply";
  parameter SI.Voltage vHys(final min=0.001)=2 "(Positive=hals) hysteresis voltage";
  parameter Real k=2*vHys/(Vps - Vns) "Auxiliary calculated parameter to be used in R2 calculation";
  parameter SI.Resistance R1=1000 "Arbitrary resistance";
  parameter SI.Resistance R2=(1/k - 1)*R1 "Calculated resistance to reach hysteresis voltage";
  OpAmpModels.OpAmpLimited opAmp(Vps=Vps, Vns=Vns,
    enableOutputRise=true)                         annotation (Placement(transformation(extent={{-10,-10},{10,10}})));
  Modelica.Electrical.Analog.Sources.TrapezoidVoltage vIn(
    rising=0.2/f,
    width=0.3/f,
    falling=0.2/f,
    period=1/f,
    nperiod=-1,
    startTime=-(vIn.rising + vIn.width/2),
    V=2*Vin,
    offset=-Vin) annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={-80,-50})));
  Modelica.Electrical.Analog.Sensors.VoltageSensor vOut annotation (Placement(
        transformation(
        extent={{-10,10},{10,-10}},
        rotation=270,
      origin={40,-20})));
  Utilities.HalfPeriod halfPeriod
    annotation (Placement(transformation(extent={{60,-30},{80,-10}})));
  Modelica.Electrical.Analog.Basic.Ground ground  annotation (Placement(transformation(extent={{-10,-100},{10,-80}})));
  Modelica.Electrical.Analog.Basic.Resistor r1(R=R1) annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={20,-60})));
  Modelica.Electrical.Analog.Basic.Resistor r2(R=R2) annotation (Placement(
        transformation(
        extent={{10,10},{-10,-10}},
        rotation=90,
        origin={20,-20})));
  Modelica.Electrical.Analog.Sensors.VoltageSensor voltageSensor annotation (
      Placement(transformation(
        extent={{10,-10},{-10,10}},
        origin={-60,-50},
        rotation=90)));
  Modelica.Blocks.Discrete.TriggeredSampler triggeredSampler
    annotation (Placement(transformation(extent={{-40,-60},{-20,-40}})));
equation
  connect(r2.n, r1.p) annotation (Line(
      points={{20,-30},{20,-50}}, color={0,0,255}));
  connect(ground.p, r1.n) annotation (Line(
      points={{0,-80},{20,-80},{20,-70}},                              color={0,0,255}));
  connect(opAmp.out, r2.p) annotation (Line(
      points={{10,0},{20,0},{20,-10}}, color={0,0,255}));
  connect(r2.n, opAmp.in_p) annotation (Line(
      points={{20,-30},{20,-40},{-20,-40},{-20,-6},{-10,-6}},
                                                            color={0,0,255}));
  connect(vIn.p, opAmp.in_n) annotation (Line(
      points={{-80,-40},{-80,20},{-20,20},{-20,6},{-10,6}},
                                                color={0,0,255}));
  connect(ground.p, vIn.n) annotation (Line(
      points={{0,-80},{-80,-80},{-80,-60}},   color={0,0,255}));
  connect(ground.p, vOut.n) annotation (Line(
      points={{0,-80},{40,-80},{40,-30}},   color={0,0,255}));
  connect(opAmp.out, vOut.p) annotation (Line(
      points={{10,0},{40,0},{40,-10}}, color={0,0,255}));
  connect(vOut.v, halfPeriod.u)
    annotation (Line(points={{51,-20},{58,-20}}, color={0,0,127}));
  connect(voltageSensor.p, opAmp.in_n) annotation (Line(points={{-60,-40},{-60,
          -30},{-80,-30},{-80,20},{-20,20},{-20,6},{-10,6}}, color={0,0,255}));
  connect(voltageSensor.n, vIn.n) annotation (Line(points={{-60,-60},{-60,-70},
          {-80,-70},{-80,-60}}, color={0,0,255}));
  connect(voltageSensor.v, triggeredSampler.u)
    annotation (Line(points={{-49,-50},{-42,-50}}, color={0,0,127}));
  connect(halfPeriod.trg, triggeredSampler.trigger) annotation (Line(points={{
          81,-26},{90,-26},{90,-100},{-30,-100},{-30,-61.8}}, color={255,0,255}));
  annotation (Documentation(info="<html>
<p>This is an (inverting) Schmitt trigger. Resistance R1 can be chosen, resistance R2 is defined by the desired hysteresis. The output gets Vn for input voltage &gt; 0 + vHys and Vp for input voltage &lt; vHys*Vns/Vps.</p>
<p>The example is taken from: U. Tietze and C. Schenk, Halbleiter-Schaltungstechnik (German), 11th edition, Springer 1999, Chapter 6.5.2</p>
<p>The output of the <code>triggeredSampler</code> shows the achieved hysteresis voltage levels.</p>
</html>"),
    experiment(
      StartTime=0,
      StopTime=0.5,
      Tolerance=1e-006,
      Interval=0.0001));
end InvertingSchmittTrigger;
