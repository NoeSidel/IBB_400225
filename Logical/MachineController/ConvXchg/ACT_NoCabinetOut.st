
ACTION ACT_NoCabinetOut: 
	//Exchange Out
	doInfeedUnlocked	:= LbrConv.InfeedUnlocked;	
	
	aoLabelerActSpeed	:= REAL_TO_INT(Normalizer(LbrConv.ActSpeed, 0, gMachineMaxSpeed, ANALOG_LOW_LIMIT, ANALOG_HIGH_LIMIT, TRUE, TRUE));
	
END_ACTION
