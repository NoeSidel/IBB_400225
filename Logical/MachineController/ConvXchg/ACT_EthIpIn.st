
ACTION ACT_EthIpIn: 
	
	//Data Exchange Management
	EthIpComm.Enable                    := TRUE;
	EthIpComm.IP_Address_Partner        := '192.168.20.23';		//Partner ip address, see file data object
	EthIpComm.Alive_Bit_From_Partner    := ExchangeLifeBit.Q;	//Life bit, 1s
	EthIpComm.Reset                     := EthIpReset;			//Reset button: in case of error comunication retry to ping and then open communication with partner
	EthIpComm.TimeOut_Value             := 5000;				//(OPTIONAL) TimeOut Value [ms]. Default value if no setting is 5000 [ms]. Min value accepted 3000 [ms]
	EthIpComm.Config_DataObject         := ADR('ETHIP');		//Pointer to data object configuration
	EthIpComm();

	//Read received data from Rockwell to B&R
	ConvLbr.UnlockFromInfeed		:= EthIpConvIn[0].0;
	ConvLbr.DryerNotReady 			:= EthIpConvIn[0].1;
	ConvLbr.OvenHeatingRequest		:= EthIpConvIn[0].3;
	ConvLbr.LifeBit 				:= EthIpConvIn[0].7;
	ConvLbr.ConvOutReady 			:= EthIpConvIn[0].8;
	ConvLbr.UnlockFromOutfeed 		:= EthIpConvIn[0].9;
	ConvLbr.RejectTableFull 		:= EthIpConvIn[0].10;
	ConvLbr.OutInspectorNotReady 	:= EthIpConvIn[0].11;
	ConvLbr.OutCoderNotReady 		:= EthIpConvIn[0].12;
	ConvLbr.LowMediumInfeed			:= EthIpConvIn[1].0;
	ConvLbr.MediumHighInfeed		:= EthIpConvIn[1].1;
	ConvLbr.MediumLowDischarge		:= EthIpConvIn[1].2;
	ConvLbr.HighMediumDischarge		:= EthIpConvIn[1].3;
	ConvLbr.SetPoint 				:= EthIpConvIn[2];
	
	//Error
	RF_LifeBit1.CLK		:= ConvLbr.LifeBit;
	RF_LifeBit1();
	TOF_LifeError1.IN	:= RF_LifeBit1.Q;
	TOF_LifeError1(PT := T#5s);
	ConvError1	:= EthIpComm.Enable AND (EthIpComm.Error OR NOT TOF_LifeError1.Q);	

	ConvError2	:= FALSE;
	
END_ACTION