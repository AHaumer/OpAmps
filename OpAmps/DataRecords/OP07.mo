within OpAmps.DataRecords;
record OP07 "OP07"
  extends OpAmps.DataRecords.OpAmpData(
    part="OP07",
    A_OL=400.e3,
    G_BW=0.60e6,
    SR=0.3e6);
  annotation(defaultComponentPrefixes="parameter");
end OP07;
