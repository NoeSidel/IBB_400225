
PROGRAM _CYCLIC
	
	ACT_Switchcam;
	ACT_FastReact;
	IF HandlingConfig.Optional.IBB THEN
		ACT_IBB;
	END_IF
	ACT_LabelCheck;
	
	IF HandlingConfig.Optional.BrokenBottle THEN
		ACT_BrokenBottleIn;
	END_IF
	
	IF HandlingConfig.Optional.BrokenBottleOut THEN
		ACT_BrokenBottleOut;
	END_IF
	
	IF HandlingConfig.Optional.Coder THEN
		ACT_Coder;
	END_IF
	
	IF HandlingConfig.Optional.NoScrew THEN
		ACT_NoScrew;
	END_IF
	
END_PROGRAM
