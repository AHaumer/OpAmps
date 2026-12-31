within OpAmps.Examples.Applications;
model Pt100Measurement
  extends Modelica.Icons.Example;
  Modelica.Thermal.HeatTransfer.Celsius.PrescribedTemperature
    prescribedTemperature
    annotation (Placement(transformation(extent={{-60,-10},{-40,10}})));
  Modelica.Blocks.Sources.Ramp ramp(
    height=230,
    duration=1,
    offset=-20)
    annotation (Placement(transformation(extent={{-90,-10},{-70,10}})));
  Utilities.Pt100 pt100(useHeatPort=true) annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        origin={-20,0},
        rotation=270)));
  OpAmpCicruits.InstrumentationAmplifier instrumentationAmplifier(G=100)
    annotation (Placement(transformation(extent={{0,-10},{20,10}})));
  Modelica.Electrical.Analog.Sensors.VoltageSensor voltageSensor annotation (
      Placement(transformation(
        extent={{10,-10},{-10,10}},
        origin={40,0},
        rotation=90)));
  OpAmpCicruits.CurrentSource currentSource annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        origin={70,0},
        rotation=270)));
equation
  connect(ramp.y, prescribedTemperature.T)
    annotation (Line(points={{-69,0},{-62,0}}, color={0,0,127}));
  connect(prescribedTemperature.port, pt100.heatPort)
    annotation (Line(points={{-40,0},{-30,0}}, color={191,0,0}));
  connect(pt100.p1, instrumentationAmplifier.p1)
    annotation (Line(points={{-10,7},{-10,10},{0,10}}, color={0,0,255}));
  connect(pt100.n1, instrumentationAmplifier.n1)
    annotation (Line(points={{-10,-7},{-10,-10},{0,-10}}, color={0,0,255}));
  connect(instrumentationAmplifier.p2, voltageSensor.p)
    annotation (Line(points={{20,10},{40,10}}, color={0,0,255}));
  connect(instrumentationAmplifier.n2, voltageSensor.n)
    annotation (Line(points={{20,-10},{40,-10}}, color={0,0,255}));
  connect(pt100.p, currentSource.p) annotation (Line(points={{-20,10},{-20,20},
          {70,20},{70,10}}, color={0,0,255}));
  connect(pt100.n, currentSource.n) annotation (Line(points={{-20,-10},{-20,-20},
          {70,-20},{70,-10}}, color={0,0,255}));
end Pt100Measurement;
