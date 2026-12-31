within OpAmps.DataRecords;
record OPA445 "OPA445"
  extends OpAmps.DataRecords.OpAmpData(
    part="OPA445",
    A_OL=316.23e3,
    G_BW=2.0e6,
    SR=15.e6);
  annotation(defaultComponentPrefixes="parameter");
end OPA445;
