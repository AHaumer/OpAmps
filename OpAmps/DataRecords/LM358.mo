within OpAmps.DataRecords;
record LM358 "LM358"
  extends OpAmps.DataRecords.OpAmpData(
    part="LM358",
    A_OL=140.e3,
    G_BW=1.20e6,
    SR=0.5e6);
  annotation(defaultComponentPrefixes="parameter");
end LM358;
