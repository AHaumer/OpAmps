within OpAmps.DataRecords;
record LM324 "LM324"
  extends OpAmps.DataRecords.OpAmpData(
    part="LM324",
    V0=100.e3,
    G_BW=1.20e6,
    slewRate=0.5e6);
  annotation(defaultComponentPrefixes="parameter");
end LM324;
