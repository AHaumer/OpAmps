within OpAmps.UsersGuide;
class ReleaseNotes "Release notes"
extends Modelica.Icons.ReleaseNotes;

annotation (Documentation(info="<html>

<h5>Version 3.x.x, 202x-xx-xx</h5>
<ul>
<li>Added some OpAmp parameter sets</li>
<li>Added Antoniou circuit (GIC, simulated inductor)</li>
<li>Added InstrumentationAmplifier</li>
<li>Added strain gauge measurement with InstrumentationAmplifier</li>
<li>Added Pt100 measurement with constant current source and InstrumentationAmplifier</li>
</ul>

<h5>Version 3.0.0, 2026-12-30</h5>
<ul>
<li>Naming of parameter open-loop amplification changed to A_OL</li>
<li>Naming of parameter slew rate changed to SR</li>
<li>Changed default parameters to more realistic values</li>
<li>Added several OpAmp parameter sets</li>
<li>Corrected example SchmittTrigger</li>
</ul>

<h5>Version 2.0.0, 2026-12-29</h5>
<ul>
<li>Implemented OpAmpCircuits and ControlCircuit</li>
<li>Implemented OpAmpData parameter records</li>
</ul>

<h5>Version 1.0.0, 2026-12-26</h5>
<ul>
<li>Initial release</li>
</ul>

</html>"));
end ReleaseNotes;
