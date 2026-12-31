within OpAmps.Examples.Discrete;
model Comparator "Comparator"
  extends Modelica.Icons.Example;
  parameter SI.Voltage Vin=5 "Amplitude of input voltage";
  parameter SI.Frequency f=10 "Frequency of input voltage";

  parameter SI.Voltage Vps=+15 "Positive supply";
  parameter SI.Voltage Vns=-15 "Negative supply";
  parameter SI.Voltage Vref=0 "Reference voltage";
  parameter Real k=(Vref - Vns)/(Vps - Vns) "Calculated potentiometer ratio to reach Vref";
  parameter SI.Resistance R=1000 "Resistance of potentiometer";
  OpAmpModels.OpAmpLimited opAmp(useSupply=true) annotation (Placement(transformation(extent={{-10,10},{10,-10}})));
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
  Modelica.Electrical.Analog.Basic.Ground ground annotation (Placement(transformation(extent={{-10,-100},{10,-80}})));
  Modelica.Electrical.Analog.Basic.Potentiometer potentiometer(R=R, rConstant=k) annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        origin={-10,-40},
        rotation=270)));
  Modelica.Electrical.Analog.Sources.SupplyVoltage supplyVoltage(Vps=Vps, Vns=Vns) annotation (Placement(transformation(
        extent={{10,10},{-10,-10}},
        origin={10,-40},
        rotation=90)));
equation
  connect(vIn.p, opAmp.in_p) annotation (Line(
      points={{-60,10},{-60,20},{-20,20},{-20,6},{-10,6}},
                                                color={0,0,255}));
  connect(opAmp.out, vOut.p) annotation (Line(
      points={{10,0},{60,0},{60,-10}}, color={0,0,255}));
  connect(ground.p, vOut.n) annotation (Line(
      points={{0,-80},{60,-80},{60,-30}},   color={0,0,255}));
  connect(ground.p, vIn.n) annotation (Line(
      points={{0,-80},{-60,-80},{-60,-10}},   color={0,0,255}));
  connect(ground.p, supplyVoltage.ground) annotation (Line(
      points={{0,-80},{0,-40},{10,-40}},
                                    color={0,0,255}));
  connect(potentiometer.contact, opAmp.in_n)
    annotation (Line(points={{-20,-50},{-20,-6},{-10,-6}}, color={0,0,255}));
  connect(supplyVoltage.pin_p, opAmp.s_p) annotation (Line(points={{10,-30},{10,
          -20},{0,-20},{0,-10}}, color={0,0,255}));
  connect(potentiometer.pin_n, supplyVoltage.pin_n) annotation (Line(points={{
          -10,-50},{-10,-60},{10,-60},{10,-50}}, color={0,0,255}));
  connect(potentiometer.pin_p, supplyVoltage.pin_p) annotation (Line(points={{
          -10,-30},{-10,-20},{10,-20},{10,-30}}, color={0,0,255}));
  connect(supplyVoltage.pin_n, opAmp.s_n) annotation (Line(points={{10,-50},{10,
          -60},{30,-60},{30,20},{0,20},{0,10}}, color={0,0,255}));
  annotation (Documentation(info="<html>
<p>This is a comparator. Resistance R1 can be chosen, resistance R2 is defined by the desired reference voltage Vref (between Vns and Vps). 
The output switches between Vns for input voltage &lt; Vref and Vps for input voltage &gt; Vref (without hysteresis).</p>
</html>"),
    experiment(
      StartTime=0,
      StopTime=1,
      Tolerance=1e-006,
      Interval=0.001));
end Comparator;
