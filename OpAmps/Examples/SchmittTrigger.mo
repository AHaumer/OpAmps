within OpAmps.Examples;
model SchmittTrigger "Schmitt trigger with hysteresis"
  extends Modelica.Icons.Example;
  parameter SI.Voltage Vps=+15 "Positive supply";
  parameter SI.Voltage Vns=-15 "Negative supply";
  parameter Real V0=15000.0 "No-load amplification";
  parameter SI.Voltage Vin=5 "Amplitude of input voltage";
  parameter SI.Frequency f=10 "Frequency of input voltage";
  parameter SI.Voltage vHys=1 "(Positive) hysteresis voltage";
  parameter Real k=vHys/Vps "Auxiliary calculated parameter to be used in R2 calculation";
  parameter SI.Resistance R1=1000 "Arbitrary resistance";
  parameter SI.Resistance R2=R1/k "Calculated resistance to reach hysteresis voltage";
  OpAmpModels.OpAmpLimited          opAmp(
    V0=V0,                                Vps=Vps, Vns=Vns)
    annotation (Placement(transformation(extent={{-10,10},{10,-10}})));
  Modelica.Electrical.Analog.Basic.Ground ground
    annotation (Placement(transformation(extent={{-10,-100},{10,-80}})));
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
        origin={-60,0})));
  Modelica.Electrical.Analog.Sensors.VoltageSensor vOut annotation (Placement(
        transformation(
        extent={{-10,10},{10,-10}},
        rotation=270,
        origin={60,-20})));
  Modelica.Electrical.Analog.Basic.Resistor r1(R=R1) annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        origin={-38,20})));
  Modelica.Electrical.Analog.Basic.Resistor r2(R=R2) annotation (Placement(
        transformation(
        extent={{10,10},{-10,-10}},
        rotation=180,
        origin={0,20})));
  Utilities.HalfPeriod halfPeriod
    annotation (Placement(transformation(extent={{80,-30},{100,-10}})));
equation
  connect(ground.p, vIn.n) annotation (Line(
      points={{0,-80},{-60,-80},{-60,-10}},   color={0,0,255}));
  connect(ground.p, vOut.n) annotation (Line(
      points={{0,-80},{60,-80},{60,-30}},   color={0,0,255}));
  connect(opAmp.out, vOut.p) annotation (Line(
      points={{10,0},{60,0},{60,-10}}, color={0,0,255}));
  connect(opAmp.out, r2.n) annotation (Line(
      points={{10,0},{20,0},{20,20},{10,20}}, color={0,0,255}));
  connect(r2.p, opAmp.in_p) annotation (Line(
      points={{-10,20},{-20,20},{-20,6},{-10,6}},
                                              color={0,0,255}));
  connect(r2.p, r1.n) annotation (Line(
      points={{-10,20},{-28,20}},
                                color={0,0,255}));
  connect(r1.p, vIn.p) annotation (Line(
      points={{-48,20},{-60,20},{-60,10}}, color={0,0,255}));
  connect(vOut.v, halfPeriod.u)
    annotation (Line(points={{71,-20},{78,-20}}, color={0,0,127}));
  connect(opAmp.in_n, vIn.n) annotation (Line(points={{-10,-6},{-20,-6},{-20,-80},
          {-60,-80},{-60,-10}}, color={0,0,255}));
  annotation (Documentation(info="<html>
<p>This is a (non-inverting) Schmitt trigger. Resistance R1 can be chosen, resistance R2 is defined by the desired hysteresis. The output gets Vp for input voltage &gt; vHys and Vn for input voltage &lt; vHys*Vns/Vps.</p>
<p>The example is taken from: U. Tietze and C. Schenk, Halbleiter-Schaltungstechnik (German), 11th edition, Springer 1999, Chapter 6.5.2</p>
</html>"),
    experiment(
      StartTime=0,
      StopTime=1,
      Tolerance=1e-006,
      Interval=0.001));
end SchmittTrigger;
