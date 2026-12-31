within OpAmps.Utilities;
block LinearDependency
  extends Modelica.Blocks.Interfaces.SISO;
  parameter Real y0 "Common gain";
  parameter Real k  "Input gain";
equation
  y=y0*(1 + k*u);
  annotation (Icon(graphics={Text(
          extent={{-100,20},{100,-20}},
          textColor={0,0,255},
          textString="%y0*(1+%k)")}));
end LinearDependency;
