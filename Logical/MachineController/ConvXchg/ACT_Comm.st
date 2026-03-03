
ACTION ACT_Comm: 

	//Management Exchange labeler to conveyor

	//Life bit
	ExchangeLifeBit.IN 				:= TRUE;
	ExchangeLifeBit.TimeLow			:= T#500MS;
	ExchangeLifeBit.TimeHigh 		:= T#500MS;	
	ExchangeLifeBit();
	
	// Boolean
	LbrConv.LifeBit					:= ExchangeLifeBit.Q;
	LbrConv.InfeedUnlocked			:= NOT GateCmdClose;
	LbrConv.ReadyForProdSpeed		:= gMM[MC].Status.UnitModeCurrent = MODE_AUTO AND gMM[MC].Status.GroupExecute AND NOT SpeedLimited;
	LbrConv.ReadyToStart			:= gMM[MC].Status.UnitModeCurrent = MODE_AUTO AND gMM[MC].Status.GroupExecute AND NOT gMM[MC].Status.GroupHold;
	LbrConv.Empty					:= gMachineEmpty;

	doConvMachineCycle				:= gStepCam AND NOT GateCmdClose;

	//Int
	LbrConv.ActSpeed 		:= REAL_TO_INT(gMM[MC].Status.CurMachSpeed);
	LbrConv.ConvActSpeed 	:= REAL_TO_INT(gConvOutSpeedVal * 10);
	LbrConv.ItemsInMachine	:= gItemsInMachine;

END_ACTION
