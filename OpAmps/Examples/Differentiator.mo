within OpAmps.Examples;
model Differentiator "Differentiating amplifier"
  extends Modelica.Icons.Example;
  import Modelica.Constants.pi;
  parameter SI.Voltage Vps=+15 "Positive supply";
  parameter SI.Voltage Vns=-15 "Negative supply";
  parameter Real V0=15000.0 "No-load amplification";
  parameter SI.Voltage Vin=2 "Amplitude of input voltage";
  parameter SI.Frequency f=5 "Frequency of input voltage";
  parameter Real k(final min=0)=2 "Desired amplification at frequency f";
  parameter SI.Resistance R=1000 "Resistance at output of OpAmp";
  parameter SI.Capacitance C=k/(2*pi*f*R) "Calculated capacitance to reach desired amplification k";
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
    final useSupply=false,
    final Vps=Vps,
    final Vns=Vns)
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));
  Modelica.Electrical.Analog.Basic.Resistor r(final R=R)
    annotation (Placement(transformation(extent={{10,20},{-10,40}})));
  Modelica.Electrical.Analog.Basic.Capacitor c(v(fixed=true, start=2),
                                                              final C=C)
    annotation (Placement(transformation(extent={{-50,20},{-30,40}})));
equation
  connect(opAmp.out, r.p)
    annotation (Line(points={{10,0},{20,0},{20,30},{10,30}}, color={0,0,255}));
  connect(opAmp.out, vOut.p)
    annotation (Line(points={{10,0},{60,0},{60,-10}}, color={0,0,255}));
  connect(vIn.p, c.p)
    annotation (Line(points={{-60,10},{-60,30},{-50,30}}, color={0,0,255}));
  connect(c.n, opAmp.in_n) annotation (Line(points={{-30,30},{-20,30},{-20,6},{-10,
          6}}, color={0,0,255}));
  connect(c.n, r.n)
    annotation (Line(points={{-30,30},{-10,30}}, color={0,0,255}));
  connect(opAmp.in_p, ground.p) annotation (Line(points={{-10,-6},{-20,-6},{-20,
          -80},{0,-80}}, color={0,0,255}));
  connect(ground.p, vIn.n)
    annotation (Line(points={{0,-80},{-60,-80},{-60,-10}}, color={0,0,255}));
  connect(ground.p, vOut.n)
    annotation (Line(points={{0,-80},{60,-80},{60,-30}}, color={0,0,255}));
  annotation (Documentation(info="<html>
<p>This is a (inverting) differentiating amplifier. Resistance R can be chosen, capacitance C is defined by the desired time constant resp. frequency.</p>
<h4>Note</h4>
<p>
A true differentiator requires additional components, such as a damping resistor at the input and a noise-filtering capacitor 
in parallel with the resistor in the feedback branch.<br>
Therefore, it is not recommend to use the advanced option <code>enableOutputRise = true</code> with this basic circuit, 
since this could induce unwanted oscillations.
</p>
</html>"),
    experiment(
      StartTime=0,
      StopTime=1,
      Tolerance=1e-006,
      Interval=0.001));
end Differentiator;
