within OpAmps.DataRecords;
record OPA2192 "OPA2192"
  extends OpAmps.DataRecords.OpAmpData(
    part="OPA2192",
    A_OL=10000.e3,
    G_BW=10.0e6,
    SR=20.e6);
  annotation(defaultComponentPrefixes="parameter");
end OPA2192;
