GET FILE="data.sav".
IF (id=1) score=58.
EXECUTE.
SAVE OUTFILE="data_revised.sav".
GET FILE="data_revised.sav".
LIST VARIABLES=id hours score.
DESCRIPTIVES VARIABLES=score /STATISTICS=MEAN STDDEV MIN MAX.
