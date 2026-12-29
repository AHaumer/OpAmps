within OpAmps.DataRecords;
record OpAmpData "OpAmp parameters"
  extends Modelica.Icons.Record;
  parameter String part="default" "OpAmp type";
  parameter Real V0=15.0e3 "No-load amplification";
  parameter SI.Frequency G_BW=0.15E6 "Gain-bandwidth-product";
  parameter SI.Frequency fc=G_BW/V0 "Cut-off frequency (open loop)";
  parameter SI.Time Tau=1/(2*pi*fc) "Time constant of firstOrder rise";
  parameter SI.VoltageSlope slewRate=0.1E6 "Slew rate";
  annotation(defaultComponentPrefixes="parameter", Icon(graphics={Rectangle(
          extent={{-70,-10},{70,-40}},
          lineColor={0,0,0},
          radius=10,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid), Text(
          extent={{-66,-12},{66,-38}},
          textColor={0,0,0},
          textString="%part")}));
end OpAmpData;
