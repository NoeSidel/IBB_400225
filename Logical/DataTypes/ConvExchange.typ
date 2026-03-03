
TYPE
	t_LbrConv : 	STRUCT  (*Structure exchange labeler to conveyor*)
		InfeedUnlocked : BOOL; (*Signal = 1: the infeed bottles stop is open.The labeller loads bottles.
Signal = 0: the infeed bottles stop is close , The labeller doesn't load bottles.
This signal is the copy of the digital output which energises the cylinder that locks the infeed star-wheel*)
		ReadyForProdSpeed : BOOL; (*Used usually when the labeller is place just after the filler (no accumulation conveyors) . During this time the filler is force in a low speed
Signal = 1: labeller is ready to reach the production speed (the first bottle that comes inside the machine has been labelled)
Signal = 0: labeller is running at loading speed ( approximately 80 bottles per min)*)
		ReadyToStart : BOOL; (*Signal = 1: labeler is able to start if all external condition are ok
Signal = 0: labeler is not ready to start*)
		BOOL3 : BOOL;
		Empty : BOOL; (*Machine is empty*)
		BOOL5 : BOOL;
		BOOL6 : BOOL;
		LifeBit : BOOL; (*Signal = 1: the bit is on during 500ms
Signal = 0: thebit is off during 500ms
This signal is used to diagnostic the communcation	*)
		BOOL8 : BOOL;
		BOOL9 : BOOL;
		BOOL10 : BOOL;
		BOOL11 : BOOL;
		BOOL12 : BOOL;
		BOOL13 : BOOL;
		BOOL14 : BOOL;
		BOOL15 : BOOL;
		BOOL16 : BOOL;
		BOOL17 : BOOL;
		BOOL18 : BOOL;
		BOOL19 : BOOL;
		BOOL20 : BOOL;
		BOOL21 : BOOL;
		BOOL22 : BOOL;
		BOOL23 : BOOL;
		BOOL24 : BOOL;
		BOOL25 : BOOL;
		BOOL26 : BOOL;
		BOOL27 : BOOL;
		BOOL28 : BOOL;
		BOOL29 : BOOL;
		BOOL30 : BOOL;
		BOOL31 : BOOL;
		ActSpeed : INT; (*This signal is got  from a encoder. The PLC just makes a calculation to convert the value in container per minute  Avoid to filter this signal, otherwise the value could be false when the machine speed is increasing or decreasing*)
		ConvActSpeed : INT; (*Used usually when we supply a reject table on the discharge device controle. In this case we synchronise the reject belt speed with the conveyor speed.*)
		ItemsInMachine : INT; (*Number of bottles in machine*)
	END_STRUCT;
	t_ConvLbr : 	STRUCT  (*Structure exchange conveyor to labeler *)
		UnlockFromInfeed : BOOL; (*Signal = 1 and  "autorisation to unlock from discharge = 1"  :the machine can unlock the infeed bottles stop.
Signal = 0:  the machine has to lock the infeed  bottles stop.*)
		DryerNotReady : BOOL; (*Signal = 1: bottle dryer is not activated or not ready
Signal = 0: bottle dryer is activated and ready (or not existing)
This signal is only used to display an "operator text" on the machine display*)
		BOOL2 : BOOL;
		OvenHeatingRequest : BOOL; (*Signal = 1: anticipated oven heating request
Signal = 0: if autorization to unlock from discharge = 0, no anticipated oven heating requested
This signal is used to anticipate the blower oven heating before the "preform loading from discharge =1"*)
		BOOL4 : BOOL;
		BOOL5 : BOOL;
		BOOL6 : BOOL;
		LifeBit : BOOL; (*Signal = 1: the bit is on during 500ms
Signal = 0: the bit is off during 500ms
This signal is used to diagnostic the communcation	*)
		ConvOutReady : BOOL; (*Signal =1: discharge conveyor is running or ready.
Signal =0: tthere is a trouble on the discharge conveyors  (conveyor switch off or electrical fault,  controle device has a fault ) . The machine AND the conveyor has to proceed a fast stop.		
The labeller has to be restarted by the machine operator.*)
		UnlockFromOutfeed : BOOL; (*Signal = 1 and  "autorisation to unlock from infeed  =1": the machine can unlock the infeed bottles stop.
Signal = 0:  the machine has to lock the infeed  bottles stop.*)
		RejectTableFull : BOOL; (*Signal = 1:  the reject table is full of bottles.
Signal = 0:  the reject table is not full of bottles (or not existing).*)
		OutInspectorNotReady : BOOL; (*Signal = 1:  the inspector located after the machine is not ready.
Signal = 0:  the inspector is ready (or not existing)*)
		OutCoderNotReady : BOOL; (*Signal = 1:  the coder located after the machine is not ready.
Signal = 0:  the coder is ready bottles (or not existing).*)
		BOOL13 : BOOL;
		BOOL14 : BOOL;
		Freeze : BOOL; (*Signal = 1: freeze the machine
Signal = 0: machine can run*)
		LowMediumInfeed : BOOL; (*Signal = 0: request low speed, = 1: request medium speed*)
		MediumHighInfeed : BOOL; (*Signal = 0: request medium speed, = 1: request high speed*)
		MediumLowDischarge : BOOL; (*Signal = 0: request medium speed, = 1: request low speed*)
		HighMediumDischarge : BOOL; (*Signal = 0: request high speed, = 1: request medium speed*)
		BOOL20 : BOOL;
		BOOL21 : BOOL;
		BOOL22 : BOOL;
		BOOL23 : BOOL;
		BOOL24 : BOOL;
		BOOL25 : BOOL;
		BOOL26 : BOOL;
		BOOL27 : BOOL;
		BOOL28 : BOOL;
		BOOL29 : BOOL;
		BOOL30 : BOOL;
		BOOL31 : BOOL;
		SetPoint : INT; (*(bpm) That depends on the accumulation of bottles located before and after the machine.
the minimum speed send to the machine is his low speed (information given by ALFA)
the maximum speed send to the machine is the Line speed + overspeed according to the machine position in the line ( information given by Alfa and EPS)*)
		INT2 : INT;
		INT3 : INT;
	END_STRUCT;
END_TYPE
