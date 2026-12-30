within OpAmps.DataRecords;
record LM741 "LM741"
  extends OpAmps.DataRecords.OpAmpData(
    part="LM741",
    A_OL=200.e3,
    G_BW=1.50e6,
    SR=0.5e6);
  annotation(defaultComponentPrefixes="parameter");
end LM741;
