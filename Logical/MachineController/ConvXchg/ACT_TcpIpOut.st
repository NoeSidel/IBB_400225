
ACTION ACT_TcpIpOut: 
	//Exchange Out
	Tcp1ConvOut.Bool[0].0	:= LbrConv.InfeedUnlocked;	
	Tcp1ConvOut.Bool[0].1	:= LbrConv.ReadyForProdSpeed;
	Tcp1ConvOut.Bool[0].2	:= LbrConv.ReadyToStart;
	Tcp1ConvOut.Bool[0].3	:= LbrConv.BOOL3;
	Tcp1ConvOut.Bool[0].4	:= LbrConv.Empty;
	Tcp1ConvOut.Bool[0].5	:= LbrConv.BOOL5;
	Tcp1ConvOut.Bool[0].6	:= LbrConv.BOOL6;
	Tcp1ConvOut.Bool[0].7	:= LbrConv.LifeBit;
	
	Tcp1ConvOut.Bool[1].0	:= LbrConv.BOOL8;
	Tcp1ConvOut.Bool[1].1	:= LbrConv.BOOL9;
	Tcp1ConvOut.Bool[1].2	:= LbrConv.BOOL10;
	Tcp1ConvOut.Bool[1].3	:= LbrConv.BOOL11;
	Tcp1ConvOut.Bool[1].4	:= LbrConv.BOOL12;
	Tcp1ConvOut.Bool[1].5	:= LbrConv.BOOL13;
	Tcp1ConvOut.Bool[1].6	:= LbrConv.BOOL14;
	Tcp1ConvOut.Bool[1].7	:= LbrConv.BOOL15;
	
	Tcp1ConvOut.Bool[2].0	:= LbrConv.BOOL16;
	Tcp1ConvOut.Bool[2].1	:= LbrConv.BOOL17;
	Tcp1ConvOut.Bool[2].2	:= LbrConv.BOOL18;
	Tcp1ConvOut.Bool[2].3	:= LbrConv.BOOL19;
	Tcp1ConvOut.Bool[2].4	:= LbrConv.BOOL20;
	Tcp1ConvOut.Bool[2].5	:= LbrConv.BOOL21;
	Tcp1ConvOut.Bool[2].6	:= LbrConv.BOOL22;
	Tcp1ConvOut.Bool[2].7	:= LbrConv.BOOL23;
	
	Tcp1ConvOut.Bool[3].0	:= LbrConv.BOOL24;
	Tcp1ConvOut.Bool[3].1	:= LbrConv.BOOL25;
	Tcp1ConvOut.Bool[3].2	:= LbrConv.BOOL26;
	Tcp1ConvOut.Bool[3].3	:= LbrConv.BOOL27;
	Tcp1ConvOut.Bool[3].4	:= LbrConv.BOOL28;
	Tcp1ConvOut.Bool[3].5	:= LbrConv.BOOL29;
	Tcp1ConvOut.Bool[3].6	:= LbrConv.BOOL30;
	Tcp1ConvOut.Bool[3].7	:= LbrConv.BOOL31;

	Tcp1ConvOut.Int[0]		:= H_TO_NINT(LbrConv.ActSpeed);
	Tcp1ConvOut.Int[1]		:= H_TO_NINT(LbrConv.ConvActSpeed);
	Tcp1ConvOut.Int[2]		:= H_TO_NINT(LbrConv.ItemsInMachine);
	
END_ACTION
