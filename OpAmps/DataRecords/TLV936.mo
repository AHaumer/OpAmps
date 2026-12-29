within OpAmps.DataRecords;
record TLV936 "TLV936"
  extends OpAmps.DataRecords.OpAmpData(
    part="TLV936",
    V0=130.e3,
    G_BW=10.6e6,
    slewRate=25.e6);
  annotation(defaultComponentPrefixes="parameter");
end TLV936;
