within OpAmps.Examples;
model LowPass "Low-pass filter"
  extends Modelica.Icons.Example;
  import Modelica.Constants.pi;
  parameter SI.Voltage Vps=+15 "Positive supply";
  parameter SI.Voltage Vns=-15 "Negative supply";
  parameter Real V0=15000.0 "No-load amplification";
  parameter SI.Voltage Vin=5 "Amplitude of input voltage";
  parameter SI.Frequency f=10 "Frequency of input voltage";
  parameter SI.Frequency fG=f/10 "Limiting frequency";
  parameter Real k(final min=0)=1 "Desired amplification";
  parameter SI.Resistance R1=1000 "Resistance at negative input of OpAmp";
  parameter SI.Resistance R2=k*R1 "Calculated resistance to reach k";
  parameter SI.Time T=1/(2*pi*fG) "Time constant";
  parameter SI.Capacitance C=T/R2 "Calculated capacitance to reach T";
  Modelica.Electrical.Analog.Basic.Ground ground
    annotation (Placement(transformation(extent={{-10,-100},{10,-80}})));
  Modelica.Electrical.Analog.Sensors.VoltageSensor vOut annotation (Placement(
        transformation(
        extent={{-10,10},{10,-10}},
        rotation=270,
        origin={60,-20})));
  Modelica.Electrical.Analog.Sources.TrapezoidVoltage vIn(
    V=Vin,
    rising=0.2/f,
    width=0.3/f,
    falling=0.2/f,
    period=1/f,
    nperiod=-1,
    offset=0,
    startTime=-(vIn.rising + vIn.width/2)) annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={-60,0})));
  Modelica.Electrical.Analog.Basic.Resistor r1(R=R1)
    annotation (Placement(transformation(extent={{-50,20},{-30,40}})));
  Modelica.Electrical.Analog.Basic.Resistor r2(R=R2)
    annotation (Placement(transformation(extent={{10,20},{-10,40}})));
  Modelica.Electrical.Analog.Basic.Capacitor c(v(fixed=true), C=C)
    annotation (Placement(transformation(extent={{10,42},{-10,62}})));
  OpAmpModels.OpAmpLimited          opAmp(
    V0=V0,
    final useSupply=false,
    final Vps=Vps,
    final Vns=Vns)
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));
equation
  connect(r2.p, opAmp.out)
    annotation (Line(points={{10,30},{20,30},{20,0},{10,0}}, color={0,0,255}));
  connect(c.p, opAmp.out)
    annotation (Line(points={{10,52},{20,52},{20,0},{10,0}}, color={0,0,255}));
  connect(r2.n, r1.n)
    annotation (Line(points={{-10,30},{-30,30}}, color={0,0,255}));
  connect(c.n, r1.n) annotation (Line(points={{-10,52},{-20,52},{-20,30},{-30,
          30}}, color={0,0,255}));
  connect(opAmp.in_n, r1.n) annotation (Line(points={{-10,6},{-20,6},{-20,30},{
          -30,30}}, color={0,0,255}));
  connect(vIn.p, r1.p)
    annotation (Line(points={{-60,10},{-60,30},{-50,30}}, color={0,0,255}));
  connect(opAmp.in_p, ground.p) annotation (Line(points={{-10,-6},{-20,-6},{-20,
          -80},{0,-80}}, color={0,0,255}));
  connect(ground.p, vOut.n)
    annotation (Line(points={{0,-80},{60,-80},{60,-30}}, color={0,0,255}));
  connect(opAmp.out, vOut.p)
    annotation (Line(points={{10,0},{60,0},{60,-10}}, color={0,0,255}));
  connect(ground.p, vIn.n)
    annotation (Line(points={{0,-80},{-60,-80},{-60,-10}}, color={0,0,255}));
  annotation (Documentation(info="<html>
<p>This is a (inverting) low pass filter. Resistance R1 can be chosen, resistance R2 is defined by the desired amplification k, capacitance C is defined by the desired cut-off frequency.</p>
<p>The example is taken from: U. Tietze and C. Schenk, Halbleiter-Schaltungstechnik (German), 11th edition, Springer 1999, Chapter 13.3</p>
</html>"),
    experiment(
      StartTime=0,
      StopTime=1,
      Tolerance=1e-006,
      Interval=0.001));
end LowPass;
