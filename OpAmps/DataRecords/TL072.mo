within OpAmps.DataRecords;
record TL072 "TL072"
  extends OpAmps.DataRecords.OpAmpData(
    part="TL072",
    A_OL=1000.e3,
    G_BW=5.25e6,
    SR=20.e6);
  annotation(defaultComponentPrefixes="parameter");
end TL072;
