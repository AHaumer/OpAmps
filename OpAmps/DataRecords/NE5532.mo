within OpAmps.DataRecords;
record NE5532 "NE5532"
  extends OpAmps.DataRecords.OpAmpData(
    part="NE5532",
    A_OL=100.e3,
    G_BW=10.0e6,
    SR=9.0e6);
  annotation(defaultComponentPrefixes="parameter");
end NE5532;
