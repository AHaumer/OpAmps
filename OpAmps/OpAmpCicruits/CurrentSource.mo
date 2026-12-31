within OpAmps.OpAmpCicruits;
model CurrentSource "Constant current for Pt100 measurement"
  extends Modelica.Electrical.Analog.Interfaces.TwoPin;
  parameter DataRecords.OpAmpData opAmpData
    annotation (choicesAllMatching=true, Placement(transformation(extent={{-10,80},{10,100}})));
  final parameter Boolean enableOutputRise=false "Enable rise of output voltage";
  parameter SI.Voltage Vps= +15 "Positive supply voltage";
  parameter SI.Voltage Vns=-Vps "Negative supply voltage";
  parameter SI.Current Iref=0.1e-3 "Desired current";
  parameter SI.Resistance Rref=10e3 "Reference resistance";
  parameter SI.Voltage Vref=Rref*Iref "Reference voltage";
  Modelica.Electrical.Analog.Basic.Resistor rRef(R=Rref)  annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        origin={60,-30},
        rotation=270)));
  Modelica.Electrical.Analog.Sources.ConstantVoltage vRef(V=Vref)
                                                               annotation (
      Placement(transformation(
        extent={{-10,-10},{10,10}},
        origin={20,-30},
        rotation=270)));
  OpAmpModels.OpAmpLimited opAmp(
    Vps=Vps,
    Vns=Vns,
    enableOutputRise=enableOutputRise)
    annotation (Placement(transformation(extent={{10,-10},{-10,10}})));
  Modelica.Electrical.Analog.Basic.Ground ground
    annotation (Placement(transformation(extent={{30,-70},{50,-50}})));
equation
  connect(rRef.p, opAmp.in_n)
    annotation (Line(points={{60,-20},{60,6},{10,6}},    color={0,0,255}));
  connect(rRef.n, ground.p)
    annotation (Line(points={{60,-40},{60,-50},{40,-50}},
                                                   color={0,0,255}));
  connect(ground.p, vRef.n)
    annotation (Line(points={{40,-50},{20,-50},{20,-40}},
                                                   color={0,0,255}));
  connect(vRef.p, opAmp.in_p)
    annotation (Line(points={{20,-20},{20,-6},{10,-6}},    color={0,0,255}));
  connect(n, opAmp.in_n)
    annotation (Line(points={{100,0},{60,0},{60,6},{10,6}}, color={0,0,255}));
  connect(opAmp.out, p)
    annotation (Line(points={{-10,0},{-100,0}}, color={0,0,255}));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Line(points={{-20,0},{20,0}},  color={0,0,255},
          origin={-70,0},
          rotation=180),
        Ellipse(
          extent={{-50,50},{50,-50}},
          lineColor={0,0,255},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid,
          rotation=180),
        Line(points={{0,-50},{0,50}}, color={0,0,255},
          rotation=180),
        Line(points={{-20,0},{20,0}},color={0,0,255},
          origin={70,0},
          rotation=180),
        Polygon(
          points={{15,0},{-15,10},{-15,-10},{15,0}},
          lineColor={0,0,255},
          fillColor={0,0,255},
          fillPattern=FillPattern.Solid,
          origin={-75,0},
          rotation=180),
        Text(
          extent={{-150,100},{150,60}},
          textString="%name",
          textColor={0,0,255}),
        Line(points={{0,30},{0,50}},  color={0,0,255},
          rotation=180,
          origin={0,-20}),
        Line(points={{0,10},{0,50}},  color={0,0,255},
          rotation=270,
          origin={-30,-70}),
        Line(points={{0,6},{0,34}},   color={0,0,255},
          rotation=270,
          origin={-20,-80}),
        Line(points={{0,12},{0,28}},  color={0,0,255},
          rotation=270,
          origin={-20,-90})}),                                   Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>
This is a current source to be used on Pt100 temperature measurements.<br>
The OpAmp controls his output such way, that the differential input voltage is nearly zero.<br>
The differential input voltage is the difference between the voltage drop of the output current (coming back at the other connector from the Pt100) 
across the reference resistor and the reference voltage. Therefore the output current applied to the Pt100 is constant.
</p>
</html>"));
end CurrentSource;
