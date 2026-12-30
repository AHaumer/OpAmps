within OpAmps.DataRecords;
record OpAmpData "OpAmp parameters"
  extends Modelica.Icons.Record;
  parameter String part="default" "OpAmp type";
  parameter Real A_OL=100.0e3 "Open-loop amplification";
  parameter SI.Frequency G_BW=1.00E6 "Gain-bandwidth-product";
  parameter SI.Frequency fc=G_BW/A_OL "Cut-off frequency (open loop)";
  parameter SI.Time Tau=1/(2*pi*fc) "Time constant of firstOrder output rise";
  parameter SI.VoltageSlope SR=0.5E6 "Slew rate";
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
