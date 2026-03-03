
ACTION ACT_ConvXchg: 
	
	//In
	MCHmi.ConvXchg.In.UnlockFromInfeed		:= ConvLbr.UnlockFromInfeed;		//TCP, Eth, HW
	MCHmi.ConvXchg.In.DryerNotReady			:= ConvLbr.DryerNotReady;			//TCP, Eth
	MCHmi.ConvXchg.In.OvenHeatingRequest	:= ConvLbr.OvenHeatingRequest;		//TCP, Eth
	MCHmi.ConvXchg.In.LifeBit				:= ConvLbr.LifeBit;					//TCP, Eth
	MCHmi.ConvXchg.In.ConvOutReady			:= ConvLbr.ConvOutReady;			//TCP, Eth, HW
	MCHmi.ConvXchg.In.UnlockFromOutfeed		:= ConvLbr.UnlockFromOutfeed;		//TCP, Eth, HW
	MCHmi.ConvXchg.In.RejectTableFull		:= ConvLbr.RejectTableFull;			//TCP, Eth
	MCHmi.ConvXchg.In.OutInspectorNotReady	:= ConvLbr.OutInspectorNotReady;	//TCP, Eth
	MCHmi.ConvXchg.In.OutCoderNotReady		:= ConvLbr.OutCoderNotReady;		//TCP, Eth
	MCHmi.ConvXchg.In.Freeze				:= ConvLbr.Freeze;					//
	MCHmi.ConvXchg.In.LowMediumInfeed		:= ConvLbr.LowMediumInfeed;			//TCP, Eth, HW
	MCHmi.ConvXchg.In.MediumHighInfeed		:= ConvLbr.MediumHighInfeed;		//TCP, Eth, HW
	MCHmi.ConvXchg.In.MediumLowDischarge	:= ConvLbr.MediumLowDischarge;		//TCP, Eth, HW
	MCHmi.ConvXchg.In.HighMediumDischarge	:= ConvLbr.HighMediumDischarge;		//TCP, Eth, HW
	MCHmi.ConvXchg.In.SetPoint				:= ConvLbr.SetPoint;				//TCP, Eth, HW
	
	//Out
	MCHmi.ConvXchg.Out.InfeedUnlocked		:= LbrConv.InfeedUnlocked;			//TCP, Eth, HW
	MCHmi.ConvXchg.Out.ReadyForProdSpeed	:= LbrConv.ReadyForProdSpeed;		//TCP, Eth
	MCHmi.ConvXchg.Out.ReadyToStart			:= LbrConv.ReadyToStart;			//TCP, Eth
	MCHmi.ConvXchg.Out.Empty				:= LbrConv.Empty;					//TCP, Eth
	MCHmi.ConvXchg.Out.LifeBit				:= LbrConv.LifeBit;					//TCP, Eth
	MCHmi.ConvXchg.Out.ActSpeed				:= LbrConv.ActSpeed;				//TCP, Eth, HW
	MCHmi.ConvXchg.Out.ConvActSpeed			:= LbrConv.ConvActSpeed;			//TCP, Eth
	MCHmi.ConvXchg.Out.ItemsInMachine		:= LbrConv.ItemsInMachine;			//TCP, Eth
					
END_ACTION
