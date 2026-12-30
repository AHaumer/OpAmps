within OpAmps.Utilities;
block HalfPeriod "Detect half period of signal"
  extends Modelica.Blocks.Icons.DiscreteBlock;
  Modelica.Blocks.Interfaces.RealInput u
    annotation (Placement(transformation(extent={{-140,-20},{-100,20}})));
  discrete Modelica.Blocks.Interfaces.RealOutput y(start=0)
    annotation (Placement(transformation(extent={{100,-10},{120,10}})));
  discrete Modelica.Blocks.Interfaces.BooleanOutput trg=change(uPos)
    annotation (Placement(transformation(extent={{100,-70},{120,-50}})));
protected
  discrete SI.Time t;
  Boolean uPos=u>=0;
initial equation
  t=time;
  pre(uPos)=pre(u)>=0;
algorithm
  when change(uPos) then
    y:=time - pre(t);
    t:=time;
  end when;
  annotation (Documentation(info="<html>
<p>
At zero crossings of the input signal <code>u</code>, the difference from actual time minus the time instant of the last zero crossing is calculated. 
For signals with two crossings per period (if there is a zero crossing exactly at the beginning and the next one exactly at the end of half the period, 
those two zero crossing are counted as only one), the result is exactly half of the period. 
This can be used to check whether the timing of signals is constant. 
Note that the first meaningful result is delivered at the time instant of the second zero crossing.
</p>
</html>"));
end HalfPeriod;
