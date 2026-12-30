within OpAmps.DataRecords;
record OPA2134 "OPA2134"
  extends OpAmps.DataRecords.OpAmpData(
    part="OPA2134",
    A_OL=1000.e3,
    G_BW=8.0e6,
    SR=20.e6);
  annotation(defaultComponentPrefixes="parameter");
end OPA2134;
