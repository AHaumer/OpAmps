within OpAmps.Examples;
model MeasureAmplification "Measure open loop amplification"
  extends Modelica.Icons.Example;
  import Modelica.Math.wrapAngle;
  import Modelica.Utilities.Streams.print;
  parameter Real V0=15000 "No-load amplification of opAmp";
  parameter SI.Voltage Vps=+15 "Positive supply";
  parameter SI.Voltage Vns=-15 "Negative supply";

  parameter SI.Voltage Vin=10 "Amplitude of input voltage";
  parameter SI.Frequency f=10 "Input frequency";
  parameter SI.Frequency G_BW=0.15E6 "Gain-bandwidth-product";
  parameter SI.Frequency fc=G_BW/V0 "Cut.off frequency";
  parameter SI.VoltageSlope slewRate=0.1E6 "Slew rate";
  parameter SI.Resistance RLo=10;
  parameter SI.Resistance RHi=1/(1/10E3 + 1/10E6);
  parameter Real k=RLo/(RLo + RHi) "Voltage divider";
  parameter SI.Voltage Vpeak=10 "Desired peak output";
  parameter SI.Voltage Vinp=Vpeak/V0/k "Input peak voltage";
  Real amp=if harmonicInp.y_rms>0 then harmonicOut.y_rms/harmonicInp.y_rms/V0/k else 0
    "Relative amplification w.r.t. V0";
  Modelica.Units.SI.Angle phi(displayUnit="deg")=
    wrapAngle(if abs(harmonicOut.y_arg)>0 then
      (harmonicInp.y_arg - harmonicOut.y_arg + pi) else 0)
    "Phase shift between input and output + pi";
  Modelica.Units.SI.Voltage vRef=-vInp.v*V0*k "Expected output";
  Modelica.Electrical.Analog.Sensors.VoltageSensor vOut
    annotation (Placement(
        transformation(
        extent={{-10,10},{10,-10}},
        rotation=270,
        origin={60,-20})));
  Modelica.Electrical.Analog.Sensors.VoltageSensor vInp annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
      origin={-60,-20})));
  OpAmpModels.OpAmpLimited opAmp(
    V0=V0,
    Vps=Vps,
    Vns=Vns,
    enableOutputRise=true,
    G_BW=G_BW,
    slewRate=slewRate)
    annotation (Placement(transformation(extent={{10,-10},{30,10}})));
  Modelica.Electrical.Analog.Basic.Ground ground
    annotation (Placement(transformation(extent={{-10,-100},{10,-80}})));
  Modelica.Electrical.Analog.Sources.CosineVoltage
                                                 vIn(V=Vinp,     f=f)
    annotation (Placement(transformation(
        extent={{-10,10},{10,-10}},
        rotation=270,
        origin={-40,-20})));
  Modelica.Electrical.Analog.Basic.Resistor rLo(R=RLo)
    annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={-20,-20})));
  Modelica.Electrical.Analog.Basic.Resistor rHi(R=RHi)  annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={-20,20})));

  Modelica.Blocks.Math.Harmonic harmonicOut(f=f, k=1)
    annotation (Placement(transformation(extent={{80,-30},{100,-10}})));
  Modelica.Blocks.Math.Harmonic harmonicInp(f=f, k=1)
    annotation (Placement(transformation(extent={{-80,-30},{-100,-10}})));
equation
  connect(ground.p, vIn.n) annotation (Line(
      points={{0,-80},{-40,-80},{-40,-30}},   color={0,0,255}));
  connect(opAmp.out, vOut.p) annotation (Line(
      points={{30,0},{60,0},{60,-10}}, color={0,0,255}));
  connect(ground.p, vOut.n) annotation (Line(
      points={{0,-80},{60,-80},{60,-30}},   color={0,0,255}));
  connect(opAmp.in_p, ground.p)
    annotation (Line(points={{10,-6},{0,-6},{0,-80}},      color={0,0,255}));
  connect(rLo.n, vIn.n) annotation (Line(points={{-20,-30},{-20,-40},{-40,-40},{
          -40,-30}}, color={0,0,255}));
  connect(vIn.p, rHi.p)
    annotation (Line(points={{-40,-10},{-40,30},{-20,30}}, color={0,0,255}));
  connect(rHi.n, rLo.p)
    annotation (Line(points={{-20,10},{-20,-10}}, color={0,0,255}));
  connect(opAmp.in_n, rLo.p)
    annotation (Line(points={{10,6},{-20,6},{-20,-10}},  color={0,0,255}));
  connect(vInp.n, vIn.n) annotation (Line(points={{-60,-30},{-60,-40},{-40,-40},
          {-40,-30}}, color={0,0,255}));
  connect(vOut.v, harmonicOut.u)
    annotation (Line(points={{71,-20},{78,-20}}, color={0,0,127}));
  connect(harmonicInp.u, vInp.v)
    annotation (Line(points={{-78,-20},{-71,-20}}, color={0,0,127}));
  connect(vInp.p, rHi.p) annotation (Line(points={{-60,-10},{-60,0},{-40,0},{-40,
          30},{-20,30}}, color={0,0,255}));
  annotation (Documentation(info="<html>
<p>
    This is a - due to low input voltage - rather theoretical measurement of amplilfication dependent of input frequency <code>f</code>.
</p>
<h4>Note:</h4>
<p>
At <code>f = fc</code>, amplification is <code>amp = 1/&radic;2</code> and phase is <code>phi = -45&deg;</code>
</p>
<p>Relationship between the parameters (which could be taken from manufacturer's datasheet):</p>
<table>
<tr><td>Open-loop amplification       </td><td><code>V0</code></td></tr>
<tr><td>Gain-bandwidth product        </td><td><code>G_BW</code></td></tr>
<tr><td>Cut-off frequency (open loop) </td><td><code>fc = G_BW/V0</code></td></tr>
<tr><td>Time constant of voltage rise </td><td><code>T = 1/(2*&pi;*fc)</code></td></tr>
<tr><td>Slew rate                     </td><td><code>slewRate</code></td></tr>
</table>
</html>"),
    experiment(
      StartTime=0,
      StopTime=2.5,
      Interval=1e-5,
      Tolerance=1e-006));
end MeasureAmplification;
