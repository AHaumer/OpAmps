within OpAmps.Examples;
model Integrator "Integrating amplifier"
  extends Modelica.Icons.Example;
  import Modelica.Constants.pi;
  parameter SI.Voltage Vps=+15 "Positive supply";
  parameter SI.Voltage Vns=-15 "Negative supply";
  parameter Real V0=15000.0 "No-load amplification";
  parameter SI.Voltage Vin=5 "Amplitude of input voltage";
  parameter SI.Frequency f=10 "Frequency of input voltage";
  parameter Real k(final min=0)=2 "Desired amplification at frequency f";
  parameter SI.Resistance R=1000 "Resistance at negative input of OpAmp";
  parameter SI.Capacitance C=1/k/(2*pi*f*R) "Calculated capacitance to reach desired amplification k";
  Modelica.Electrical.Analog.Basic.Ground ground
    annotation (Placement(transformation(extent={{-10,-100},{10,-80}})));
  Modelica.Electrical.Analog.Sensors.VoltageSensor vOut annotation (Placement(
        transformation(
        extent={{-10,10},{10,-10}},
        rotation=270,
        origin={60,-20})));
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
  OpAmpModels.OpAmpLimited          opAmp(
    V0=V0,
    final useSupply=false,
    final Vps=Vps,
    final Vns=Vns)
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));
  Modelica.Electrical.Analog.Basic.Capacitor c(v(fixed=true, start=0),
                                               final C=C)
    annotation (Placement(transformation(extent={{10,20},{-10,40}})));
  Modelica.Electrical.Analog.Basic.Resistor r(final R=R)
    annotation (Placement(transformation(extent={{-50,20},{-30,40}})));
equation
  connect(vIn.p, r.p)
    annotation (Line(points={{-60,10},{-60,30},{-50,30}}, color={0,0,255}));
  connect(r.n, c.n)
    annotation (Line(points={{-30,30},{-10,30}}, color={0,0,255}));
  connect(opAmp.in_n, c.n) annotation (Line(points={{-10,6},{-20,6},{-20,30},{-10,
          30}}, color={0,0,255}));
  connect(c.p, opAmp.out)
    annotation (Line(points={{10,30},{20,30},{20,0},{10,0}}, color={0,0,255}));
  connect(opAmp.in_p, ground.p) annotation (Line(points={{-10,-6},{-20,-6},{-20,
          -80},{0,-80}}, color={0,0,255}));
  connect(ground.p, vIn.n)
    annotation (Line(points={{0,-80},{-60,-80},{-60,-10}}, color={0,0,255}));
  connect(ground.p, vOut.n)
    annotation (Line(points={{0,-80},{60,-80},{60,-30}}, color={0,0,255}));
  connect(opAmp.out, vOut.p)
    annotation (Line(points={{10,0},{60,0},{60,-10}}, color={0,0,255}));
  annotation (Documentation(info="<html>
<p>This is an (inverting) integrating amplifier. Resistance R can be chosen, capacitance C is defined by the desired time constant resp. frequency.</p>
</html>"),
    experiment(
      StartTime=0,
      StopTime=1,
      Tolerance=1e-006,
      Interval=0.001));
end Integrator;
