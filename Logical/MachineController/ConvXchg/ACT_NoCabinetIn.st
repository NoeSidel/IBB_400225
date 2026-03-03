
ACTION ACT_NoCabinetIn: 
	
	//Sensors
	TON_GateOpen	(PT := (UINT_TO_TIME (MCConfig.Interlock.Hw.OpenGateDelayOn)));
	TOF_GateOpen	(IN := TON_GateOpen.Q, PT := (UINT_TO_TIME (MCConfig.Interlock.Hw.OpenGateDelayOff)));
	TON_TooFull		(PT := (UINT_TO_TIME (MCConfig.Interlock.Hw.TooFullAtOutletDelayOn)));
	TOF_TooFull		(IN := TON_TooFull.Q, PT := (UINT_TO_TIME (MCConfig.Interlock.Hw.TooFullAtOutletDelayOff)));
	
	TON_MediumHigh	(PT := (UINT_TO_TIME (MCConfig.Interlock.Hw.MediumHighSpeedDelayOn)));
	TOF_MediumHigh	(IN := TON_MediumHigh.Q, PT := (UINT_TO_TIME (MCConfig.Interlock.Hw.MediumHighSpeedDelayOff)));
	TON_LowMedium	(PT := (UINT_TO_TIME (MCConfig.Interlock.Hw.LowMediumSpeedDelayOn)));
	TOF_LowMedium	(IN := TON_LowMedium.Q, PT := (UINT_TO_TIME (MCConfig.Interlock.Hw.LowMediumSpeedDelayOff)));
	TON_MediumLow	(PT := (UINT_TO_TIME (MCConfig.Interlock.Hw.MediumLowSpeedDelayOn)));
	TOF_MediumLow	(IN := TON_MediumLow.Q, PT := (UINT_TO_TIME (MCConfig.Interlock.Hw.MediumLowSpeedDelayOff)));
	TON_HighMedium	(PT := (UINT_TO_TIME (MCConfig.Interlock.Hw.HighMediumSpeedDelayOn)));
	TOF_HighMedium	(IN := TON_HighMedium.Q, PT := (UINT_TO_TIME (MCConfig.Interlock.Hw.HighMediumSpeedDelayOff)));

	//Gate open from infeed
	TON_GateOpen.IN := MCConfig.Interlock.Hw.GateOpen AND
						( (NOT MCConfig.Interlock.Hw.GateOpenType AND NOT diOpenGateInfeed)
						OR (MCConfig.Interlock.Hw.GateOpenType AND diOpenGateInfeed));

	//Too full at discharge
	TON_TooFull.IN := MCConfig.Interlock.Hw.TooFullAtOutlet AND
						( (NOT MCConfig.Interlock.Hw.TooFullAtOutletType AND NOT diTooFullDischarge)
						OR (MCConfig.Interlock.Hw.TooFullAtOutletType AND diTooFullDischarge));

	//Medium to high
	TON_MediumHigh.IN := MCConfig.Interlock.Hw.MediumHighSpeed AND
						( (NOT MCConfig.Interlock.Hw.MediumHighSpeedType AND NOT diChangeSpeedMediumHigh)
						OR (MCConfig.Interlock.Hw.MediumHighSpeedType AND diChangeSpeedMediumHigh));

	//Low to medium
	TON_LowMedium.IN := MCConfig.Interlock.Hw.LowMediumSpeed AND
						( (NOT MCConfig.Interlock.Hw.LowMediumSpeedType AND NOT diChangeSpeedLowMedium)
						OR (MCConfig.Interlock.Hw.LowMediumSpeedType AND diChangeSpeedLowMedium));

	//Medium to low
	TON_MediumLow.IN := MCConfig.Interlock.Hw.MediumLowSpeed AND
						( (NOT MCConfig.Interlock.Hw.MediumLowSpeedType AND NOT diChangeSpeedMediumLow)
						OR (MCConfig.Interlock.Hw.MediumLowSpeedType AND diChangeSpeedMediumLow));

	//High to medium
	TON_HighMedium.IN := MCConfig.Interlock.Hw.HighMediumSpeed AND
						( (NOT MCConfig.Interlock.Hw.HighMediumSpeedType AND NOT diChangeSpeedHighMedium)
						OR (MCConfig.Interlock.Hw.HighMediumSpeedType AND diChangeSpeedHighMedium));

	
	//Exchange In
	ConvLbr.UnlockFromInfeed		:= TOF_GateOpen.Q;
	ConvLbr.ConvOutReady 			:= diConvOutReady;
	ConvLbr.UnlockFromOutfeed 		:= TOF_TooFull.Q;
	ConvLbr.LowMediumInfeed			:= TOF_LowMedium.Q;
	ConvLbr.MediumHighInfeed		:= TOF_MediumHigh.Q;
	ConvLbr.MediumLowDischarge		:= TOF_MediumLow.Q;
	ConvLbr.HighMediumDischarge		:= TOF_HighMedium.Q;

	ConvError1	:= FALSE;
	ConvError2	:= FALSE;
			
END_ACTION
