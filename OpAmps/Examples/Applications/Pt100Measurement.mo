within OpAmps.Examples.Applications;
model Pt100Measurement
  extends Modelica.Icons.Example;
  Modelica.Thermal.HeatTransfer.Celsius.PrescribedTemperature
    prescribedTemperature
    annotation (Placement(transformation(extent={{-60,-10},{-40,10}})));
  Modelica.Blocks.Sources.Ramp ramp(
    height=250,
    duration=1,
    offset=0)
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
  Modelica.Electrical.Analog.Basic.Resistor currentSupply1(R=0.1)
    annotation (Placement(transformation(extent={{60,10},{40,30}})));
  Modelica.Electrical.Analog.Basic.Resistor currentSupply2(R=0.1)
    annotation (Placement(transformation(extent={{40,-10},{60,-30}})));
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
  connect(currentSource.p, currentSupply1.p)
    annotation (Line(points={{70,10},{70,20},{60,20}}, color={0,0,255}));
  connect(currentSupply1.n, pt100.p)
    annotation (Line(points={{40,20},{-20,20},{-20,10}}, color={0,0,255}));
  connect(currentSupply2.n, currentSource.n)
    annotation (Line(points={{60,-20},{70,-20},{70,-10}}, color={0,0,255}));
  connect(currentSupply2.p, pt100.n)
    annotation (Line(points={{40,-20},{-20,-20},{-20,-10}}, color={0,0,255}));
  annotation (    experiment(
      StopTime=1.0,
      Interval=0.002,
      Tolerance=1e-06),Documentation(info="<html>
<p>
Demonstration how to use an instrumentation amplifier to amplify the small voltage drop across a Pt100 temperature sensor.<br>
To impress a constant current through the Pt100 - independent of resistance dependent on temperature - a ConstantCurrent - source is used.
</p>
<h4>Note:</h4>
<p>
The parameters of LinearTemperatureCoefficient alpha and QuadraticTemperatureCoefficient beta of the Pt100 are 
according to the Callendar-Van-Dusen equation in the temoerature range 0&deg;C &lt; T &lt; 850&deg;C.<br>
The example shows the four-wire setup that avoids measurement errors due to voltage drops across the current supply lines.
</p>
</html>"));
end Pt100Measurement;
