
ACTION ACT_EthIpOut: 
	
	//Prepare data from B&R to Rockwell
	EthIpConvOut[0].0			:= LbrConv.InfeedUnlocked;	
	EthIpConvOut[0].1 			:= LbrConv.ReadyForProdSpeed;
	EthIpConvOut[0].2 			:= LbrConv.ReadyToStart;
	EthIpConvOut[0].3 			:= LbrConv.BOOL3;
	EthIpConvOut[0].4 			:= LbrConv.Empty;
	EthIpConvOut[0].5 			:= LbrConv.BOOL5;
	EthIpConvOut[0].6 			:= LbrConv.BOOL6;
	EthIpConvOut[0].7 			:= LbrConv.LifeBit;
	EthIpConvOut[0].8			:= LbrConv.BOOL8;
	EthIpConvOut[0].9 			:= LbrConv.BOOL9;
	EthIpConvOut[0].10 			:= LbrConv.BOOL10;
	EthIpConvOut[0].11 			:= LbrConv.BOOL11;
	EthIpConvOut[0].12 			:= LbrConv.BOOL12;
	EthIpConvOut[0].13 			:= LbrConv.BOOL13;
	EthIpConvOut[0].14 			:= LbrConv.BOOL14;
	EthIpConvOut[0].15 			:= LbrConv.BOOL15;
	EthIpConvOut[1].0			:= LbrConv.BOOL16;
	EthIpConvOut[1].1 			:= LbrConv.BOOL17;
	EthIpConvOut[1].2 			:= LbrConv.BOOL18;
	EthIpConvOut[1].3 			:= LbrConv.BOOL19;
	EthIpConvOut[1].4 			:= LbrConv.BOOL20;
	EthIpConvOut[1].5 			:= LbrConv.BOOL21;
	EthIpConvOut[1].6 			:= LbrConv.BOOL22;
	EthIpConvOut[1].7 			:= LbrConv.BOOL23;
	EthIpConvOut[1].8			:= LbrConv.BOOL24;
	EthIpConvOut[1].9 			:= LbrConv.BOOL25;
	EthIpConvOut[1].10 			:= LbrConv.BOOL26;
	EthIpConvOut[1].11 			:= LbrConv.BOOL27;
	EthIpConvOut[1].12 			:= LbrConv.BOOL28;
	EthIpConvOut[1].13 			:= LbrConv.BOOL29;
	EthIpConvOut[1].14 			:= LbrConv.BOOL30;
	EthIpConvOut[1].15 			:= LbrConv.BOOL31;

	EthIpConvOut[2]				:= LbrConv.ActSpeed;
	EthIpConvOut[3]				:= LbrConv.ConvActSpeed;
	EthIpConvOut[4]				:= LbrConv.ItemsInMachine;
	
END_ACTION
