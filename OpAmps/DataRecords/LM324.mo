within OpAmps.DataRecords;
record LM324 "LM324"
  extends OpAmps.DataRecords.OpAmpData(
    part="LM324",
    A_OL=100.e3,
    G_BW=1.20e6,
    SR=0.5e6);
  annotation(defaultComponentPrefixes="parameter");
end LM324;
