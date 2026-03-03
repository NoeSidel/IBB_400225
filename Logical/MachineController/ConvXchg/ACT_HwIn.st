
ACTION ACT_HwIn: 
	
	//Exchange In
	ConvLbr.UnlockFromInfeed		:= diUnlockInfeed;
	ConvLbr.ConvOutReady 			:= diConvOutReady;
	ConvLbr.UnlockFromOutfeed 		:= diUnlockDischarge;
	ConvLbr.LowMediumInfeed			:= diConvLowMedium;
	ConvLbr.MediumHighInfeed		:= diConvMediumHigh;
	ConvLbr.MediumLowDischarge		:= diConvMediumLow;
	ConvLbr.HighMediumDischarge		:= diConvHighMedium;
	ConvLbr.SetPoint 				:= REAL_TO_INT(Normalizer(aiLabelerSpeedRef, ANALOG_LOW_LIMIT, ANALOG_HIGH_LIMIT, 0, gMachineMaxSpeed / 60, TRUE, TRUE));

	ConvError1	:= FALSE;
	ConvError2	:= FALSE;
			
END_ACTION
