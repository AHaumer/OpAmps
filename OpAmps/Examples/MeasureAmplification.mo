within OpAmps.Examples;
model MeasureAmplification "Measure open loop amplification"
  extends Modelica.Icons.Example;
  import Modelica.Constants.pi;
  import Modelica.Math.wrapAngle;
  import Modelica.Utilities.Streams.print;
  parameter SI.Voltage Vps=+15 "Positive supply";
  parameter SI.Voltage Vns=-15 "Negative supply";
  parameter SI.Voltage Vin=10 "Amplitude of input voltage";
  parameter Real V0=15000 "No-load amplification of opAmp";
  parameter SI.Frequency G_BW=0.15E6 "Gain-bandwidth-product";
  parameter SI.Frequency fc=G_BW/V0 "Cut-off frequency (open loop)";
  parameter SI.Time T=1/(2*pi*fc) "Time constant of firstOrder rise";
  parameter SI.VoltageSlope slewRate=0.1E6 "Slew rate";
  parameter SI.Resistance RLo=10;
  parameter SI.Resistance RHi=1/(1/10E3 + 1/10E6);
  parameter Real k=RLo/(RLo + RHi) "Voltage divider";
  parameter SI.Voltage Vpeak=10 "Desired peak output";
  parameter SI.Voltage Vinp=Vpeak/V0/k "Input peak voltage";
  parameter SI.Frequency f=10 "Input frequency";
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
        origin={50,-20})));
  Modelica.Electrical.Analog.Sensors.VoltageSensor vInp annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
      origin={-50,-20})));
  OpAmpModels.OpAmpLimited opAmp(
    V0=V0,
    Vps=Vps,
    Vns=Vns,
    enableOutputRise=true,
    G_BW=G_BW,
    slewRate=slewRate)
    annotation (Placement(transformation(extent={{20,-10},{40,10}})));
  Modelica.Electrical.Analog.Basic.Ground ground
    annotation (Placement(transformation(extent={{0,-60},{20,-40}})));
  Modelica.Electrical.Analog.Sources.CosineVoltage
                                                 vIn(V=Vinp,     f=f)
    annotation (Placement(transformation(
        extent={{-10,10},{10,-10}},
        rotation=270,
        origin={-30,-20})));
  Modelica.Electrical.Analog.Basic.Resistor rLo(R=RLo)
    annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={-10,-20})));
  Modelica.Electrical.Analog.Basic.Resistor rHi(R=RHi)  annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={-10,20})));

  Modelica.Blocks.Math.Harmonic harmonicOut(f=f, k=1)
    annotation (Placement(transformation(extent={{70,-30},{90,-10}})));
  Modelica.Blocks.Math.Harmonic harmonicInp(f=f, k=1)
    annotation (Placement(transformation(extent={{-70,-30},{-90,-10}})));
equation
  connect(ground.p, vIn.n) annotation (Line(
      points={{10,-40},{-30,-40},{-30,-30}},  color={0,0,255}));
  connect(opAmp.out, vOut.p) annotation (Line(
      points={{40,0},{50,0},{50,-10}}, color={0,0,255}));
  connect(ground.p, vOut.n) annotation (Line(
      points={{10,-40},{50,-40},{50,-30}},  color={0,0,255}));
  connect(opAmp.in_p, ground.p)
    annotation (Line(points={{20,-6},{10,-6},{10,-40}},    color={0,0,255}));
  connect(rLo.n, vIn.n) annotation (Line(points={{-10,-30},{-10,-40},{-30,-40},{
          -30,-30}}, color={0,0,255}));
  connect(vIn.p, rHi.p)
    annotation (Line(points={{-30,-10},{-30,30},{-10,30}}, color={0,0,255}));
  connect(rHi.n, rLo.p)
    annotation (Line(points={{-10,10},{-10,-10}}, color={0,0,255}));
  connect(opAmp.in_n, rLo.p)
    annotation (Line(points={{20,6},{-10,6},{-10,-10}},  color={0,0,255}));
  connect(vInp.n, vIn.n) annotation (Line(points={{-50,-30},{-50,-40},{-30,-40},
          {-30,-30}}, color={0,0,255}));
  connect(vOut.v, harmonicOut.u)
    annotation (Line(points={{61,-20},{68,-20}}, color={0,0,127}));
  connect(harmonicInp.u, vInp.v)
    annotation (Line(points={{-68,-20},{-61,-20}}, color={0,0,127}));
  connect(vInp.p, rHi.p) annotation (Line(points={{-50,-10},{-50,0},{-30,0},{-30,
          30},{-10,30}}, color={0,0,255}));
  annotation (Documentation(info="<html>
<p>
    This is a - due to low input voltage - rather theoretical measuremnt of amplilfication dependent of input frequency <code>f</code>.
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
