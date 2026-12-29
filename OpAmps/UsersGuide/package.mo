within OpAmps;
package UsersGuide "User's Guide"
   extends Modelica.Icons.Information;

   annotation (DocumentationClass=true, Documentation(info="<html>
<p>
The OpAmp model is based on the following aaumptions:
</p>
<ul>
<li>Input currents are zero, i.e. input impedance is infinite.</li>
<li>Output current is not limited, ie. output impedance is zero.</li>
<li>Open loop amplification is high (but not infinite).</li>
<li>Common mode rejection ratio is infinite.</li>
<li>Offset voltage is zero.</li>
<li>Output voltage is limited between positive and negative supply.</li>
<li>This means, the headroom of minimum and maximum output voltage to negattive and positive supply is 0.</li>
<li>Transient rise of the output voltage can be enabled and limited to given slew rate.</li>
<li>This leads to frequency dependent open loop amplification.</li>
</ul>
<h4>Relationship between the parameters (which could be taken from manufacturer's datasheet):</h4>
<table>
<tr><td>Open-loop DC amplification    </td><td><code>V0</code></td></tr>
<tr><td>Gain-bandwidth product        </td><td><code>G_BW</code></td></tr>
<tr><td>Cut-off frequency (open loop) </td><td><code>fc = G_BW/V0</code></td></tr>
<tr><td>Time constant of voltage rise </td><td><code>Tau = 1/(2*&pi;*fc)</code></td></tr>
<tr><td>Slew rate                     </td><td><code>slewRate</code></td></tr>
</table>
<h4>Typical parameter values:</h4>
<table>
<tr><td>Value             </td><td>default</td><td>  LM324</td><td>  LM741</td><td> TL072</td><td>Unit</td></tr>
<tr><td><code>V0  =</code></td><td>     15</td><td>    100</td><td>    200</td><td>    12</td><td>V/mV</td></tr>
<tr><td><code>G_BW=</code></td><td>   0.15</td><td>   1.20</td><td>   1.50</td><td>   5.25</td><td>GHz </td></tr>
<tr><td><code>fc  =</code></td><td>   10.0</td><td>   12.0</td><td>    7.5</td><td>   42.0</td><td>Hz  </td></tr>
<tr><td><code>Tau =</code></td><td>  15.92</td><td>  13.26</td><td>  21.22</td><td>   3.79</td><td>ms  </td></tr>
<tr><td>Slew rate =       </td><td>    0.1</td><td>    0.5</td><td>    0.5</td><td>   20.0</td><td>V/&micro;s</td></tr>
</table>
</html>"));
end UsersGuide;
