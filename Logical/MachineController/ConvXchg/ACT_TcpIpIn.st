
ACTION ACT_TcpIpIn: 
	
	//Partner 1
	TcpIp1.Enable_Com 		:= TRUE;
	TcpIp1.Enable_Server 	:= FALSE;
	TcpIp1.ETH_Card			:= 'IF2';
	TcpIp1.IP_Address 		:= MCConfig.Interlock.Eth1.IpAddress;
	TcpIp1.Local_Port 		:= MCConfig.Interlock.Eth1.OwnPort;
	TcpIp1.Remote_Port 		:= MCConfig.Interlock.Eth1.PeerPort;
	TcpIp1.Rcv_Time_Out 	:= UDINT_TO_TIME(MCConfig.Interlock.Eth1.Timeout * 1000);
	TcpIp1.Recv_Buffer 		:= ADR(Tcp1ConvIn);
	TcpIp1.Recv_Length 		:= SIZEOF(Tcp1ConvIn);
	TcpIp1.Send_Buffer 		:= ADR(Tcp1ConvOut);
	TcpIp1.Send_Length 		:= SIZEOF(Tcp1ConvOut);
	TcpIp1.Send_Time_Act 	:= T#100ms;

	TcpIp1();
	
	//Partner 2
	TcpIp2.Enable_Com 		:= FALSE;				//Enable if you need second partner
	TcpIp2.Enable_Server 	:= FALSE;
	TcpIp2.ETH_Card			:= 'IF2';
	TcpIp2.IP_Address 		:= MCConfig.Interlock.Eth2.IpAddress;
	TcpIp2.Local_Port 		:= MCConfig.Interlock.Eth2.OwnPort;
	TcpIp2.Remote_Port 		:= MCConfig.Interlock.Eth2.PeerPort;
	TcpIp2.Rcv_Time_Out 	:= UDINT_TO_TIME(MCConfig.Interlock.Eth2.Timeout * 1000);
	TcpIp2.Recv_Buffer 		:= ADR(Tcp2ConvIn);
	TcpIp2.Recv_Length 		:= SIZEOF(Tcp2ConvIn);
	TcpIp2.Send_Buffer 		:= ADR(Tcp2ConvOut);
	TcpIp2.Send_Length 		:= SIZEOF(Tcp2ConvOut);
	TcpIp2.Send_Time_Act 	:= T#100ms;

	TcpIp2();
	
	//Exchange In
	ConvLbr.UnlockFromInfeed		:= Tcp1ConvIn.Bool[0].0;
	ConvLbr.DryerNotReady 			:= Tcp1ConvIn.Bool[0].1;
	ConvLbr.OvenHeatingRequest		:= Tcp1ConvIn.Bool[0].3;
	ConvLbr.LifeBit 				:= Tcp1ConvIn.Bool[0].7;
	ConvLbr.ConvOutReady 			:= Tcp1ConvIn.Bool[1].0;
	ConvLbr.UnlockFromOutfeed 		:= Tcp1ConvIn.Bool[1].1;
	ConvLbr.RejectTableFull 		:= Tcp1ConvIn.Bool[1].2;
	ConvLbr.OutInspectorNotReady 	:= Tcp1ConvIn.Bool[1].3;
	ConvLbr.OutCoderNotReady 		:= Tcp1ConvIn.Bool[1].4;
	ConvLbr.LowMediumInfeed			:= Tcp1ConvIn.Bool[2].0;
	ConvLbr.MediumHighInfeed		:= Tcp1ConvIn.Bool[2].1;
	ConvLbr.MediumLowDischarge		:= Tcp1ConvIn.Bool[2].2;
	ConvLbr.HighMediumDischarge		:= Tcp1ConvIn.Bool[2].3;
	ConvLbr.SetPoint 				:= N_TO_HINT(Tcp1ConvIn.Int[0]);

	//Error
	RF_LifeBit1.CLK		:= Tcp1ConvIn.Bool[0].7;
	RF_LifeBit1();
	TOF_LifeError1.IN	:= RF_LifeBit1.Q;
	TOF_LifeError1(PT := T#5s);
	ConvError1	:= TcpIp1.Enable_Com AND (TcpIp1.ERROR OR NOT TOF_LifeError1.Q);

	RF_LifeBit2.CLK		:= Tcp2ConvIn.Bool[0].7;
	RF_LifeBit2();
	TOF_LifeError2.IN	:= RF_LifeBit2.Q;
	TOF_LifeError2(PT := T#5s);
	ConvError2	:= TcpIp2.Enable_Com AND (TcpIp2.ERROR OR NOT TOF_LifeError2.Q);

END_ACTION
