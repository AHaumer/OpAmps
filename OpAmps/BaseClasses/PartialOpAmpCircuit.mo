within OpAmps.BaseClasses;
partial model PartialOpAmpCircuit
  extends Modelica.Electrical.Analog.Interfaces.FourPin;
 parameter DataRecords.OpAmpData opAmpData
    annotation (choicesAllMatching=true, Placement(transformation(extent={{60,60},{80,80}})));
  parameter SI.Voltage Vps=+15 "Positive supply"
    annotation(Dialog(group="Supply"));
  parameter SI.Voltage Vns=-15 "Negative supply"
    annotation(Dialog(group="Supply"));
  OpAmpModels.OpAmpLimited opAmp(
    opAmpData=opAmpData,
    Vps=Vps,
    Vns=Vns) annotation (Placement(transformation(extent={{-10,-10},{10,10}})));
equation
  connect(n1, n2)
    annotation (Line(points={{-100,-100},{100,-100}}, color={0,0,255}));
  annotation (Icon(graphics={   Polygon(
          points={{-60,70},{70,0},{-60,-70},{-60,70}},
          lineColor={0,0,255},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Text(
          extent={{-148,150},{152,110}},
          textString="%name",
          textColor={0,0,255})}));
end PartialOpAmpCircuit;
