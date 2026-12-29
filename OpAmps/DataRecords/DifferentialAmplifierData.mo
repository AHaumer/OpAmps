within OpAmps.DataRecords;
record DifferentialAmplifierData "Data record for differential amplifier"
  extends Modelica.Icons.Record;
  parameter SI.Voltage VSource=400 "Source RMS voltage line-to-line"
    annotation (Dialog(group="Circuit"));
  parameter SI.Frequency fSource=50 "Source frequency"
    annotation (Dialog(group="Circuit"));
  parameter SI.Resistance RLoad=10
    "Load resistance of source"
    annotation (Dialog(group="Circuit"));
  parameter SI.Resistance RInstrument=100e3
    "Input resistance of instrument"
    annotation (Dialog(group="Circuit"));
  parameter SI.Resistance RGround=100e3
    "Resistance of ground connection"
    annotation (Dialog(group="Circuit"));
  parameter DataRecords.OpAmpData opAmpData
    annotation (choicesAllMatching=true, Dialog(group="OpAmp"), Placement(transformation(extent={{-10,-10},
            {10,10}})));
  parameter SI.Voltage Vps=+15 "Positive supply voltage"
    annotation (Dialog(group="OpAmp"));
  parameter SI.Voltage Vns=-15 "Negative supply voltage"
    annotation (Dialog(group="OpAmp"));
  parameter Real k=100 "Attenuation factor"
    annotation(Dialog(group="OpAmp"));
  parameter SI.Resistance R1=100e3 "Resistor 1"
    annotation (Dialog(group="OpAmp"));
  parameter SI.Resistance R2=R1 "Resistor 2"
    annotation (Dialog(group="OpAmp"));
  parameter SI.Resistance R3=R1/k "Resistor 3"
    annotation (Dialog(group="OpAmp"));
  parameter SI.Resistance R4=R3 "Resistor 4"
    annotation (Dialog(group="OpAmp"));
  annotation (defaultComponentPrefixes="parameter",
    defaultComponentName="difAmpData",
    Documentation(info="<html>
<p>
Summarizes parameters for:
</p>
<ul>
<li>Source</li>
<li>Differential amplifier</li>
<li>Measurement instrument</li>
</ul>
</html>"));
end DifferentialAmplifierData;
