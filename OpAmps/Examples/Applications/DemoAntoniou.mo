within OpAmps.Examples.Applications;
model DemoAntoniou "Demonstrate simulated inductor"
  extends Modelica.Icons.Example;
  parameter SI.Voltage V=1 "Amplitude of RMS source";
  parameter SI.Frequency f=100 "Frequency of source";
  parameter SI.Current I=10e-3 "Desired RMS current";
  parameter SI.Inductance L=V/I/(2*pi*f) "Requeired inductance";
  OpAmpCicruits.Antoniou antoniou(L=L, vc(fixed=true))
    annotation (Placement(transformation(extent={{40,-10},{60,10}})));
  Modelica.Electrical.Analog.Basic.Ground ground
    annotation (Placement(transformation(extent={{-60,-40},{-40,-20}})));
  Modelica.Electrical.Analog.Sources.CosineVoltage source(V=sqrt(2)*V, f=f)
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        origin={-50,0},
        rotation=270)));
  Modelica.Electrical.Analog.Sensors.MultiSensor multiSensor
    annotation (Placement(transformation(extent={{-10,40},{10,60}})));
  Modelica.Blocks.Math.Harmonic harmonicI(f=f, k=1) annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        origin={-20,10},
        rotation=270)));
  Modelica.Blocks.Math.Harmonic harmonicV(f=f, k=1) annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        origin={20,10},
      rotation=270)));
  SI.Current Im=harmonicI.y_rms "Measured RMS current";
  SI.Angle phi(displayUnit="deg")=harmonicV.y_arg - harmonicI.y_arg "Measured phase shift";
equation
  connect(ground.p, source.n)
    annotation (Line(points={{-50,-20},{-50,-10}}, color={0,0,255}));
  connect(multiSensor.pc, multiSensor.pv)
    annotation (Line(points={{-10,50},{-10,60},{0,60}}, color={0,0,255}));
  connect(multiSensor.nc, antoniou.pin_p)
    annotation (Line(points={{10,50},{50,50},{50,10}}, color={0,0,255}));
  connect(ground.p, multiSensor.nv)
    annotation (Line(points={{-50,-20},{0,-20},{0,40}}, color={0,0,255}));
  connect(multiSensor.i, harmonicI.u) annotation (Line(points={{-6,39},{-6,32},{
          -20,32},{-20,22}}, color={0,0,127}));
  connect(multiSensor.v, harmonicV.u)
    annotation (Line(points={{6,39},{6,32},{20,32},{20,22}}, color={0,0,127}));
  connect(source.p, multiSensor.pc)
    annotation (Line(points={{-50,10},{-50,50},{-10,50}}, color={0,0,255}));
  annotation (experiment(
      StopTime=0.1,
      Interval=0.0001,
      Tolerance=1e-06), Documentation(info="<html>
<p>
The Antoniou replecement for an inductor could be used in the LCOscillator.
</p>
<h4>Note:</h4>
<p>
Source voltage is limited to avoid saturation of the 2 OpAmps used in the Anoniou circuit.
</p>
</html>"));
end DemoAntoniou;
