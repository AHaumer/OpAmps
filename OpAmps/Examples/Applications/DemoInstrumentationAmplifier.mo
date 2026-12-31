within OpAmps.Examples.Applications;
model DemoInstrumentationAmplifier
  extends Modelica.Icons.Example;
  OpAmpCicruits.InstrumentationAmplifier instrumentationAmplifier(G=500)
    annotation (Placement(transformation(extent={{30,-10},{50,10}})));
  Modelica.Electrical.Analog.Sensors.VoltageSensor voltageSensor annotation (
      Placement(transformation(
        extent={{10,-10},{-10,10}},
        origin={70,0},
        rotation=90)));
  Utilities.SgFullBridge sgFullBridge
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Sources.Sine strain(amplitude=0.001, f=10) annotation (
      Placement(transformation(
        extent={{-10,-10},{10,10}},
        origin={0,-40},
        rotation=90)));
  Modelica.Electrical.Analog.Sources.ConstantVoltage supply(V=10) annotation (
      Placement(transformation(
        extent={{-10,10},{10,-10}},
        origin={-30,0},
        rotation=270)));
  Modelica.Electrical.Analog.Basic.Ground ground
    annotation (Placement(transformation(extent={{-40,-40},{-20,-20}})));
equation
  connect(instrumentationAmplifier.n2, voltageSensor.n)
    annotation (Line(points={{50,-10},{70,-10}}, color={0,0,255}));
  connect(instrumentationAmplifier.p2, voltageSensor.p)
    annotation (Line(points={{50,10},{70,10}}, color={0,0,255}));
  connect(sgFullBridge.p2, instrumentationAmplifier.p1)
    annotation (Line(points={{10,10},{30,10}}, color={0,0,255}));
  connect(sgFullBridge.n2, instrumentationAmplifier.n1)
    annotation (Line(points={{10,-10},{30,-10}}, color={0,0,255}));
  connect(strain.y, sgFullBridge.eps)
    annotation (Line(points={{0,-29},{0,-12}}, color={0,0,127}));
  connect(supply.p, sgFullBridge.p1)
    annotation (Line(points={{-30,10},{-10,10}}, color={0,0,255}));
  connect(supply.n, sgFullBridge.n1)
    annotation (Line(points={{-30,-10},{-10,-10}}, color={0,0,255}));
  connect(supply.n, ground.p)
    annotation (Line(points={{-30,-10},{-30,-20}}, color={0,0,255}));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    experiment(
      StopTime=0.2,
      Interval=0.00005,
      Tolerance=1e-06),
    Documentation(info="<html>
<p>
Demonstration how an instrumentation amplifier amplifies the small differential output voltage of a strain gauge full bridge. 
</p>
<h4>Note:</h4>
<p>
The (relative) strain is in the range of 0.1 .. 0.2 &percnt;.<br>
The amplification of the instrumentation amplifier will be derated for higher frequencies of strain change.
</p>
</html>"));
end DemoInstrumentationAmplifier;
